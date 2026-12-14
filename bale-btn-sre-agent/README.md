# Bale BTN — Autonomous SRE Command Center & Agentic Architecture

End-to-end **Agentic SRE** reference implementation for **Bale BTN** on Red Hat OpenShift, integrating **AppDynamics APM & Mobile RUM**, **Model Context Protocol (MCP)** tool servers, an **air-gapped Local LLM (vLLM / Ollama)**, and a **Human-in-the-Loop (HITL) SRE Command Center**.

## Repository Structure

```text
bale-btn-sre-agent/
├── README.md
├── index.html                            # Self-contained Bale BTN SRE Command Center (Light/Dark + Mobile RUM)
├── frontend/
│   └── BaleBtnSreDashboard.jsx           # React component (Bale BTN + Mobile RUM + Light/Dark Toggle)
├── diagrams/
│   ├── bytebytego-sre-architecture.html  # ByteByteGo-style numbered system design diagram (Steps 1–8)
│   ├── sre-architecture.html             # Animated 4-layer Agentic SRE & Local LLM stack diagram
│   └── sre-workflow.html                 # Interactive LangGraph state-machine workflow diagram
└── backend/
    ├── sre_agent.py                      # FastAPI webhook receiver + MCP client + Local LLM triage engine
    ├── sre-agent-ocp.yaml                # OpenShift Namespace, Read-Only RBAC, Deployment & Route
    └── requirements.txt                  # Python dependencies
```

## Quick Start

Open the live dashboard in your browser:

```bash
open index.html
```

Explore interactive architecture diagrams:

```bash
open diagrams/bytebytego-sre-architecture.html
open diagrams/sre-architecture.html
open diagrams/sre-workflow.html
```

Run the FastAPI MCP triage agent locally:

```bash
cd backend
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
uvicorn sre_agent:app --reload --port 8000
```

## Push to GitHub

```bash
git remote add origin https://github.com/<YOUR_USERNAME>/<YOUR_REPO_NAME>.git
git push -u origin main
```

Or with GitHub CLI:
```bash
gh repo create bale-btn-sre-agent --private --source=. --remote=origin --push
```
