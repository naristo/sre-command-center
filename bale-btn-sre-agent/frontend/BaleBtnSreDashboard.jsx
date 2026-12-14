import React, { useState, useEffect } from "react";
import { Activity, AlertTriangle, CheckCircle2, Server, ShieldAlert, RefreshCw, Smartphone, Sun, Moon } from "lucide-react";

const INITIAL_NODES = [
  { id: "mobile_ios", title: "Bale BTN iOS", endpoint: "v4.8.2 • iOS", rt: "0.11s", success: "99.9%", fail: "0.1%", status: "mobile", ocpNs: "rum-ios-sdk" },
  { id: "mobile_android", title: "Bale BTN Android", endpoint: "v4.8.2 • Android", rt: "0.14s", success: "99.8%", fail: "0.2%", status: "mobile", ocpNs: "rum-android-sdk" },
  { id: "scan", title: "Bale BTN SCAN", endpoint: "/scan", rt: "0.03s", success: "99.24%", fail: "0.8%", status: "healthy", ocpNs: "bale-bff-prod" },
  { id: "inquiry", title: "Inquiry QRIS", endpoint: "/inquiry", rt: "0.07s", success: "96.51%", fail: "3.5%", status: "warning", ocpNs: "bale-qris-prod" },
  { id: "payment", title: "QRIS ONUS-Payment", endpoint: "/payment", rt: "1.07s", success: "99.9%", fail: "0.0%", status: "healthy", ocpNs: "bale-qris-prod" },
  { id: "apigw_qris", title: "API GW BYOND-QRIS", endpoint: "/payment", rt: "0.70s", success: "100%", fail: "0.0%", status: "healthy", ocpNs: "bale-apigw-prod" },
  { id: "esb", title: "ESB Payment", endpoint: "/payment", rt: "0.80s", success: "100%", fail: "0.0%", status: "healthy", ocpNs: "btn-esb-prod" },
  { id: "qris_gw_out", title: "QRIS GW Outbound", endpoint: "/qris/op", rt: "N/A", success: "N/A", fail: "N/A", status: "uninstrumented", ocpNs: "bale-qris-gw" },
  { id: "qris_atag", title: "QRIS_ATAG", endpoint: "http://twscoreba:5000/", rt: "0.18s", success: "99.8%", fail: "0.2%", status: "backend", ocpNs: "external-core" },
  { id: "apigw_r24", title: "API GW R24-Inquiry", endpoint: "EnquiryAccountTWS", rt: "0.07s", success: "100%", fail: "0.0%", status: "healthy", ocpNs: "bale-apigw-prod" },
  { id: "temenos_r24", title: "Temenos Core R24", endpoint: "EnquiryAccountTWS", rt: "0.06s", success: "100%", fail: "0.0%", status: "healthy", ocpNs: "btn-core-r24" },
];

