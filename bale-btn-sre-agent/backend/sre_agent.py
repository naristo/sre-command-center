import os
import json
import logging
from datetime import datetime, timezone
from typing import Dict, Any, List
from fastapi import FastAPI, BackgroundTasks, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from mcp import ClientSession
from mcp.client.sse import sse_client
from openai import AsyncOpenAI

logger = logging.getLogger("bale-btn-sre-agent")
logging.basicConfig(level=logging.INFO)

app = FastAPI(title="Bale BTN SRE Triage Agent")
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

# Points to air-gapped on-prem vLLM / Ollama OpenAI-compatible endpoint
llm = AsyncOpenAI(
    api_key=os.getenv("LLM_API_KEY", "local-airgapped-key"),
    base_url=os.getenv("LLM_BASE_URL", "http://vllm-sre.ai-local.svc:8000/v1"),
)
APPD_MCP_URL = os.getenv("APPD_MCP_URL", "http://appdynamics-mcp.sre-agent.svc:8080/sse")
OCP_MCP_URL = os.getenv("OCP_MCP_URL", "http://openshift-mcp.sre-agent.svc:8080/sse")

INCIDENT_STORE: List[Dict[str, Any]] = []

BALE_BTN_TOPOLOGY_ORDER = [
    "Bale BTN iOS / Android (Mobile RUM)",
    "Bale BTN SCAN (/scan)",
    "Inquiry QRIS (/inquiry)",
    "QRIS ONUS-Payment (/payment)",
    "API GW BYOND-QRIS",
    "ESB Payment",
    "QRIS GW Outbound (/qris/op)",
    "QRIS_ATAG (twscoreba:5000)",
    "API GW R24-Inquiry",
    "Temenos Core R24",
]

class AppDWebhookPayload(BaseModel):
    event_id: str
    severity: str
    policy_name: str
    health_rule_name: str
    application_name: str
    tier_name: str
    bt_name: str
    summary: str
    deep_link: str = ""

async def query_mcp_tool(sse_url: str, tool_name: str, arguments: dict) -> str:
    async with sse_client(sse_url) as (read, write):
        async with ClientSession(read, write) as session:
            await session.initialize()
            result = await session.call_tool(tool_name, arguments)
            return "\n".join([c.text for c in result.content if hasattr(c, "text")])

async def run_triage_workflow(incident: AppDWebhookPayload):
    try:
        bt_metrics = await query_mcp_tool(
            APPD_MCP_URL,
            "get_business_transaction_metrics",
            {"application": incident.application_name, "bt_name": incident.bt_name, "duration_mins": 15},
        )
        error_snapshots = await query_mcp_tool(
            APPD_MCP_URL,
            "get_snapshots",
            {"application": incident.application_name, "bt_name": incident.bt_name, "user_experience": "ERROR,VERY_SLOW", "max_results": 5},
        )

        namespace_map = {
            "API GW": "bale-apigw-prod",
            "ESB": "btn-esb-prod",
            "QRIS": "bale-qris-prod",
            "FTMS": "btn-ftms-prod",
        }
        target_ns = next(
            (ns for key, ns in namespace_map.items() if key.lower() in incident.tier_name.lower()),
            "bale-qris-prod",
        )

        ocp_pods = await query_mcp_tool(OCP_MCP_URL, "pods_list_in_namespace", {"namespace": target_ns})
        ocp_events = await query_mcp_tool(OCP_MCP_URL, "events_list", {"namespace": target_ns})

        system_prompt = f"""You are a Senior Banking SRE Agent monitoring Bale BTN on OpenShift.
Topology chain: {' -> '.join(BALE_BTN_TOPOLOGY_ORDER)}.
Analyze the AppDynamics telemetry and OpenShift cluster state.
Return strict JSON with keys:
- root_cause_hop (exact node name from topology)
- confidence (0-100)
- summary (2 sentences max)
- evidence (list of 3 bullet strings)
- recommended_action (safe mitigation requiring human approval)
- requires_hitl_approval (boolean, always true for restarts/scaling)
"""

        user_prompt = json.dumps({
            "alert": incident.model_dump(),
            "appdynamics_metrics": bt_metrics[:4000],
            "appdynamics_snapshots": error_snapshots[:6000],
            "openshift_pods": ocp_pods[:4000],
            "openshift_events": ocp_events[:3000],
        })

        completion = await llm.chat.completions.create(
            model=os.getenv("LLM_MODEL", "Qwen/Qwen2.5-32B-Instruct-AWQ"),
            response_format={"type": "json_object"},
            messages=[
                {"role": "system", "content": system_prompt},
                {"role": "user", "content": user_prompt},
            ],
        )

        rca_data = json.loads(completion.choices[0].message.content)
        INCIDENT_STORE.insert(0, {
            "id": incident.event_id,
            "timestamp": datetime.now(timezone.utc).isoformat(),
            "status": "OPEN",
            "incident": incident.model_dump(),
            "rca": rca_data,
        })
    except Exception as exc:
        logger.exception("Triage workflow failed for event %s: %s", incident.event_id, exc)

@app.get("/healthz")
async def healthz():
    return {"status": "ok"}

@app.post("/webhook/appdynamics")
async def receive_appd_alert(payload: AppDWebhookPayload, bg: BackgroundTasks):
    bg.add_task(run_triage_workflow, payload)
    return {"status": "accepted", "event_id": payload.event_id}

@app.get("/api/incidents")
async def list_incidents():
    return {"incidents": INCIDENT_STORE[:20]}

@app.post("/api/incidents/{event_id}/approve-remediation")
async def approve_remediation(event_id: str, action: str = "rollout_restart"):
    target = next((i for i in INCIDENT_STORE if i["id"] == event_id), None)
    if not target:
        raise HTTPException(status_code=404, detail="Incident not found")
    target["status"] = f"EXECUTED:{action}"
    return {"status": "remediation_triggered", "event_id": event_id, "action": action}