export default function BaleBtnSreDashboard() {
  const [dark, setDark] = useState(true);
  const [nodes, setNodes] = useState(INITIAL_NODES);
  const [selectedNode, setSelectedNode] = useState(INITIAL_NODES[3]);
  const [incidentStatus, setIncidentStatus] = useState("OPEN");

  useEffect(() => {
    const timer = setInterval(async () => {
      try {
        const res = await fetch("/api/incidents");
        if (res.ok) {
          const data = await res.json();
          if (data.incidents?.[0]?.status) setIncidentStatus(data.incidents[0].status);
        }
      } catch (_) {}
    }, 15000);
    return () => clearInterval(timer);
  }, []);

  const approveRestart = async () => {
    try {
      await fetch("/api/incidents/INC-2026-8841/approve-remediation", { method: "POST" });
    } catch (_) {}
    setNodes((prev) =>
      prev.map((n) => (n.id === "inquiry" ? { ...n, rt: "0.06s", success: "99.96%", fail: "0.04%", status: "healthy" } : n))
    );
    setIncidentStatus("RESOLVED");
  };

  return (
    <div className={dark ? "min-h-screen bg-zinc-950 text-zinc-100 p-6" : "min-h-screen bg-slate-50 text-slate-900 p-6"}>
      <div className="flex flex-wrap items-center justify-between gap-3 border-b border-zinc-800/60 pb-4 mb-6">
        <div>
          <h1 className="text-xl font-bold flex items-center gap-2">
            <Activity className="text-sky-500 w-5 h-5" />
            Bale BTN — Autonomous SRE Command Center
          </h1>
          <p className="text-xs opacity-70 mt-1">AppDynamics Mobile RUM + APM + OpenShift MCP + Temenos Core R24</p>
        </div>
        <div className="flex items-center gap-2">
          <button
            onClick={() => setDark((d) => !d)}
            className="px-3 py-1.5 rounded-lg border text-xs font-semibold flex items-center gap-1.5"
          >
            {dark ? <Sun className="w-3.5 h-3.5 text-amber-400" /> : <Moon className="w-3.5 h-3.5 text-sky-700" />}
            {dark ? "Light Mode" : "Dark Mode"}
          </button>
        </div>
      </div>

      <div className="flex items-stretch gap-2 overflow-x-auto pb-4 mb-6">
        {nodes.map((node) => (
          <button
            key={node.id}
            onClick={() => setSelectedNode(node)}
            className={`min-w-[175px] text-left rounded-lg border p-3 transition-all ${
              dark ? "bg-zinc-900 border-zinc-800" : "bg-white border-slate-200 shadow-sm"
            } ${selectedNode.id === node.id ? "ring-2 ring-amber-400" : ""}`}
          >
            <div className="text-xs font-bold truncate flex items-center gap-1">
              {node.status === "mobile" && <Smartphone className="w-3.5 h-3.5 text-sky-400" />}
              {node.title}
            </div>
            <div className="text-[11px] opacity-60 truncate mb-2">{node.endpoint}</div>
            <div className="rounded px-2 py-1 text-center font-mono text-sm font-bold bg-emerald-600 text-white mb-1.5">
              {node.rt}
            </div>
            <div className="grid grid-cols-2 gap-1 text-[11px] font-mono">
              <div className="px-1.5 py-1 rounded bg-zinc-800/80 text-zinc-200">OK: {node.success}</div>
              <div className={`px-1.5 py-1 rounded font-bold ${node.status === "warning" ? "bg-amber-400 text-zinc-950" : "bg-emerald-600 text-white"}`}>
                Err: {node.fail}
              </div>
            </div>
          </button>
        ))}
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div className={`rounded-xl border p-4 ${dark ? "bg-zinc-900 border-zinc-800" : "bg-white border-slate-200"}`}>
          <h2 className="text-sm font-bold flex items-center gap-2 mb-3">
            <Server className="w-4 h-4 text-sky-400" />
            Node Context: {selectedNode.title}
          </h2>
          <div className="text-xs space-y-2">
            <div>Namespace / SDK: <code className="font-mono">{selectedNode.ocpNs}</code></div>
            <div>Endpoint: <code className="font-mono">{selectedNode.endpoint}</code></div>
            <div>Failure Rate: <strong className="text-amber-400">{selectedNode.fail}</strong></div>
          </div>
        </div>

        <div className={`lg:col-span-2 rounded-xl border p-4 ${dark ? "bg-zinc-900 border-zinc-800" : "bg-white border-slate-200"}`}>
          <div className="flex items-center justify-between mb-3">
            <h2 className="text-sm font-bold flex items-center gap-2">
              <ShieldAlert className="w-4 h-4 text-amber-400" />
              SRE Agent Automated RCA ({incidentStatus})
            </h2>
            <span className="text-xs font-mono">Confidence: 92%</span>
          </div>
          <p className="text-xs mb-4">
            HTTP 504 timeouts rose to 3.5% on <code>/inquiry</code> due to HikariCP pool saturation (48/50) in <code>bale-qris-prod</code> waiting on <code>twscoreba:5000</code>.
          </p>
          <button
            onClick={approveRestart}
            className="px-3.5 py-2 rounded-lg bg-emerald-600 hover:bg-emerald-500 text-white text-xs font-semibold flex items-center gap-1.5"
          >
            {incidentStatus === "RESOLVED" ? <CheckCircle2 className="w-3.5 h-3.5" /> : <RefreshCw className="w-3.5 h-3.5" />}
            {incidentStatus === "RESOLVED" ? "Rolling Restart Approved & Verified" : "Approve Rolling Restart"}
          </button>
        </div>
      </div>
    </div>
  );
}
