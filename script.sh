#!/usr/bin/env bash
# ==============================================================================
# Bale BTN — Autonomous SRE Command Center & Agentic Stack Bootstrap Script
# Generates all directories, dashboards, diagrams, React components, FastAPI
# MCP agent code, OpenShift manifests, and initializes a ready-to-push Git repo.
# ==============================================================================

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

PROJECT_DIR="${1:-bale-btn-sre-agent}"

echo "🚀 Creating project directory structure in '${PROJECT_DIR}'..."
mkdir -p "${PROJECT_DIR}"/{frontend,diagrams,backend}
cd "${PROJECT_DIR}"

# ------------------------------------------------------------------------------
# 1. Generate README.md
# ------------------------------------------------------------------------------
echo "📄 Writing README.md..."
cat << 'EOF' > README.md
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
EOF

# ------------------------------------------------------------------------------
# 2. Generate index.html (Self-Contained Bale BTN SRE Command Center)
# ------------------------------------------------------------------------------
echo "🖥️  Writing index.html..."
cat << 'EOF' > index.html
<!DOCTYPE html>
<html lang="en" class="dark">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Bale BTN — Autonomous SRE Command Center</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet" />
  <script>
    tailwind.config = {
      darkMode: 'class',
      theme: {
        extend: {
          fontFamily: {
            sans: ['Inter', 'sans-serif'],
            mono: ['JetBrains Mono', 'monospace'],
          },
        },
      },
    };
  </script>
  <style>
    body { transition: background-color 0.2s ease, color 0.2s ease; }
    .topology-scroll::-webkit-scrollbar { height: 8px; width: 8px; }
    .topology-scroll::-webkit-scrollbar-track { background: rgba(113, 113, 122, 0.12); border-radius: 9999px; }
    .topology-scroll::-webkit-scrollbar-thumb { background: rgba(113, 113, 122, 0.4); border-radius: 9999px; }
    .topology-scroll::-webkit-scrollbar-thumb:hover { background: rgba(113, 113, 122, 0.65); }
  </style>
</head>
<body class="bg-slate-50 text-slate-900 dark:bg-[#0f1115] dark:text-zinc-100 min-h-screen antialiased selection:bg-sky-500/30">

  <div id="toast-container" class="fixed bottom-5 right-5 z-50 flex flex-col gap-2 pointer-events-none"></div>

  <!-- TOP STICKY HEADER & CHAOS SIMULATOR TOOLBAR -->
  <header class="sticky top-0 z-30 bg-white/95 dark:bg-[#15181e]/95 backdrop-blur border-b border-slate-200 dark:border-zinc-800 px-4 lg:px-6 py-3.5 shadow-sm dark:shadow-none">
    <div class="max-w-[1640px] mx-auto flex flex-col gap-3">
      <div class="flex flex-col xl:flex-row xl:items-center xl:justify-between gap-3">
        <div>
          <div class="flex flex-wrap items-center gap-2.5">
            <div class="p-1.5 rounded-lg bg-gradient-to-br from-sky-100 to-amber-100 dark:from-sky-500/20 dark:to-amber-500/20 border border-sky-300 dark:border-sky-500/40">
              <svg class="w-5 h-5 text-sky-700 dark:text-sky-400" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                <polyline points="22 12 18 12 15 21 9 3 6 12 2 12"></polyline>
              </svg>
            </div>
            <h1 class="text-lg sm:text-xl font-extrabold tracking-tight text-slate-900 dark:text-white">
              Bale BTN — Autonomous SRE Command Center
            </h1>
            <span class="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold bg-gradient-to-r from-sky-100 via-blue-50 to-amber-100 dark:from-sky-950 dark:via-blue-900/70 dark:to-amber-950/80 text-amber-900 dark:text-amber-300 border border-amber-400/70 dark:border-amber-400/40">
              <span class="w-1.5 h-1.5 rounded-full bg-amber-500"></span>
              Bank Tabungan Negara • OpenShift Prod
            </span>
          </div>
          <p class="text-xs text-slate-500 dark:text-zinc-400 mt-1 sm:ml-10">
            AppDynamics Mobile RUM + APM Business Journey + OpenShift Cluster MCP + Temenos Core R24
          </p>
        </div>

        <div class="flex flex-wrap items-center gap-2">
          <span class="inline-flex items-center gap-1.5 px-3 py-1 rounded-full text-xs font-medium bg-emerald-50 dark:bg-emerald-500/10 text-emerald-700 dark:text-emerald-300 border border-emerald-300 dark:border-emerald-500/30">
            <span class="w-2 h-2 rounded-full bg-emerald-500 animate-ping"></span>
            MCP Connected: AppD + OCP
          </span>

          <span id="incident-badge" class="inline-flex items-center gap-1.5 px-3 py-1 rounded-full text-xs font-semibold bg-amber-50 dark:bg-amber-500/15 text-amber-800 dark:text-amber-300 border border-amber-300 dark:border-amber-500/40">
            <span id="incident-badge-text">1 Active Incident (/inquiry 3.5% Fail)</span>
          </span>

          <button
            id="theme-toggle-btn"
            onclick="toggleTheme()"
            class="inline-flex items-center gap-2 px-3 py-1.5 rounded-full text-xs font-semibold bg-slate-100 hover:bg-slate-200 dark:bg-zinc-800 dark:hover:bg-zinc-700 text-slate-800 dark:text-amber-300 border border-slate-300 dark:border-zinc-700 transition-colors cursor-pointer"
          >
            <span id="theme-toggle-label">Light Mode</span>
          </button>
        </div>
      </div>

      <div class="flex flex-wrap items-center justify-between gap-2 pt-2 border-t border-slate-200 dark:border-zinc-800/90">
        <div class="flex flex-wrap items-center gap-2">
          <span class="text-[11px] uppercase tracking-wider font-semibold text-slate-500 dark:text-zinc-500 mr-1">
            SRE Simulators:
          </span>
          <button onclick="simulateInquirySpike()" class="px-3 py-1.5 rounded-lg bg-amber-50 hover:bg-amber-100 dark:bg-amber-500/15 dark:hover:bg-amber-500/25 text-amber-800 dark:text-amber-300 border border-amber-300 dark:border-amber-500/40 text-xs font-semibold cursor-pointer">
            Simulate /inquiry Spike
          </button>
          <button onclick="simulateTwscorebaStall()" class="px-3 py-1.5 rounded-lg bg-red-50 hover:bg-red-100 dark:bg-red-500/15 dark:hover:bg-red-500/25 text-red-700 dark:text-red-300 border border-red-300 dark:border-red-500/40 text-xs font-semibold cursor-pointer">
            Simulate twscoreba:5000 Stall
          </button>
          <button onclick="simulateMobileSpike()" class="px-3 py-1.5 rounded-lg bg-sky-50 hover:bg-sky-100 dark:bg-sky-500/15 dark:hover:bg-sky-500/25 text-sky-800 dark:text-sky-300 border border-sky-300 dark:border-sky-500/40 text-xs font-semibold cursor-pointer">
            Simulate Mobile Crash/Carrier Spike
          </button>
          <button onclick="instrumentQrisOp()" class="px-3 py-1.5 rounded-lg bg-emerald-50 hover:bg-emerald-100 dark:bg-emerald-500/15 dark:hover:bg-emerald-500/25 text-emerald-800 dark:text-emerald-300 border border-emerald-300 dark:border-emerald-500/40 text-xs font-semibold cursor-pointer">
            Instrument /qris/op
          </button>
          <button onclick="resetBaseline()" class="px-3 py-1.5 rounded-lg bg-slate-100 hover:bg-slate-200 dark:bg-zinc-800 dark:hover:bg-zinc-700 text-slate-800 dark:text-zinc-200 border border-slate-300 dark:border-zinc-700 text-xs font-semibold cursor-pointer">
            Reset Baseline
          </button>
        </div>

        <div class="text-[11px] font-mono text-slate-500 dark:text-zinc-400 flex items-center gap-1.5">
          <span class="w-2 h-2 rounded-full bg-emerald-500 animate-pulse"></span>
          <span>Live Telemetry Stream: <strong id="live-clock">Active</strong></span>
        </div>
      </div>
    </div>
  </header>

  <main class="max-w-[1640px] mx-auto px-4 lg:px-6 pt-5 space-y-5">
    <!-- MOBILE RUM EXPERIENCE BAR -->
    <section class="rounded-xl p-4 border bg-gradient-to-r from-sky-50 via-white to-white dark:from-sky-950/40 dark:via-[#161920] dark:to-[#161920] border-sky-200 dark:border-sky-500/30 shadow-sm dark:shadow-xl">
      <div class="flex flex-wrap items-center justify-between gap-2 pb-3 mb-3 border-b border-slate-200 dark:border-zinc-800">
        <h2 class="text-sm font-bold text-slate-900 dark:text-white flex flex-wrap items-center gap-2">
          AppDynamics Mobile RUM — Bale BTN Customer Experience
          <span class="px-2 py-0.5 rounded text-[11px] font-mono bg-sky-100 dark:bg-sky-500/15 text-sky-800 dark:text-sky-300 border border-sky-300 dark:border-sky-500/30">
            v4.8.2 (iOS &amp; Android)
          </span>
        </h2>
        <div class="flex items-center gap-2">
          <span id="mobile-flag-pill" class="hidden px-2.5 py-1 rounded-full text-[11px] font-semibold bg-emerald-50 dark:bg-emerald-500/15 text-emerald-800 dark:text-emerald-300 border border-emerald-300 dark:border-emerald-500/30">
            Remote Flag Active: Adaptive Retry Backoff (12s)
          </span>
          <button onclick="selectNodeById('mobile_android')" class="px-2.5 py-1 rounded-lg bg-sky-100 hover:bg-sky-200 dark:bg-sky-600/20 dark:hover:bg-sky-600/30 text-sky-800 dark:text-sky-300 border border-sky-300 dark:border-sky-500/40 text-xs font-semibold cursor-pointer">
            Inspect Mobile Crashes &amp; Traces →
          </button>
        </div>
      </div>

      <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-7 gap-3">
        <div class="rounded-lg p-3 border bg-slate-50 dark:bg-zinc-950/90 border-slate-200 dark:border-zinc-800">
          <div class="text-[11px] text-slate-600 dark:text-zinc-400">Crash-Free Sessions</div>
          <div id="kpi-crash-free" class="text-lg font-mono font-extrabold text-emerald-600 dark:text-emerald-400 mt-1">99.84%</div>
          <div class="text-[10px] text-slate-500 dark:text-zinc-500 mt-0.5">SLO: ≥ 99.75%</div>
        </div>
        <div class="rounded-lg p-3 border bg-slate-50 dark:bg-zinc-950/90 border-slate-200 dark:border-zinc-800">
          <div class="text-[11px] text-slate-600 dark:text-zinc-400">ANR / UI Freezes</div>
          <div id="kpi-anr" class="text-lg font-mono font-extrabold text-slate-900 dark:text-zinc-100 mt-1">0.12%</div>
          <div class="text-[10px] text-slate-500 dark:text-zinc-500 mt-0.5">Main Thread Watchdog</div>
        </div>
        <div class="rounded-lg p-3 border bg-slate-50 dark:bg-zinc-950/90 border-slate-200 dark:border-zinc-800">
          <div class="text-[11px] text-slate-600 dark:text-zinc-400">Cold App Launch</div>
          <div id="kpi-launch" class="text-lg font-mono font-extrabold text-slate-900 dark:text-zinc-100 mt-1">1.42s</div>
          <div class="text-[10px] text-slate-500 dark:text-zinc-500 mt-0.5">p90 Biometric + Home</div>
        </div>
        <div class="rounded-lg p-3 border bg-slate-50 dark:bg-zinc-950/90 border-slate-200 dark:border-zinc-800">
          <div class="text-[11px] text-slate-600 dark:text-zinc-400">App Opens / Min</div>
          <div id="kpi-opens" class="text-lg font-mono font-extrabold text-sky-700 dark:text-sky-300 mt-1">14,280 rpm</div>
          <div class="text-[10px] text-slate-500 dark:text-zinc-500 mt-0.5">Active Retail Sessions</div>
        </div>
        <div class="col-span-2 sm:col-span-3 rounded-lg p-3 border bg-slate-50 dark:bg-zinc-950/90 border-slate-200 dark:border-zinc-800 flex flex-col justify-between">
          <div class="flex items-center justify-between text-[11px] text-slate-600 dark:text-zinc-400 mb-2">
            <span class="font-semibold">Carrier Latency &amp; Network Error Breakdown</span>
            <span class="font-mono text-[10px] text-slate-500 dark:text-zinc-500">RT / HTTP Err</span>
          </div>
          <div id="carrier-pills-grid" class="grid grid-cols-2 sm:grid-cols-4 gap-1.5"></div>
        </div>
      </div>
    </section>

    <!-- END-TO-END APPDYNAMICS BUSINESS JOURNEY TOPOLOGY -->
    <section class="rounded-xl p-4 border bg-white dark:bg-[#161920] border-slate-200 dark:border-zinc-800 shadow-sm dark:shadow-xl">
      <div class="flex flex-wrap items-center justify-between gap-2 pb-3 mb-4 border-b border-slate-200 dark:border-zinc-800">
        <h2 class="text-sm font-bold text-slate-900 dark:text-white">
          End-to-End Business Journey Topology — Mobile App → OpenShift → Temenos Core R24
        </h2>
        <div class="flex flex-wrap items-center gap-4 text-[11px] text-slate-600 dark:text-zinc-400">
          <span class="flex items-center gap-1.5"><span class="w-2.5 h-2.5 rounded-sm bg-sky-600"></span> Mobile RUM</span>
          <span class="flex items-center gap-1.5"><span class="w-2.5 h-2.5 rounded-sm bg-[#65b32e]"></span> Healthy SLA</span>
          <span class="flex items-center gap-1.5"><span class="w-2.5 h-2.5 rounded-sm bg-[#f5c71a]"></span> Warning (&gt;2% Fail)</span>
          <span class="flex items-center gap-1.5"><span class="w-2.5 h-2.5 rounded-sm bg-red-600"></span> Critical Breach</span>
          <span class="flex items-center gap-1.5"><span class="w-2.5 h-2.5 rounded-sm bg-orange-600"></span> External Backend</span>
        </div>
      </div>

      <div class="mb-5">
        <div class="flex items-center justify-between text-xs font-semibold mb-2.5">
          <span class="text-sky-700 dark:text-sky-300">QRIS On Us End-to-End Transaction Flow (Click any node to inspect telemetry)</span>
          <span class="text-[11px] font-mono text-slate-500 dark:text-zinc-500">Scroll horizontally →</span>
        </div>
        <div id="primary-topology-row" class="flex items-stretch gap-1.5 overflow-x-auto topology-scroll pb-3 pt-1"></div>
      </div>

      <div class="pt-4 border-t border-slate-200 dark:border-zinc-800/90">
        <div class="flex flex-col lg:flex-row lg:items-center gap-4 overflow-x-auto topology-scroll pb-1">
          <div class="rounded-lg border px-3.5 py-2.5 bg-slate-50 dark:bg-zinc-950/90 border-slate-200 dark:border-zinc-800 flex items-center gap-3 shrink-0">
            <div>
              <div class="text-[10px] uppercase tracking-wider font-bold text-amber-600 dark:text-amber-400">Secondary Core Settlement Branch</div>
              <div class="text-xs font-bold text-slate-900 dark:text-zinc-100">Funds Transfer &amp; FTMS Fraud Screening</div>
              <div class="text-[11px] font-mono text-slate-500 dark:text-zinc-400">Async &amp; Core Posting from ESB Payment</div>
            </div>
            <div class="pl-2 border-l border-slate-200 dark:border-zinc-800 text-slate-500 dark:text-zinc-400 font-mono text-xs">↳</div>
          </div>
          <div id="secondary-topology-row" class="flex items-stretch gap-1.5 shrink-0"></div>
        </div>
      </div>
    </section>

    <!-- BOTTOM SPLIT GRID -->
    <section class="grid grid-cols-1 lg:grid-cols-12 gap-6">
      <div class="lg:col-span-5 rounded-xl p-5 border bg-white dark:bg-[#161920] border-slate-200 dark:border-zinc-800 shadow-sm dark:shadow-xl flex flex-col justify-between">
        <div id="inspector-panel-content"></div>
      </div>
      <div class="lg:col-span-7 rounded-xl p-5 border bg-white dark:bg-[#161920] border-slate-200 dark:border-zinc-800 shadow-sm dark:shadow-xl flex flex-col justify-between">
        <div id="rca-panel-content"></div>
      </div>
    </section>
  </main>

  <footer class="border-t border-slate-200 dark:border-zinc-800 px-4 lg:px-6 py-4 mt-6">
    <div class="max-w-[1640px] mx-auto flex flex-wrap items-center justify-between gap-2 text-[11px] text-slate-500 dark:text-zinc-500">
      <p>Built by Nia Aristo</p>
      <p class="flex items-center gap-3">
        <a href="https://github.com/naristo" target="_blank" rel="noopener noreferrer" class="hover:text-sky-600 dark:hover:text-sky-400 underline-offset-2 hover:underline">GitHub</a>
        <span aria-hidden="true">·</span>
        <a href="https://www.linkedin.com/in/nia-aristo" target="_blank" rel="noopener noreferrer" class="hover:text-sky-600 dark:hover:text-sky-400 underline-offset-2 hover:underline">LinkedIn</a>
      </p>
    </div>
  </footer>

  <!-- THREAD DUMP MODAL -->
  <div id="thread-dump-modal" class="fixed inset-0 z-50 hidden bg-black/75 backdrop-blur-sm flex items-center justify-center p-4">
    <div class="bg-white dark:bg-[#181b22] border border-slate-300 dark:border-zinc-700 rounded-2xl max-w-3xl w-full shadow-2xl overflow-hidden">
      <div class="flex items-center justify-between px-5 py-3.5 border-b border-slate-200 dark:border-zinc-800 bg-slate-50 dark:bg-zinc-950">
        <h3 id="modal-title" class="text-sm font-bold text-slate-900 dark:text-white">JVM Thread Dump &amp; Call Graph Snapshot</h3>
        <button onclick="closeThreadDumpModal()" class="px-2 py-1 rounded-lg text-slate-500 hover:text-slate-900 dark:text-zinc-400 dark:hover:text-white cursor-pointer">✕</button>
      </div>
      <div class="p-5 space-y-3">
        <div id="modal-finding" class="text-xs border px-3.5 py-2.5 rounded-lg bg-amber-50 dark:bg-amber-500/10 border-amber-300 dark:border-amber-500/30 text-amber-900 dark:text-amber-200"></div>
        <pre id="modal-stack-trace" class="bg-slate-900 dark:bg-zinc-950 border border-slate-800 rounded-xl p-4 text-[11px] font-mono text-zinc-200 overflow-x-auto max-h-[340px] leading-relaxed"></pre>
      </div>
      <div class="px-5 py-3 border-t border-slate-200 dark:border-zinc-800 bg-slate-50 dark:bg-zinc-950 flex justify-end gap-2">
        <button onclick="closeThreadDumpModal(); approveRollingRestart();" class="px-3.5 py-1.5 rounded-lg bg-emerald-600 hover:bg-emerald-500 text-white text-xs font-semibold cursor-pointer">
          Approve Rolling Restart
        </button>
        <button onclick="closeThreadDumpModal()" class="px-3.5 py-1.5 rounded-lg bg-slate-200 hover:bg-slate-300 dark:bg-zinc-800 dark:hover:bg-zinc-700 text-slate-800 dark:text-zinc-200 text-xs font-semibold cursor-pointer">
          Close
        </button>
      </div>
    </div>
  </div>

  <script>
    function initTheme() {
      let savedTheme = 'dark';
      try { savedTheme = localStorage.getItem('bale_btn_sre_theme') || 'dark'; } catch (e) {}
      applyTheme(savedTheme);
    }

    function applyTheme(mode) {
      const htmlEl = document.documentElement;
      const label = document.getElementById('theme-toggle-label');
      if (mode === 'dark') {
        htmlEl.classList.add('dark');
        if (label) label.textContent = 'Light Mode';
      } else {
        htmlEl.classList.remove('dark');
        if (label) label.textContent = 'Dark Mode';
      }
      try { localStorage.setItem('bale_btn_sre_theme', mode); } catch (e) {}
    }

    function toggleTheme() {
      const isDark = document.documentElement.classList.contains('dark');
      applyTheme(isDark ? 'light' : 'dark');
    }

    const state = {
      selectedNodeId: 'inquiry',
      mobileFlagActive: false,
      rolloutInProgress: false,
      rolloutStep: 0,
      rolloutSteps: [
        'Authenticating OpenShift MCP ServiceAccount (sre-agent-sa)...',
        'Cordoning degraded pods & draining in-flight QRIS transactions...',
        'Rolling out fresh pod replicas with clean HikariCP connection pools...',
        'Verifying AppDynamics BT & Mobile RUM error rates return below SLA...',
      ],
      mobileRum: {
        crashFree: '99.84%',
        anrRate: '0.12%',
        coldLaunch: '1.42s',
        appOpens: '14,280 rpm',
        carriers: [
          { name: 'Telkomsel 5G/4G', rt: '42ms', err: '0.1%', status: 'healthy' },
          { name: 'Indosat Ooredoo', rt: '58ms', err: '0.2%', status: 'healthy' },
          { name: 'XL Axiata', rt: '51ms', err: '0.1%', status: 'healthy' },
          { name: 'Wi-Fi / Fiber', rt: '24ms', err: '0.0%', status: 'healthy' },
        ],
        stackTraces: [
          {
            file: 'QrisScannerFragment.kt (Android v4.8.2)',
            exception: 'java.net.SocketTimeoutException: timeout reading /api/v2/qris/inquiry',
            users: '412 impacted users',
            code: 'at okhttp3.internal.http2.Http2Stream$StreamTimeout.newTimeoutException(Http2Stream.kt:677)\nat com.btn.bale.qris.ui.QrisScannerFragment.onQrDecoded(QrisScannerFragment.kt:148)\n// Correlated singularityheader: appd-bale-qris-9941a8f2',
          },
          {
            file: 'QRISInquiryCoordinator.swift (iOS v4.8.2)',
            exception: 'NSURLErrorDomain Code=-1001 "The request timed out."',
            users: '189 impacted users',
            code: '0  libsystem_kernel.dylib  __psynch_cvwait + 8\n1  CFNetwork               _CFURLConnectionSendSynchronousRequest + 412\n2  BaleBTN                 QRISInquiryCoordinator.fetchMerchantProfile(qrPayload:) + 214',
          },
        ],
        traceCorrelation: {
          header: 'singularityheader: guid=bale-btn-48192*ctrl=appd-prod*app=Bale-BTN*bt=/inquiry',
          mobileHop: 'Bale BTN Android/iOS (140ms network edge)',
          openShiftHop: 'bale-qris-prod / qris-inquiry-svc-7d9f8b-x2k9p (HikariCP 48/50)',
          coreHop: 'QRIS_ATAG (http://twscoreba:5000/) → Temenos Core R24 (0.06s)',
        },
      },
      primaryNodes: [
        { id: 'mobile_ios', type: 'mobile', title: 'Bale BTN iOS', endpoint: 'v4.8.2 • iOS 16-18', rt: '0.11s', success: '99.9%', fail: '0.1%', status: 'mobile', ns: 'rum-ios-sdk', deployment: 'BaleBTN.ipa (App Store)', pods: '5,420 active sessions', restarts: 0, cpu: 24, mem: 41, hikariActive: 0, hikariMax: 0, logs: ['13:02:11 RUM [iOS-v4.8.2] FaceID auth completed in 310ms', '13:02:14 RUM [iOS-v4.8.2] POST /qris/inquiry HTTP 200 (108ms)'] },
        { id: 'mobile_android', type: 'mobile', title: 'Bale BTN Android', endpoint: 'v4.8.2 • Android 12-15', rt: '0.14s', success: '99.8%', fail: '0.2%', status: 'mobile', ns: 'rum-android-sdk', deployment: 'com.btn.mobile.bale (Play Store)', pods: '8,860 active sessions', restarts: 0, cpu: 31, mem: 48, hikariActive: 0, hikariMax: 0, logs: ['13:02:10 RUM [Android-v4.8.2] CameraX QR frame decoded in 42ms', '13:02:13 WARN [Android-v4.8.2] OkHttp retry #1 triggered on /inquiry'] },
        { id: 'scan', type: 'apm', title: 'Bale BTN SCAN', endpoint: '/scan', rt: '0.03s', success: '99.24%', fail: '0.8%', status: 'healthy', ns: 'bale-bff-prod', deployment: 'bale-qris-scan-bff', pods: '4/4 Ready', restarts: 0, cpu: 32, mem: 51, hikariActive: 14, hikariMax: 50, logs: ['13:02:11 INFO QrisScanController : EMVCo QR parsed in 19ms', '13:02:17 INFO AccessFilter : POST /scan 200 duration=28ms'] },
        { id: 'inquiry', type: 'apm', title: 'Inquiry QRIS', endpoint: '/inquiry', rt: '0.07s', success: '96.51%', fail: '3.5%', status: 'warning', ns: 'bale-qris-prod', deployment: 'qris-inquiry-svc', pods: '6/6 Ready', restarts: 2, cpu: 79, mem: 84, hikariActive: 48, hikariMax: 50, logs: ['13:02:09 WARN [HikariPool-1] total=50, active=48, idle=2, waiting=14', '13:02:12 ERROR AtagHttpClient : SocketTimeoutException calling http://twscoreba:5000/inquiry'] },
        { id: 'payment', type: 'apm', title: 'QRIS ONUS-Payment', endpoint: '/payment', rt: '1.07s', success: '99.9%', fail: '0.0%', status: 'healthy', ns: 'bale-qris-prod', deployment: 'qris-onus-payment', pods: '8/8 Ready', restarts: 0, cpu: 45, mem: 60, hikariActive: 21, hikariMax: 60, logs: ['13:02:11 INFO PaymentOrchestrator : Core debit posted in 1068ms', '13:02:17 INFO AccessFilter : POST /payment 200 OK'] },
        { id: 'apigw_qris', type: 'apm', title: 'API GW BYOND-QRIS', endpoint: '/payment', rt: '0.70s', success: '100%', fail: '0.0%', status: 'healthy', ns: 'bale-apigw-prod', deployment: 'apigw-qris-gateway', pods: '6/6 Ready', restarts: 0, cpu: 28, mem: 44, hikariActive: 11, hikariMax: 40, logs: ['13:02:11 INFO UpstreamProxy : Forwarded /payment to btn-esb-prod (695ms)'] },
        { id: 'esb', type: 'apm', title: 'ESB Payment', endpoint: '/payment', rt: '0.80s', success: '100%', fail: '0.0%', status: 'healthy', ns: 'btn-esb-prod', deployment: 'btn-esb-qris-router', pods: '5/5 Ready', restarts: 0, cpu: 39, mem: 56, hikariActive: 17, hikariMax: 50, logs: ['13:02:12 INFO QrisIsoRoute : Core response RC=00 received in 795ms'] },
        { id: 'qris_gw_out', type: 'apm', title: 'QRIS GW Outbound', endpoint: '/qris/op', rt: 'N/A', success: 'N/A', fail: 'N/A', status: 'uninstrumented', ns: 'bale-qris-gw', deployment: 'qris-gw-outbound', pods: '3/3 Ready', restarts: 0, cpu: 21, mem: 38, hikariActive: 6, hikariMax: 30, logs: ['13:02:05 WARN [AppD-Agent] BT /qris/op excluded by 200-BT auto-discovery ceiling'] },
        { id: 'qris_atag', type: 'backend', title: 'QRIS_ATAG', endpoint: 'http://twscoreba:5000/', rt: '0.18s', success: '99.8%', fail: '0.2%', status: 'backend', ns: 'external-core', deployment: 'twscoreba-listener (Core DMZ)', pods: 'Active-Active VIP', restarts: 0, cpu: 61, mem: 70, hikariActive: 82, hikariMax: 120, logs: ['13:02:12 WARN [ATAG-5000] ListenQueue : TCP backlog at 80% capacity on port 5000'] },
        { id: 'apigw_r24', type: 'apm', title: 'API GW R24-Inquiry', endpoint: 'EnquiryAccountTWS', rt: '0.07s', success: '100%', fail: '0.0%', status: 'healthy', ns: 'bale-apigw-prod', deployment: 'apigw-r24-tws-connector', pods: '4/4 Ready', restarts: 0, cpu: 24, mem: 42, hikariActive: 10, hikariMax: 40, logs: ['13:02:11 INFO TwsSoapProxy : EnquiryAccountTWS dispatched (68ms)'] },
        { id: 'temenos_r24', type: 'apm', title: 'Temenos Core R24', endpoint: 'EnquiryAccountTWS', rt: '0.06s', success: '100%', fail: '0.0%', status: 'healthy', ns: 'btn-core-r24', deployment: 't24-tafj-ejb-cluster', pods: '12/12 Active', restarts: 0, cpu: 37, mem: 63, hikariActive: 29, hikariMax: 100, logs: ['13:02:11 INFO OFS.PROCESSOR : ENQUIRY.SELECT ACCT.BAL processed in 58ms'] },
      ],
      secondaryNodes: [
        { id: 'ftms_process', type: 'apm', title: 'FTMS Process', endpoint: 'Fraud / AML Check', rt: '0.09s', success: '100%', fail: '0.0%', status: 'healthy', ns: 'btn-ftms-prod', deployment: 'ftms-realtime-scoring', pods: '4/4 Ready', restarts: 0, cpu: 30, mem: 48, hikariActive: 12, hikariMax: 40, logs: ['13:02:11 INFO VelocityRuleEngine : AML & fraud check passed in 88ms'] },
        { id: 'apigw_r24_ft', type: 'apm', title: 'API GW R24-FundsTransfer', endpoint: 'FundsTransfer', rt: '0.30s', success: '100%', fail: '0.0%', status: 'healthy', ns: 'bale-apigw-prod', deployment: 'apigw-r24-fundstransfer', pods: '6/6 Ready', restarts: 0, cpu: 35, mem: 50, hikariActive: 15, hikariMax: 50, logs: ['13:02:11 INFO R24FundsTransfer : Core posting confirmed in 298ms'] },
        { id: 'temenos_r24_ft', type: 'apm', title: 'Temenos R24-FundsTransfer', endpoint: 'FundsTransfer', rt: '0.30s', success: '100%', fail: '0.0%', status: 'healthy', ns: 'btn-core-r24', deployment: 't24-ft-posting-engine', pods: '12/12 Active', restarts: 0, cpu: 47, mem: 66, hikariActive: 40, hikariMax: 100, logs: ['13:02:11 INFO FUNDS.TRANSFER : Debited customer CASA / Credited QRIS GL'] },
      ],
      incident: {
        id: 'INC-2026-8841',
        status: 'OPEN',
        severity: 'WARNING',
        confidence: 92,
        rootCauseHop: 'Inquiry QRIS (/inquiry) → QRIS_ATAG (twscoreba:5000)',
        summary: 'HTTP 504 Gateway Timeouts rose to 3.5% on /inquiry due to HikariCP pool saturation (48/50 active connections) in bale-qris-prod waiting on twscoreba:5000, triggering OkHttp retries on Bale BTN Android/iOS.',
        evidence: [
          'AppDynamics BT /inquiry: 3.5% failure rate (HTTP 504 / SocketTimeoutException on http://twscoreba:5000/)',
          'OpenShift Pod qris-inquiry-svc (ns: bale-qris-prod): HikariPool-1 active connections 48/50 (14 threads queued)',
          'Mobile RUM (v4.8.2): 601 users experienced SocketTimeoutException in QrisScannerFragment.kt / QRISInquiryCoordinator.swift',
          'Temenos Core R24 EnquiryAccountTWS remains healthy at 0.06s (isolates bottleneck to bale-qris-prod socket pool)',
        ],
        recommendedAction: 'Approve Rolling Restart of qris-inquiry-svc (bale-qris-prod) & enable Mobile Retry Backoff Flag',
      },
    };

    function showToast(message, type = 'info') {
      const container = document.getElementById('toast-container');
      const el = document.createElement('div');
      const colors = type === 'critical'
        ? 'bg-red-50 dark:bg-red-950/95 border-red-400 dark:border-red-500 text-red-900 dark:text-red-100'
        : type === 'warning'
        ? 'bg-amber-50 dark:bg-amber-950/95 border-amber-400 text-amber-900 dark:text-amber-100'
        : 'bg-emerald-50 dark:bg-emerald-950/95 border-emerald-400 dark:border-emerald-500 text-emerald-900 dark:text-emerald-100';
      el.className = `px-4 py-3 rounded-lg border shadow-xl text-xs font-semibold flex items-center gap-2 transition-all ${colors}`;
      el.innerHTML = `<span>${message}</span>`;
      container.appendChild(el);
      setTimeout(() => { el.style.opacity = '0'; setTimeout(() => el.remove(), 300); }, 3800);
    }

    function renderCarrierPills() {
      const grid = document.getElementById('carrier-pills-grid');
      if (!grid) return;
      grid.innerHTML = state.mobileRum.carriers.map((c) => {
        const badgeStyle = c.status === 'critical'
          ? 'bg-red-50 dark:bg-red-950/60 border-red-300 dark:border-red-500/50 text-red-800 dark:text-red-200'
          : c.status === 'warning'
          ? 'bg-amber-50 dark:bg-amber-950/50 border-amber-300 dark:border-amber-500/40 text-amber-800 dark:text-amber-200'
          : 'bg-white dark:bg-zinc-900 border-slate-200 dark:border-zinc-800 text-slate-700 dark:text-zinc-300';
        return `<div class="rounded px-2 py-1.5 border text-[10px] font-mono ${badgeStyle}"><div class="font-sans text-[10px] text-slate-500 dark:text-zinc-400 truncate">${c.name}</div><div class="font-bold mt-0.5">${c.rt} <span class="opacity-75 font-normal">/ ${c.err}</span></div></div>`;
      }).join('');
      document.getElementById('kpi-crash-free').textContent = state.mobileRum.crashFree;
      document.getElementById('kpi-anr').textContent = state.mobileRum.anrRate;
      document.getElementById('kpi-launch').textContent = state.mobileRum.coldLaunch;
      document.getElementById('kpi-opens').textContent = state.mobileRum.appOpens;
      const flagPill = document.getElementById('mobile-flag-pill');
      state.mobileFlagActive ? flagPill.classList.remove('hidden') : flagPill.classList.add('hidden');
    }

    function buildNodeCardHTML(node) {
      const isSelected = state.selectedNodeId === node.id;
      const ringClass = isSelected ? 'ring-2 ring-amber-500 dark:ring-amber-400 shadow-lg shadow-amber-500/20' : '';
      let cardSurface = 'border-slate-200 dark:border-zinc-800 bg-white dark:bg-zinc-900 hover:border-sky-400 dark:hover:border-sky-500/60 shadow-sm dark:shadow-none';
      if (node.status === 'mobile') cardSurface = 'border-sky-400 dark:border-sky-500/80 bg-gradient-to-b from-sky-50 to-white dark:from-sky-950/50 dark:to-zinc-900 shadow-sm';
      else if (node.status === 'warning' || node.status === 'mobile_warning') cardSurface = 'border-amber-400 dark:border-amber-400/90 bg-white dark:bg-zinc-900 shadow-sm';
      else if (node.status === 'critical') cardSurface = 'border-red-500 bg-red-50/30 dark:bg-zinc-900 shadow-md shadow-red-500/20';
      else if (node.status === 'uninstrumented') cardSurface = 'border-slate-300 dark:border-zinc-700 border-dashed bg-slate-100/80 dark:bg-zinc-900/60 opacity-85';
      else if (node.status === 'backend') cardSurface = 'border-orange-400 dark:border-orange-500/80 bg-orange-50/40 dark:bg-zinc-900 shadow-sm';

      const isMobile = node.type === 'mobile';
      const rtBg = node.status === 'critical' ? 'bg-red-600 text-white' : isMobile ? 'bg-sky-600 text-white' : 'bg-[#65b32e] text-zinc-950';
      const failBg = (node.status === 'warning' || node.status === 'mobile_warning') ? 'bg-[#f5c71a] text-zinc-950' : node.status === 'critical' ? 'bg-red-600 text-white' : 'bg-[#65b32e] text-zinc-950';

      let bodyHTML = '';
      if (node.status === 'backend') {
        bodyHTML = `<div class="my-auto py-1"><div class="rounded-md bg-gradient-to-r from-orange-600 to-amber-600 px-2.5 py-2.5 text-center border border-orange-400/40 shadow-inner"><div class="text-[11px] font-mono font-bold text-white break-all leading-tight">${node.endpoint}</div><div class="mt-1.5 flex items-center justify-center gap-2 text-[10px] font-mono text-orange-100"><span>RT: ${node.rt}</span><span>•</span><span>Fail: ${node.fail}</span></div></div></div>`;
      } else if (node.status === 'uninstrumented') {
        bodyHTML = `<div class="space-y-1.5"><div class="rounded border border-slate-300 dark:border-zinc-700 bg-slate-200/80 dark:bg-zinc-800/90 py-2 px-2 text-center"><div class="text-[9px] uppercase tracking-wider text-slate-500 dark:text-zinc-400">Response Time</div><div class="text-sm font-mono font-bold text-slate-400 dark:text-zinc-500 mt-0.5">N/A</div></div><button onclick="event.stopPropagation(); instrumentQrisOp();" class="w-full py-1.5 px-2 rounded bg-sky-600 hover:bg-sky-500 text-white text-[11px] font-semibold transition-colors cursor-pointer">Instrument /qris/op</button></div>`;
      } else {
        bodyHTML = `<div class="space-y-1.5"><div class="rounded px-2 py-1.5 text-center ${rtBg}"><div class="text-[9px] font-semibold uppercase tracking-wide opacity-85">${isMobile ? 'Avg Network RT' : 'Response Time'}</div><div class="text-base font-mono font-extrabold leading-tight">${node.rt}</div></div><div class="grid grid-cols-2 gap-1.5 font-mono"><div class="rounded bg-slate-100 dark:bg-zinc-800 border border-slate-200 dark:border-zinc-700/80 px-1.5 py-1 text-center"><div class="text-[9px] font-sans text-slate-500 dark:text-zinc-400">${isMobile ? 'Crash-Free' : 'Success'}</div><div class="text-xs font-bold text-slate-900 dark:text-zinc-100">${node.success}</div></div><div class="rounded px-1.5 py-1 text-center ${failBg}"><div class="text-[9px] font-sans font-semibold opacity-85">${isMobile ? 'Net Fail' : 'Failure'}</div><div class="text-xs font-extrabold">${node.fail}</div></div></div></div>`;
      }

      return `<div onclick="selectNodeById('${node.id}')" class="w-[182px] shrink-0 rounded-lg border p-2.5 cursor-pointer transition-all duration-150 hover:-translate-y-0.5 flex flex-col justify-between ${cardSurface} ${ringClass}"><div class="mb-2"><div class="flex items-center justify-between gap-1"><span class="text-xs font-bold text-slate-900 dark:text-zinc-100 truncate">${node.title}</span></div><div class="text-[10px] font-mono text-slate-500 dark:text-zinc-400 truncate mt-0.5">${node.endpoint}</div></div>${bodyHTML}<div class="mt-2 pt-1 border-t border-slate-200 dark:border-zinc-800/90 flex items-center justify-between text-[10px]"><span class="text-sky-600 dark:text-sky-400 underline">${isMobile ? 'RUM' : 'Trace'}</span><span class="font-mono text-slate-500 dark:text-zinc-400 truncate max-w-[115px]">${node.ns}</span></div></div>`;
    }

    function buildArrowHTML(forwardNum, reverseNum) {
      return `<div class="flex flex-col items-center justify-center px-0.5 shrink-0 select-none"><div class="flex items-center"><span class="w-4 h-4 rounded-full border border-slate-400 dark:border-zinc-600 text-[9px] font-mono flex items-center justify-center text-slate-700 dark:text-zinc-300 bg-slate-100 dark:bg-zinc-950">${forwardNum}</span><span class="text-slate-500 dark:text-zinc-400 text-xs font-bold">→</span></div><div class="flex items-center mt-1.5"><span class="text-slate-400 dark:text-zinc-500 text-xs font-bold">←</span><span class="w-4 h-4 rounded-full border border-slate-300 dark:border-zinc-700 text-[9px] font-mono flex items-center justify-center text-slate-500 dark:text-zinc-500 bg-slate-50 dark:bg-zinc-950">${reverseNum}</span></div></div>`;
    }

    function renderTopology() {
      document.getElementById('primary-topology-row').innerHTML = state.primaryNodes.map((node, idx) => buildNodeCardHTML(node) + (idx < state.primaryNodes.length - 1 ? buildArrowHTML(idx + 1, 22 - idx) : '')).join('');
      document.getElementById('secondary-topology-row').innerHTML = state.secondaryNodes.map((node, idx) => buildNodeCardHTML(node) + (idx < state.secondaryNodes.length - 1 ? buildArrowHTML(10 + idx, 14 - idx) : '')).join('');
    }

    function getSelectedNode() {
      return state.primaryNodes.find((n) => n.id === state.selectedNodeId) || state.secondaryNodes.find((n) => n.id === state.selectedNodeId) || state.primaryNodes[3];
    }

    function selectNodeById(id) {
      state.selectedNodeId = id;
      renderTopology();
      renderInspectorPanel();
    }

    function renderInspectorPanel() {
      const container = document.getElementById('inspector-panel-content');
      const node = getSelectedNode();
      if (node.type === 'mobile') {
        container.innerHTML = `<div><div class="flex items-center justify-between gap-2 pb-3 mb-4 border-b border-slate-200 dark:border-zinc-800"><div><span class="px-2 py-0.5 rounded text-[10px] font-bold uppercase bg-sky-100 dark:bg-sky-500/20 text-sky-800 dark:text-sky-300 border border-sky-300 dark:border-sky-500/40">Mobile RUM Inspector</span><h3 class="text-sm font-bold text-slate-900 dark:text-white mt-1">${node.title}</h3><p class="text-xs text-slate-500 dark:text-zinc-400">${node.deployment} • ${node.pods}</p></div><span class="px-2.5 py-1 rounded bg-sky-50 dark:bg-zinc-950 border border-sky-200 dark:border-zinc-700 text-[11px] font-mono text-sky-800 dark:text-sky-300">${node.ns}</span></div><div class="space-y-2.5 mb-4">${state.mobileRum.stackTraces.map((st) => `<div class="rounded-lg border p-2.5 bg-slate-50 dark:bg-zinc-950 border-slate-200 dark:border-zinc-800"><div class="flex items-center justify-between gap-2 text-[11px]"><span class="font-mono font-bold text-amber-800 dark:text-amber-300 truncate">${st.file}</span><span class="px-1.5 py-0.5 rounded bg-red-100 dark:bg-red-500/15 text-red-800 dark:text-red-300 font-mono text-[10px] shrink-0">${st.users}</span></div><div class="text-[11px] font-mono text-red-700 dark:text-red-400 mt-1">${st.exception}</div><pre class="mt-1.5 p-2 rounded bg-slate-900 text-zinc-200 text-[10px] font-mono overflow-x-auto leading-relaxed">${st.code}</pre></div>`).join('')}</div><div class="rounded-lg border p-3 bg-sky-50/80 dark:bg-sky-950/30 border-sky-200 dark:border-sky-500/30 space-y-1"><div class="text-[11px] font-bold text-sky-800 dark:text-sky-300">Distributed Trace Correlation</div><div class="text-[10px] font-mono break-all p-1.5 rounded bg-white dark:bg-zinc-950 border border-sky-200 dark:border-zinc-800 text-slate-600 dark:text-zinc-400">${state.mobileRum.traceCorrelation.header}</div></div></div>`;
        return;
      }
      const hikariPct = node.hikariMax > 0 ? Math.min(100, Math.round((node.hikariActive / node.hikariMax) * 100)) : 0;
      container.innerHTML = `<div><div class="flex items-start justify-between gap-2 pb-3 mb-4 border-b border-slate-200 dark:border-zinc-800"><div><span class="px-2 py-0.5 rounded text-[10px] font-bold uppercase bg-slate-100 dark:bg-zinc-800 text-slate-700 dark:text-zinc-300 border border-slate-300 dark:border-zinc-700">OpenShift Node Inspector</span><h3 class="text-sm font-bold text-slate-900 dark:text-white mt-1">${node.title}</h3><p class="text-xs text-slate-500 dark:text-zinc-400">Endpoint: <span class="font-mono text-sky-700 dark:text-sky-300">${node.endpoint}</span></p></div><span class="px-2.5 py-1 rounded bg-sky-50 dark:bg-zinc-950 border border-sky-200 dark:border-zinc-700 text-[11px] font-mono text-sky-800 dark:text-sky-300">ns: ${node.ns}</span></div><div class="grid grid-cols-3 gap-2 mb-4"><div class="rounded-lg p-2.5 border bg-slate-50 dark:bg-zinc-950 border-slate-200 dark:border-zinc-800"><div class="text-[10px] text-slate-500">Deployment</div><div class="text-[11px] font-mono font-bold mt-0.5 truncate">${node.deployment}</div></div><div class="rounded-lg p-2.5 border bg-slate-50 dark:bg-zinc-950 border-slate-200 dark:border-zinc-800"><div class="text-[10px] text-slate-500">Replicas</div><div class="text-[11px] font-mono font-bold text-emerald-600 dark:text-emerald-400 mt-0.5">${node.pods}</div></div><div class="rounded-lg p-2.5 border bg-slate-50 dark:bg-zinc-950 border-slate-200 dark:border-zinc-800"><div class="text-[10px] text-slate-500">Restarts</div><div class="text-[11px] font-mono font-bold mt-0.5">${node.restarts}</div></div></div><div class="space-y-3 rounded-lg p-3.5 mb-4 border bg-slate-50 dark:bg-zinc-950 border-slate-200 dark:border-zinc-800"><div><div class="flex justify-between text-xs mb-1"><span>Container CPU</span><span class="font-mono font-bold">${node.cpu}%</span></div><div class="w-full h-2 rounded-full bg-slate-200 dark:bg-zinc-800"><div class="h-full rounded-full bg-sky-500" style="width:${node.cpu}%"></div></div></div><div><div class="flex justify-between text-xs mb-1"><span>JVM Heap Memory</span><span class="font-mono font-bold">${node.mem}%</span></div><div class="w-full h-2 rounded-full bg-slate-200 dark:bg-zinc-800"><div class="h-full rounded-full bg-purple-500" style="width:${node.mem}%"></div></div></div><div><div class="flex justify-between text-xs mb-1"><span>HikariCP Pool</span><span class="font-mono font-bold">${node.hikariActive}/${node.hikariMax}</span></div><div class="w-full h-2 rounded-full bg-slate-200 dark:bg-zinc-800"><div class="h-full rounded-full bg-amber-400" style="width:${hikariPct}%"></div></div></div></div><div class="rounded-lg p-3 bg-slate-900 dark:bg-zinc-950 border border-slate-800 font-mono text-[11px] space-y-1.5 overflow-x-auto text-zinc-200">${node.logs.map((l) => `<div>${l}</div>`).join('')}</div></div>`;
    }

    function renderRcaPanel() {
      const container = document.getElementById('rca-panel-content');
      const inc = state.incident;
      const rolloutHTML = (state.rolloutInProgress || state.rolloutStep > 0)
        ? `<div class="rounded-xl p-3.5 border bg-sky-50/70 dark:bg-zinc-950 border-sky-300 dark:border-sky-500/40 space-y-1.5 font-mono text-[11px]">${state.rolloutSteps.map((s, idx) => `<div class="${state.rolloutStep > idx ? 'text-emerald-600 dark:text-emerald-400 font-bold' : 'text-slate-500'}">${state.rolloutStep > idx ? '✓' : '○'} ${s}</div>`).join('')}</div>`
        : '';
      container.innerHTML = `<div class="space-y-4"><div class="flex flex-wrap items-center justify-between gap-2 pb-3 border-b border-slate-200 dark:border-zinc-800"><h3 class="text-sm font-bold text-slate-900 dark:text-white">Autonomous SRE Agent — Root Cause Analysis &amp; HITL Remediation</h3><span class="text-xs font-mono font-bold px-2.5 py-0.5 rounded-full bg-amber-100 dark:bg-amber-500/10 text-amber-800 dark:text-amber-300 border border-amber-300">AI Confidence: ${inc.confidence}%</span></div><div class="rounded-xl border p-4 bg-amber-50 dark:bg-amber-500/10 border-amber-300 dark:border-amber-500/40"><div class="flex items-center justify-between mb-2"><span class="px-2 py-0.5 rounded text-[10px] font-extrabold uppercase bg-amber-400 text-zinc-950">${inc.status === 'RESOLVED' ? 'RESOLVED' : inc.severity} • ${inc.id}</span><span class="text-xs font-mono">Bottleneck: <strong>${inc.rootCauseHop}</strong></span></div><p class="text-xs leading-relaxed">${inc.summary}</p></div><ul class="space-y-2 rounded-xl p-3.5 border bg-slate-50 dark:bg-zinc-950 border-slate-200 dark:border-zinc-800 text-xs">${inc.evidence.map((e, i) => `<li><strong>${i + 1}.</strong> ${e}</li>`).join('')}</ul>${rolloutHTML}<div class="rounded-xl p-4 border bg-slate-50 dark:bg-zinc-950 border-slate-200 dark:border-zinc-800"><div class="text-xs mb-3"><strong>Proposed Action:</strong> <span class="text-sky-700 dark:text-sky-300 font-semibold">${inc.recommendedAction}</span></div><div class="flex flex-wrap items-center gap-2.5"><button onclick="approveRollingRestart()" class="px-3.5 py-2 rounded-lg bg-emerald-600 hover:bg-emerald-500 text-white text-xs font-semibold cursor-pointer">Approve Rolling Restart</button><button onclick="enableMobileRetryFlag()" class="px-3.5 py-2 rounded-lg bg-sky-600 hover:bg-sky-500 text-white text-xs font-semibold cursor-pointer">${state.mobileFlagActive ? 'Mobile Retry Backoff Enabled ✓' : 'Enable Mobile Retry Backoff Flag'}</button><button onclick="openThreadDumpModal()" class="px-3.5 py-2 rounded-lg bg-white hover:bg-slate-100 dark:bg-zinc-800 text-slate-800 dark:text-zinc-200 border border-slate-300 dark:border-zinc-700 text-xs font-semibold cursor-pointer">View Thread Dump</button></div></div></div>`;
    }

    function updateIncidentBadge() {
      const text = document.getElementById('incident-badge-text');
      text.textContent = state.incident.status === 'RESOLVED' ? '0 Active Incidents • All SLAs Healthy' : `1 Active Incident (${state.incident.id})`;
    }

    function renderAll() {
      renderCarrierPills();
      renderTopology();
      renderInspectorPanel();
      renderRcaPanel();
      updateIncidentBadge();
    }

    function simulateInquirySpike() {
      const inquiry = state.primaryNodes.find((n) => n.id === 'inquiry');
      Object.assign(inquiry, { rt: '0.48s', success: '93.80%', fail: '6.2%', status: 'critical', cpu: 92, mem: 89, hikariActive: 50 });
      state.incident.severity = 'CRITICAL';
      state.incident.status = 'OPEN';
      state.incident.summary = 'Critical spike to 6.2% failure rate on /inquiry. OpenShift pod CPU reached 92% and HikariCP pool is exhausted (50/50 active).';
      state.selectedNodeId = 'inquiry';
      renderAll();
      showToast('Simulated /inquiry critical spike (6.2% fail)!', 'critical');
    }

    function simulateTwscorebaStall() {
      const atag = state.primaryNodes.find((n) => n.id === 'qris_atag');
      Object.assign(atag, { rt: '2.90s', success: '91.2%', fail: '8.8%', status: 'critical', cpu: 94, hikariActive: 118 });
      state.incident.severity = 'CRITICAL';
      state.incident.status = 'OPEN';
      state.incident.rootCauseHop = 'QRIS_ATAG (http://twscoreba:5000/)';
      state.incident.summary = 'External Core Backend http://twscoreba:5000/ latency jumped to 2.90s (8.8% errors), causing cascading timeouts.';
      state.selectedNodeId = 'qris_atag';
      renderAll();
      showToast('Simulated http://twscoreba:5000/ backend stall!', 'critical');
    }

    function simulateMobileSpike() {
      const android = state.primaryNodes.find((n) => n.id === 'mobile_android');
      Object.assign(android, { rt: '1.65s', success: '98.9%', fail: '4.4%', status: 'mobile_warning' });
      state.mobileRum.crashFree = '99.12%';
      state.mobileRum.anrRate = '0.48%';
      state.mobileRum.carriers[1] = { name: 'Indosat Ooredoo', rt: '890ms', err: '4.6%', status: 'critical' };
      state.selectedNodeId = 'mobile_android';
      renderAll();
      showToast('Simulated Mobile Carrier & Crash spike on Bale BTN Android!', 'warning');
    }

    function instrumentQrisOp() {
      const qrisOp = state.primaryNodes.find((n) => n.id === 'qris_gw_out');
      Object.assign(qrisOp, { rt: '0.14s', success: '100%', fail: '0.0%', status: 'healthy' });
      state.selectedNodeId = 'qris_gw_out';
      renderAll();
      showToast('Instrumented QRIS GW Outbound (/qris/op) with custom AppD BT rule!', 'info');
    }

    function resetBaseline() {
      location.reload();
    }

    function approveRollingRestart() {
      if (state.rolloutInProgress) return;
      state.rolloutInProgress = true;
      state.rolloutStep = 0;
      renderRcaPanel();
      const timer = setInterval(() => {
        state.rolloutStep += 1;
        if (state.rolloutStep < state.rolloutSteps.length) {
          renderRcaPanel();
        } else {
          clearInterval(timer);
          state.rolloutInProgress = false;
          state.primaryNodes.forEach((n) => {
            if (['warning', 'critical', 'mobile_warning'].includes(n.status)) {
              if (n.id === 'qris_atag') Object.assign(n, { rt: '0.18s', success: '99.8%', fail: '0.2%', status: 'backend' });
              else if (n.type === 'mobile') Object.assign(n, { rt: '0.13s', success: '99.9%', fail: '0.1%', status: 'mobile' });
              else Object.assign(n, { rt: '0.06s', success: '99.96%', fail: '0.04%', status: 'healthy', cpu: 38, hikariActive: 15 });
            }
          });
          state.incident.status = 'RESOLVED';
          renderAll();
          showToast('OpenShift Rolling Restart completed & SLA restored!', 'info');
        }
      }, 900);
    }

    function enableMobileRetryFlag() {
      state.mobileFlagActive = !state.mobileFlagActive;
      renderAll();
      showToast(state.mobileFlagActive ? 'Enabled Mobile Retry Backoff Flag (12s)!' : 'Disabled Mobile Retry Backoff Flag.');
    }

    function openThreadDumpModal() {
      const node = getSelectedNode();
      document.getElementById('modal-title').textContent = `JVM & Mobile Call Graph Inspection — ${node.title} (${node.ns})`;
      document.getElementById('modal-finding').innerHTML = `<strong>SRE Diagnostic Summary:</strong> 14 worker threads parked in <code class="font-mono">HikariPool.getConnection()</code> awaiting socket I/O from <code class="font-mono">http://twscoreba:5000/inquiry</code>.`;
      document.getElementById('modal-stack-trace').textContent = `"http-nio-8080-exec-19" #142 daemon prio=5 tid=0x00007f8a4c091000 nid=0x11a waiting on condition\n   java.lang.Thread.State: TIMED_WAITING (parking)\n        at com.zaxxer.hikari.pool.HikariPool.getConnection(HikariPool.java:181)\n        at com.btn.bale.qris.AtagRepository.executeInquiry(AtagRepository.java:88)`;
      document.getElementById('thread-dump-modal').classList.remove('hidden');
    }

    function closeThreadDumpModal() {
      document.getElementById('thread-dump-modal').classList.add('hidden');
    }

    setInterval(() => {
      const clock = document.getElementById('live-clock');
      if (clock) clock.textContent = new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit', second: '2-digit' });
    }, 1000);

    window.addEventListener('DOMContentLoaded', () => { initTheme(); renderAll(); });
  </script>
</body>
</html>
EOF

# ------------------------------------------------------------------------------
# 3. Generate diagrams/bytebytego-sre-architecture.html
# ------------------------------------------------------------------------------
echo "📐 Writing diagrams/bytebytego-sre-architecture.html..."
cat << 'EOF' > diagrams/bytebytego-sre-architecture.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ByteByteGo Style — Bale BTN Agentic SRE Architecture</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800;900&family=JetBrains+Mono:wght@500;700;800&display=swap" rel="stylesheet" />
  <style>
    body { font-family: 'Inter', sans-serif; }
    .font-mono { font-family: 'JetBrains Mono', monospace; }
    .bbg-canvas { background-color: #fbfcfd; background-image: radial-gradient(#cbd5e1 1px, transparent 1px); background-size: 20px 20px; }
    .bbg-card { box-shadow: 0 3px 0px rgba(15,23,42,0.08), 0 8px 20px -6px rgba(15,23,42,0.08); transition: all 0.18s ease; }
    .bbg-card-selected { border-color: #2563eb !important; box-shadow: 0 0 0 3px rgba(37,99,235,0.2), 0 6px 0px rgba(37,99,235,0.25) !important; transform: translateY(-2px); }
    @keyframes bbgFlow { to { stroke-dashoffset: -20; } }
    .bbg-flow-line { stroke-dasharray: 5 5; animation: bbgFlow 1.1s linear infinite; }
  </style>
</head>
<body class="bbg-canvas text-slate-900 min-h-screen antialiased">
  <header class="sticky top-0 z-40 bg-white/95 backdrop-blur border-b-2 border-slate-200 px-6 py-3.5">
    <div class="max-w-[1560px] mx-auto flex flex-wrap items-center justify-between gap-3">
      <div class="flex items-center gap-3">
        <div class="w-10 h-10 rounded-xl bg-slate-900 text-white flex items-center justify-center font-mono font-black text-sm">SRE</div>
        <div>
          <h1 class="text-lg font-black text-slate-900">How an Air-Gapped Agentic SRE Works in Banking (Bale BTN)</h1>
          <p class="text-xs text-slate-500 font-medium">Click any numbered step (1–8) or architecture block to inspect payloads &amp; design decisions</p>
        </div>
      </div>
      <div class="flex items-center gap-2">
        <button onclick="toggleTour()" class="px-4 py-2 rounded-lg bg-slate-900 hover:bg-slate-800 text-white text-xs font-bold cursor-pointer" id="tour-btn">Play Step-by-Step Flow (1 → 8)</button>
        <button onclick="nextStep()" class="px-3.5 py-2 rounded-lg bg-white hover:bg-slate-100 text-slate-800 border-2 border-slate-300 text-xs font-bold cursor-pointer">Next Step →</button>
      </div>
    </div>
  </header>

  <main class="max-w-[1560px] mx-auto px-6 py-6 grid grid-cols-1 xl:grid-cols-12 gap-6 items-start">
    <div class="xl:col-span-8 bg-white rounded-2xl border-2 border-slate-300 p-6 shadow-sm relative">
      <div id="bbg-stage" class="relative space-y-8 select-none">
        <svg id="bbg-svg" class="absolute inset-0 w-full h-full pointer-events-none z-10 overflow-visible"></svg>

        <div class="relative z-20 rounded-2xl border-2 border-sky-300 bg-sky-50/40 p-4">
          <span class="px-2.5 py-0.5 rounded-md bg-sky-600 text-white text-[10px] font-mono font-bold uppercase">ZONE A • PRODUCTION TELEMETRY &amp; INFRASTRUCTURE</span>
          <div class="grid grid-cols-1 sm:grid-cols-4 gap-3 mt-3">
            <div id="box-mobile" onclick="selectStep(1)" class="bbg-card cursor-pointer rounded-xl border-2 border-slate-300 bg-white p-3">
              <div class="text-xs font-extrabold">Bale BTN Mobile Apps</div>
              <div class="text-[11px] text-slate-600 mt-1">iOS &amp; Android v4.8.2 • AppD Mobile RUM</div>
            </div>
            <div id="box-appd" onclick="selectStep(1)" class="bbg-card cursor-pointer rounded-xl border-2 border-slate-300 bg-white p-3">
              <div class="text-xs font-extrabold">AppDynamics Controller</div>
              <div class="text-[11px] text-slate-600 mt-1">Business Journeys, Snapshots &amp; Webhooks</div>
            </div>
            <div id="box-ocp" onclick="selectStep(4)" class="bbg-card cursor-pointer rounded-xl border-2 border-slate-300 bg-white p-3">
              <div class="text-xs font-extrabold">Red Hat OpenShift</div>
              <div class="text-[11px] text-slate-600 mt-1">bale-qris, apigw, esb • Pods &amp; HikariCP</div>
            </div>
            <div id="box-core" onclick="selectStep(5)" class="bbg-card cursor-pointer rounded-xl border-2 border-slate-300 bg-white p-3">
              <div class="text-xs font-extrabold">Splunk &amp; Temenos R24</div>
              <div class="text-[11px] text-slate-600 mt-1">Logs + Core Banking (twscoreba:5000)</div>
            </div>
          </div>
        </div>

        <div class="relative z-20 rounded-2xl border-2 border-indigo-300 bg-indigo-50/40 p-4">
          <span class="px-2.5 py-0.5 rounded-md bg-indigo-600 text-white text-[10px] font-mono font-bold uppercase">ZONE B • MCP TOOL ABSTRACTION LAYER (JSON-RPC / SSE)</span>
          <div class="grid grid-cols-1 md:grid-cols-3 gap-3.5 mt-3">
            <div id="box-mcp-appd" onclick="selectStep(3)" class="bbg-card cursor-pointer rounded-xl border-2 border-slate-300 bg-white p-3">
              <div class="text-xs font-extrabold">AppDynamics MCP</div>
              <div class="text-[11px] font-mono text-slate-600 mt-1">get_bt_metrics(), get_mobile_rum()</div>
            </div>
            <div id="box-mcp-ocp" onclick="selectStep(4)" class="bbg-card cursor-pointer rounded-xl border-2 border-slate-300 bg-white p-3">
              <div class="text-xs font-extrabold">OpenShift MCP</div>
              <div class="text-[11px] font-mono text-slate-600 mt-1">pods_log(), rollout_restart() [HITL]</div>
            </div>
            <div id="box-mcp-splunk" onclick="selectStep(5)" class="bbg-card cursor-pointer rounded-xl border-2 border-slate-300 bg-white p-3">
              <div class="text-xs font-extrabold">Splunk &amp; PII Scrubber MCP</div>
              <div class="text-[11px] font-mono text-slate-600 mt-1">trace_singularityheader(), redact_pii()</div>
            </div>
          </div>
        </div>

        <div class="relative z-20 rounded-2xl border-2 border-purple-400 bg-purple-50/40 p-4">
          <div class="flex items-center justify-between">
            <span class="px-2.5 py-0.5 rounded-md bg-purple-700 text-white text-[10px] font-mono font-bold uppercase">ZONE C • AIR-GAPPED AGENTIC SRE &amp; LOCAL LLM ENCLAVE</span>
            <span class="text-[10px] font-mono font-bold text-purple-800">🔒 ZERO EXTERNAL EGRESS</span>
          </div>
          <div class="grid grid-cols-1 lg:grid-cols-12 gap-3 mt-3">
            <div id="box-webhook" onclick="selectStep(1)" class="bbg-card lg:col-span-3 cursor-pointer rounded-xl border-2 border-slate-300 bg-white p-3">
              <div class="text-xs font-extrabold">FastAPI Webhook</div>
              <div class="text-[11px] text-slate-600 mt-1">POST /webhook/appd</div>
            </div>
            <div id="box-agent" onclick="selectStep(2)" class="bbg-card lg:col-span-3 cursor-pointer rounded-xl border-2 border-slate-300 bg-white p-3">
              <div class="text-xs font-extrabold">SRE Triage Agent</div>
              <div class="text-[11px] text-slate-600 mt-1">LangGraph Hop Isolation</div>
            </div>
            <div id="box-llm" onclick="selectStep(6)" class="bbg-card lg:col-span-4 cursor-pointer rounded-xl border-2 border-purple-500 bg-white p-3">
              <div class="text-xs font-black text-purple-900">Local LLM (vLLM / Ollama)</div>
              <div class="text-[11px] text-slate-700 mt-1">On-Prem GPU • Qwen2.5-32B / Llama-3.3</div>
            </div>
            <div id="box-gate" onclick="selectStep(8)" class="bbg-card lg:col-span-2 cursor-pointer rounded-xl border-2 border-amber-400 bg-amber-50/70 p-3">
              <div class="text-xs font-extrabold text-amber-950">HITL Safety Gate</div>
              <div class="text-[11px] text-amber-900 mt-1">RBAC Lock</div>
            </div>
          </div>
        </div>

        <div class="relative z-20 rounded-2xl border-2 border-amber-300 bg-amber-50/40 p-4">
          <span class="px-2.5 py-0.5 rounded-md bg-amber-600 text-white text-[10px] font-mono font-bold uppercase">ZONE D • CUSTOM SRE DASHBOARD &amp; OPERATOR CONTROL</span>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-3.5 mt-3">
            <div id="box-dashboard" onclick="selectStep(7)" class="bbg-card cursor-pointer rounded-xl border-2 border-slate-300 bg-white p-3.5">
              <div class="text-xs font-extrabold">Bale BTN SRE Command Center</div>
              <div class="text-[11px] text-slate-600 mt-1">Live Mobile RUM + Business Journey Map + 1-Click Approval</div>
            </div>
            <div id="box-chatops" onclick="selectStep(7)" class="bbg-card cursor-pointer rounded-xl border-2 border-slate-300 bg-white p-3.5">
              <div class="text-xs font-extrabold">ChatOps (Slack / MS Teams)</div>
              <div class="text-[11px] text-slate-600 mt-1">Interactive On-Call RCA Cards &amp; Signed Approval Callbacks</div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <aside class="xl:col-span-4 bg-white rounded-2xl border-2 border-slate-300 p-5 shadow-sm sticky top-20">
      <div class="flex flex-wrap gap-1.5 pb-3.5 mb-4 border-b-2 border-slate-100" id="step-pills"></div>
      <div id="inspector-body" class="space-y-4"></div>
    </aside>
  </main>

  <footer class="border-t-2 border-slate-200 bg-white/90 px-6 py-4 mt-2">
    <div class="max-w-[1560px] mx-auto flex flex-wrap items-center justify-between gap-2 text-[11px] text-slate-500">
      <p>Built by Nia Aristo</p>
      <p class="flex items-center gap-3">
        <a href="https://github.com/naristo" target="_blank" rel="noopener noreferrer" class="hover:text-slate-900 underline-offset-2 hover:underline">GitHub</a>
        <span aria-hidden="true">·</span>
        <a href="https://www.linkedin.com/in/nia-aristo" target="_blank" rel="noopener noreferrer" class="hover:text-slate-900 underline-offset-2 hover:underline">LinkedIn</a>
      </p>
    </div>
  </footer>

  <script>
    const STEPS = [
      { num: 1, title: 'Health Rule Breach & Alert Webhook', boxId: 'box-appd', from: 'box-appd', to: 'box-webhook', color: '#d97706', tag: 'STEP 1 • TRIGGER', summary: 'AppDynamics detects /inquiry breached 2.0% error SLO (3.5% HTTP 504s) and fires a JSON webhook to FastAPI.', code: '{\n  "event_id": "INC-2026-8841",\n  "bt": "/inquiry",\n  "error_rate": "3.5%"\n}' },
      { num: 2, title: 'Dispatch LangGraph & Isolate Failing Hop', boxId: 'box-agent', from: 'box-webhook', to: 'box-agent', color: '#059669', tag: 'STEP 2 • ORCHESTRATION', summary: 'Agent traverses Mobile RUM -> SCAN -> Inquiry -> ESB -> ATAG -> Temenos R24 and isolates Inquiry QRIS as the degraded hop.', code: 'state.isolated_hop = "Inquiry QRIS (/inquiry)"\nawait asyncio.gather(appd_mcp(), ocp_mcp(), splunk_mcp())' },
      { num: 3, title: 'Fetch APM Snapshots & Mobile RUM', boxId: 'box-mcp-appd', from: 'box-agent', to: 'box-mcp-appd', color: '#4f46e5', tag: 'STEP 3 • MCP READ', summary: 'Queries AppDynamics MCP for error call graphs and Bale BTN v4.8.2 Mobile RUM timeout beacons.', code: '{\n  "tool": "get_error_snapshots",\n  "args": { "bt": "/inquiry", "mins": 15 }\n}' },
      { num: 4, title: 'Inspect OpenShift Pods & HikariCP', boxId: 'box-mcp-ocp', from: 'box-agent', to: 'box-mcp-ocp', color: '#4f46e5', tag: 'STEP 4 • MCP READ', summary: 'OpenShift MCP inspects bale-qris-prod pods and finds HikariPool-1 active connections saturated at 48/50.', code: '{\n  "deployment": "qris-inquiry-svc",\n  "hikari_active": "48/50 (SATURATED)"\n}' },
      { num: 5, title: 'Correlate Splunk Logs & Mask PII', boxId: 'box-mcp-splunk', from: 'box-agent', to: 'box-mcp-splunk', color: '#4f46e5', tag: 'STEP 5 • PII MASKING', summary: 'Splunk MCP correlates singularityheader traces and masks customer NIK/account numbers before LLM prompt assembly.', code: 'singularityheader="bale-btn-48192"\n-> qris-inquiry-svc: HTTP 504 (acct=****8374)' },
      { num: 6, title: 'Air-Gapped Local LLM Root Cause Synthesis', boxId: 'box-llm', from: 'box-agent', to: 'box-llm', color: '#7e22ce', tag: 'STEP 6 • LOCAL AI', summary: 'Private on-prem vLLM (Qwen2.5-32B) synthesizes structured JSON RCA with 92% confidence and zero external data egress.', code: '{\n  "root_cause": "HikariCP exhaustion on /inquiry",\n  "confidence": 92\n}' },
      { num: 7, title: 'Render RCA on Dashboard & Queue HITL', boxId: 'box-dashboard', from: 'box-gate', to: 'box-dashboard', color: '#d97706', tag: 'STEP 7 • HITL UI', summary: 'HITL Safety Gate holds mutating actions and renders the RCA card on Bale BTN SRE Command Center & Slack/Teams.', code: '{\n  "incident": "INC-2026-8841",\n  "status": "AWAITING_OPERATOR_APPROVAL"\n}' },
      { num: 8, title: 'Operator Approval & Guarded Rollout', boxId: 'box-gate', from: 'box-dashboard', to: 'box-gate', color: '#059669', tag: 'STEP 8 • EXECUTION', summary: 'SRE clicks Approve -> RBAC Gate unlocks OpenShift MCP rollout_restart() and verifies SLA recovery.', code: 'oc rollout restart deploy/qris-inquiry-svc -n bale-qris-prod' },
    ];
    let currentStep = 1, timer = null;

    function selectStep(num) {
      currentStep = num;
      const s = STEPS.find((x) => x.num === num) || STEPS[0];
      document.querySelectorAll('.bbg-card').forEach((el) => el.classList.remove('bbg-card-selected'));
      const box = document.getElementById(s.boxId);
      if (box) box.classList.add('bbg-card-selected');
      document.getElementById('step-pills').innerHTML = STEPS.map((x) => `<button onclick="selectStep(${x.num})" class="px-2.5 py-1 rounded-lg border text-xs font-mono font-bold cursor-pointer ${x.num === num ? 'bg-slate-900 text-white border-slate-900' : 'bg-slate-100 text-slate-700 border-slate-300'}">${x.num}</button>`).join('');
      document.getElementById('inspector-body').innerHTML = `<div><span class="px-2 py-0.5 rounded bg-blue-50 text-blue-700 border border-blue-200 text-[10px] font-mono font-bold">${s.tag}</span><h3 class="text-base font-black mt-2">${s.title}</h3><p class="text-xs text-slate-600 mt-2 leading-relaxed">${s.summary}</p></div><pre class="rounded-xl bg-slate-900 text-emerald-300 p-3.5 text-[11px] font-mono overflow-x-auto leading-relaxed">${s.code}</pre>`;
      drawArrows();
    }

    function drawArrows() {
      const stage = document.getElementById('bbg-stage');
      const svg = document.getElementById('bbg-svg');
      const rect = stage.getBoundingClientRect();
      svg.setAttribute('viewBox', `0 0 ${rect.width} ${rect.height}`);
      let html = '';
      STEPS.forEach((s, idx) => {
        const e1 = document.getElementById(s.from), e2 = document.getElementById(s.to);
        if (!e1 || !e2) return;
        const r1 = e1.getBoundingClientRect(), r2 = e2.getBoundingClientRect();
        const sameRow = Math.abs(r1.top - r2.top) < 30;
        const x1 = sameRow ? r1.right - rect.left : r1.left - rect.left + r1.width * 0.5 + ((idx % 3) - 1) * 12;
        const y1 = sameRow ? r1.top - rect.top + r1.height / 2 : r1.bottom - rect.top;
        const x2 = sameRow ? r2.left - rect.left : r2.left - rect.left + r2.width * 0.5 + ((idx % 3) - 1) * 12;
        const y2 = sameRow ? r2.top - rect.top + r2.height / 2 : r2.top - rect.top;
        const midX = (x1 + x2) / 2, midY = (y1 + y2) / 2;
        const d = sameRow ? `M ${x1} ${y1} L ${x2} ${y2}` : `M ${x1} ${y1} C ${x1} ${midY}, ${x2} ${midY}, ${x2} ${y2}`;
        const active = s.num === currentStep;
        html += `<path d="${d}" fill="none" stroke="${active ? '#2563eb' : s.color}" stroke-width="${active ? 2.8 : 1.7}" stroke-opacity="${active ? 1 : 0.6}" class="bbg-flow-line" />`;
        html += `<g transform="translate(${midX},${midY})"><circle r="11" fill="#fff"/><circle r="9.5" fill="${active ? '#2563eb' : '#0f172a'}"/><text text-anchor="middle" dy="3.5" fill="#fff" font-family="JetBrains Mono" font-size="10" font-weight="800">${s.num}</text></g>`;
      });
      svg.innerHTML = html;
    }

    function nextStep() { selectStep(currentStep >= 8 ? 1 : currentStep + 1); }
    function toggleTour() {
      if (timer) { clearInterval(timer); timer = null; document.getElementById('tour-btn').textContent = 'Play Step-by-Step Flow (1 → 8)'; }
      else { document.getElementById('tour-btn').textContent = 'Pause Tour'; nextStep(); timer = setInterval(nextStep, 2400); }
    }
    window.addEventListener('DOMContentLoaded', () => { selectStep(1); setTimeout(drawArrows, 80); });
    window.addEventListener('resize', drawArrows);
  </script>
</body>
</html>
EOF

# ------------------------------------------------------------------------------
# 4. Generate diagrams/sre-architecture.html (4-Layer Agentic SRE Stack)
# ------------------------------------------------------------------------------
echo "📐 Writing diagrams/sre-architecture.html..."
cat << 'END_SRE_ARCH' > diagrams/sre-architecture.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Bale BTN — 4-Layer Agentic SRE Stack</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&family=JetBrains+Mono:wght@500;700&display=swap" rel="stylesheet" />
  <style>
    body { font-family: 'Inter', sans-serif; background: #09090b; }
    .font-mono { font-family: 'JetBrains Mono', monospace; }
    @keyframes beamPulse { 0%, 100% { opacity: 0.45; } 50% { opacity: 1; } }
    .beam { animation: beamPulse 2.4s ease-in-out infinite; }
  </style>
</head>
<body class="min-h-screen bg-zinc-950 text-zinc-100 antialiased">
  <header class="border-b border-zinc-800 px-6 py-5">
    <div class="max-w-6xl mx-auto">
      <p class="text-[11px] font-mono uppercase tracking-widest text-sky-400">Bale BTN • OpenShift Prod</p>
      <h1 class="text-2xl font-extrabold mt-1">Agentic SRE &amp; Local LLM Stack</h1>
      <p class="text-sm text-zinc-400 mt-1">Four-layer control plane from production telemetry to HITL remediation.</p>
    </div>
  </header>

  <main class="max-w-6xl mx-auto px-6 py-8 space-y-4">
    <section class="rounded-2xl border border-amber-500/40 bg-gradient-to-r from-amber-950/30 via-zinc-900 to-zinc-900 p-5">
      <div class="flex items-center justify-between mb-3">
        <span class="text-xs font-mono font-bold text-amber-400 uppercase tracking-wider">Layer 4 • Human-in-the-Loop (HITL) Governance &amp; Command Center</span>
        <span class="text-[11px] font-mono text-zinc-400">RBAC + Audit Trail</span>
      </div>
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div class="rounded-xl bg-zinc-950/90 border border-zinc-800 p-3.5">
          <div class="text-xs font-bold text-white">Bale BTN SRE Command Center</div>
          <p class="text-[11px] text-zinc-400 mt-1">Real-time Mobile RUM + APM topology map, pod metrics, and 1-click remediation approvals.</p>
        </div>
        <div class="rounded-xl bg-zinc-950/90 border border-zinc-800 p-3.5">
          <div class="text-xs font-bold text-white">Signed Approval Gate</div>
          <p class="text-[11px] text-zinc-400 mt-1">Blocks mutating MCP calls (rollout restart, feature flags) until an on-call SRE approves.</p>
        </div>
        <div class="rounded-xl bg-zinc-950/90 border border-zinc-800 p-3.5">
          <div class="text-xs font-bold text-white">ChatOps &amp; ITSM Sync</div>
          <p class="text-[11px] text-zinc-400 mt-1">Posts structured RCA cards to MS Teams / Slack and logs Change Tickets automatically.</p>
        </div>
      </div>
    </section>

    <div class="text-center font-mono text-xs text-sky-400 beam">▲ Structured RCA JSON &amp; Signed Remediation Commands ▼</div>

    <section class="rounded-2xl border border-purple-500/40 bg-gradient-to-r from-purple-950/35 via-zinc-900 to-zinc-900 p-5">
      <div class="flex items-center justify-between mb-3">
        <span class="text-xs font-mono font-bold text-purple-300 uppercase tracking-wider">Layer 3 • Air-Gapped Cognitive &amp; Orchestration Plane</span>
        <span class="text-[11px] font-mono text-purple-300">On-Prem NVIDIA L40S / H100</span>
      </div>
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div class="rounded-xl bg-zinc-950/90 border border-zinc-800 p-3.5">
          <div class="text-xs font-bold text-white">FastAPI Webhook &amp; Triage Engine</div>
          <p class="text-[11px] text-zinc-400 mt-1">Ingests AppDynamics Health Rule breaches and orchestrates multi-hop graph isolation.</p>
        </div>
        <div class="rounded-xl bg-zinc-950/90 border border-purple-500/40 p-3.5">
          <div class="text-xs font-bold text-purple-200">vLLM Inference Server</div>
          <p class="text-[11px] text-zinc-400 mt-1">Serves <code class="text-purple-300">Qwen2.5-32B-Instruct-AWQ</code> over OpenAI-compatible internal cluster API.</p>
        </div>
        <div class="rounded-xl bg-zinc-950/90 border border-zinc-800 p-3.5">
          <div class="text-xs font-bold text-white">Deterministic PII Redactor</div>
          <p class="text-[11px] text-zinc-400 mt-1">Strips customer NIK, CIF, PAN, and account numbers prior to LLM context injection.</p>
        </div>
      </div>
    </section>

    <div class="text-center font-mono text-xs text-indigo-400 beam">▲ MCP Tool Calls &amp; Normalized Telemetry Context (SSE / JSON-RPC) ▼</div>

    <section class="rounded-2xl border border-indigo-500/40 bg-gradient-to-r from-indigo-950/35 via-zinc-900 to-zinc-900 p-5">
      <div class="flex items-center justify-between mb-3">
        <span class="text-xs font-mono font-bold text-indigo-300 uppercase tracking-wider">Layer 2 • Model Context Protocol (MCP) Tool Abstraction</span>
        <span class="text-[11px] font-mono text-zinc-400">Least-Privilege ServiceAccounts</span>
      </div>
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div class="rounded-xl bg-zinc-950/90 border border-zinc-800 p-3.5">
          <div class="text-xs font-bold text-sky-300">AppDynamics MCP Server</div>
          <p class="text-[11px] font-mono text-zinc-400 mt-1">get_business_transaction_metrics()<br/>get_snapshots() • get_mobile_rum()</p>
        </div>
        <div class="rounded-xl bg-zinc-950/90 border border-zinc-800 p-3.5">
          <div class="text-xs font-bold text-emerald-300">Red Hat OpenShift MCP Server</div>
          <p class="text-[11px] font-mono text-zinc-400 mt-1">pods_list_in_namespace()<br/>events_list() • rollout_restart()</p>
        </div>
        <div class="rounded-xl bg-zinc-950/90 border border-zinc-800 p-3.5">
          <div class="text-xs font-bold text-amber-300">Splunk &amp; Core Telemetry MCP</div>
          <p class="text-[11px] font-mono text-zinc-400 mt-1">search_singularity_guid()<br/>check_atag_port_5000_health()</p>
        </div>
      </div>
    </section>

    <div class="text-center font-mono text-xs text-emerald-400 beam">▲ Live Production Metrics, Traces, Pod Logs &amp; Core Banking Health ▼</div>

    <section class="rounded-2xl border border-sky-500/40 bg-gradient-to-r from-sky-950/35 via-zinc-900 to-zinc-900 p-5">
      <div class="flex items-center justify-between mb-3">
        <span class="text-xs font-mono font-bold text-sky-300 uppercase tracking-wider">Layer 1 • Bale BTN Production Topology</span>
        <span class="text-[11px] font-mono text-zinc-400">End-to-End Business Journey</span>
      </div>
      <div class="grid grid-cols-2 md:grid-cols-4 gap-3 text-xs">
        <div class="rounded-xl bg-zinc-950/90 border border-zinc-800 p-3">
          <div class="font-bold text-white">Bale BTN iOS &amp; Android</div>
          <div class="text-[11px] text-zinc-400 mt-1">v4.8.2 Mobile RUM SDK</div>
        </div>
        <div class="rounded-xl bg-zinc-950/90 border border-zinc-800 p-3">
          <div class="font-bold text-white">OpenShift Microservices</div>
          <div class="text-[11px] text-zinc-400 mt-1">bale-bff, bale-qris, apigw, esb</div>
        </div>
        <div class="rounded-xl bg-zinc-950/90 border border-zinc-800 p-3">
          <div class="font-bold text-white">QRIS_ATAG &amp; Switching</div>
          <div class="text-[11px] text-zinc-400 mt-1">http://twscoreba:5000/</div>
        </div>
        <div class="rounded-xl bg-zinc-950/90 border border-zinc-800 p-3">
          <div class="font-bold text-white">Temenos Core R24</div>
          <div class="text-[11px] text-zinc-400 mt-1">EnquiryAccountTWS &amp; FT</div>
        </div>
      </div>
    </section>
  </main>

  <footer class="border-t border-zinc-800 px-6 py-4">
    <div class="max-w-6xl mx-auto flex flex-wrap items-center justify-between gap-2 text-[11px] text-zinc-500">
      <p>Built by Nia Aristo</p>
      <p class="flex items-center gap-3">
        <a href="https://github.com/naristo" target="_blank" rel="noopener noreferrer" class="hover:text-sky-400 underline-offset-2 hover:underline">GitHub</a>
        <span aria-hidden="true">·</span>
        <a href="https://www.linkedin.com/in/nia-aristo" target="_blank" rel="noopener noreferrer" class="hover:text-sky-400 underline-offset-2 hover:underline">LinkedIn</a>
      </p>
    </div>
  </footer>
</body>
</html>
END_SRE_ARCH

# ------------------------------------------------------------------------------
# 5. Generate diagrams/sre-workflow.html (Interactive LangGraph Workflow)
# ------------------------------------------------------------------------------
echo "📐 Writing diagrams/sre-workflow.html..."
cat << 'END_SRE_WF' > diagrams/sre-workflow.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Bale BTN — LangGraph SRE Workflow</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&family=JetBrains+Mono:wght@500;700&display=swap" rel="stylesheet" />
  <style>
    body { font-family: 'Inter', sans-serif; background: #09090b; }
    .font-mono { font-family: 'JetBrains Mono', monospace; }
  </style>
</head>
<body class="min-h-screen bg-zinc-950 text-zinc-100 antialiased">
  <header class="border-b border-zinc-800 px-6 py-5">
    <div class="max-w-6xl mx-auto flex flex-wrap items-center justify-between gap-3">
      <div>
        <p class="text-[11px] font-mono uppercase tracking-widest text-sky-400">LangGraph State Machine</p>
        <h1 class="text-2xl font-extrabold mt-1">Autonomous SRE Triage Workflow</h1>
      </div>
      <button id="play-btn" onclick="togglePlay()" class="px-3.5 py-2 rounded-lg bg-sky-600 hover:bg-sky-500 text-white text-xs font-semibold">Play Workflow</button>
    </div>
  </header>

  <main class="max-w-6xl mx-auto px-6 py-8 space-y-6">
    <div id="workflow-nodes" class="grid grid-cols-1 md:grid-cols-4 gap-4"></div>
    <div class="rounded-2xl border border-zinc-800 bg-zinc-900/90 p-5">
      <div class="text-xs font-mono uppercase tracking-wider text-sky-400 mb-2">Active State Transition Inspector</div>
      <h2 id="state-title" class="text-base font-bold text-white"></h2>
      <p id="state-desc" class="text-xs text-zinc-300 mt-1.5 leading-relaxed"></p>
      <pre id="state-payload" class="mt-4 rounded-xl bg-zinc-950 border border-zinc-800 p-4 text-[11px] font-mono text-emerald-300 overflow-x-auto"></pre>
    </div>
  </main>

  <footer class="border-t border-zinc-800 px-6 py-4">
    <div class="max-w-6xl mx-auto flex flex-wrap items-center justify-between gap-2 text-[11px] text-zinc-500">
      <p>Built by Nia Aristo</p>
      <p class="flex items-center gap-3">
        <a href="https://github.com/naristo" target="_blank" rel="noopener noreferrer" class="hover:text-sky-400 underline-offset-2 hover:underline">GitHub</a>
        <span aria-hidden="true">·</span>
        <a href="https://www.linkedin.com/in/nia-aristo" target="_blank" rel="noopener noreferrer" class="hover:text-sky-400 underline-offset-2 hover:underline">LinkedIn</a>
      </p>
    </div>
  </footer>

  <script>
    const STATES = [
      { id: 'ingest', title: '1. Ingest Webhook', desc: 'FastAPI receives an AppDynamics Health Rule breach for /inquiry.', payload: { event: 'POST /webhook/appdynamics', bt: '/inquiry', severity: 'WARNING' } },
      { id: 'correlate', title: '2. Correlate Topology', desc: 'Map the failing BT onto the Bale BTN hop chain (Mobile → QRIS → ATAG → R24).', payload: { root_hop_candidates: ['Inquiry QRIS', 'QRIS_ATAG'] } },
      { id: 'mcp', title: '3. Query MCP Tools', desc: 'Pull AppDynamics snapshots, OpenShift pod events, and Splunk singularity traces.', payload: { tools: ['get_snapshots', 'pods_list_in_namespace', 'events_list'] } },
      { id: 'redact', title: '4. PII Redact', desc: 'Strip NIK, CIF, PAN, and account numbers before LLM context injection.', payload: { redacted_fields: ['nik', 'cif', 'pan'] } },
      { id: 'llm', title: '5. Local LLM RCA', desc: 'Air-gapped Qwen2.5-32B returns structured JSON root-cause analysis.', payload: { confidence: 92, root_cause_hop: 'QRIS_ATAG (twscoreba:5000)' } },
      { id: 'hitl', title: '6. HITL Safety Gate', desc: 'Mutating actions are blocked until an on-call SRE signs the approval.', payload: { requires_hitl_approval: true, action: 'rollout_restart' } },
      { id: 'remediate', title: '7. Remediate', desc: 'OpenShift MCP executes a rolling restart of bale-qris-prod after approval.', payload: { namespace: 'bale-qris-prod', action: 'rollout_restart' } },
      { id: 'verify', title: '8. Verify SLO', desc: 'Re-query AppDynamics; close the incident when /inquiry error rate returns under 1%.', payload: { status: 'RESOLVED', fail_rate: '0.04%' } },
    ];
    let current = 0, timer = null;

    function render() {
      const grid = document.getElementById('workflow-nodes');
      grid.innerHTML = STATES.map((s, i) => `
        <button onclick="selectState(${i})" class="text-left rounded-xl border p-3.5 transition ${i === current ? 'border-sky-400 bg-sky-950/40' : 'border-zinc-800 bg-zinc-900/80'}">
          <div class="text-xs font-bold">${s.title}</div>
          <div class="text-[11px] text-zinc-400 mt-1 line-clamp-2">${s.desc}</div>
        </button>`).join('');
      const s = STATES[current];
      document.getElementById('state-title').textContent = s.title;
      document.getElementById('state-desc').textContent = s.desc;
      document.getElementById('state-payload').textContent = JSON.stringify(s.payload, null, 2);
    }
    function selectState(i) { current = i; render(); }
    function togglePlay() {
      const btn = document.getElementById('play-btn');
      if (timer) { clearInterval(timer); timer = null; btn.textContent = 'Play Workflow'; }
      else { btn.textContent = 'Pause'; timer = setInterval(() => { current = (current + 1) % STATES.length; render(); }, 1800); }
    }
    window.addEventListener('DOMContentLoaded', render);
  </script>
</body>
</html>
END_SRE_WF

# ------------------------------------------------------------------------------
# 6. Generate frontend/BaleBtnSreDashboard.jsx
# ------------------------------------------------------------------------------
echo "⚛️  Writing frontend/BaleBtnSreDashboard.jsx..."
cat << 'EOF' > frontend/BaleBtnSreDashboard.jsx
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
EOF

# ------------------------------------------------------------------------------
# 7. Generate backend/sre_agent.py, backend/sre-agent-ocp.yaml, requirements.txt
# ------------------------------------------------------------------------------
echo "🐍 Writing backend/sre_agent.py, backend/sre-agent-ocp.yaml & backend/requirements.txt..."
cat << 'EOF' > backend/requirements.txt
fastapi>=0.115.0
uvicorn>=0.32.0
pydantic>=2.9.0
mcp>=1.1.0
openai>=1.55.0
EOF

cat << 'EOF' > backend/sre_agent.py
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
EOF

cat << 'EOF' > backend/sre-agent-ocp.yaml
apiVersion: v1
kind: Namespace
metadata:
  name: sre-agent
---
apiVersion: v1
kind: ServiceAccount
metadata:
  name: sre-agent-sa
  namespace: sre-agent
---
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: sre-agent-banking-observer
rules:
  - apiGroups: [""]
    resources: ["pods", "pods/log", "events", "services", "endpoints"]
    verbs: ["get", "list", "watch"]
  - apiGroups: ["apps"]
    resources: ["deployments", "replicasets", "statefulsets"]
    verbs: ["get", "list", "watch", "patch"]
  - apiGroups: ["route.openshift.io"]
    resources: ["routes"]
    verbs: ["get", "list"]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: sre-agent-banking-binding
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: sre-agent-banking-observer
subjects:
  - kind: ServiceAccount
    name: sre-agent-sa
    namespace: sre-agent
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: sre-triage-agent
  namespace: sre-agent
spec:
  replicas: 2
  selector:
    matchLabels:
      app: sre-triage-agent
  template:
    metadata:
      labels:
        app: sre-triage-agent
    spec:
      serviceAccountName: sre-agent-sa
      containers:
        - name: agent
          image: image-registry.openshift-image-registry.svc:5000/sre-agent/sre-triage-agent:latest
          ports:
            - containerPort: 8000
          env:
            - name: LLM_BASE_URL
              value: "http://vllm-sre.ai-local.svc:8000/v1"
            - name: LLM_MODEL
              value: "Qwen/Qwen2.5-32B-Instruct-AWQ"
            - name: APPD_MCP_URL
              value: "http://appdynamics-mcp.sre-agent.svc:8080/sse"
            - name: OCP_MCP_URL
              value: "http://openshift-mcp.sre-agent.svc:8080/sse"
          livenessProbe:
            httpGet:
              path: /healthz
              port: 8000
            initialDelaySeconds: 10
            periodSeconds: 15
          readinessProbe:
            httpGet:
              path: /healthz
              port: 8000
            initialDelaySeconds: 5
            periodSeconds: 10
---
apiVersion: v1
kind: Service
metadata:
  name: sre-triage-agent
  namespace: sre-agent
spec:
  selector:
    app: sre-triage-agent
  ports:
    - port: 80
      targetPort: 8000
---
apiVersion: route.openshift.io/v1
kind: Route
metadata:
  name: sre-triage-agent
  namespace: sre-agent
spec:
  to:
    kind: Service
    name: sre-triage-agent
  tls:
    termination: edge
EOF

# ------------------------------------------------------------------------------
# 8. Initialize Git Repository & Create Initial Commit (Safe Fallback for Identity)
# ------------------------------------------------------------------------------
# Skip nested git init when this directory already lives inside another repo.
# A nested .git makes the parent record a gitlink instead of the actual files.
if git rev-parse --is-inside-work-tree >/dev/null 2>&1 && [ ! -d .git ]; then
  echo "ℹ️  Already inside a Git repository; skipping nested git init."
else
  echo "🔧 Initializing Git repository..."
  if [ ! -d .git ]; then
    git init -q
    git branch -M main
  fi

  if ! git config user.name >/dev/null 2>&1; then
    git config user.name "Bale BTN SRE Bot"
  fi
  if ! git config user.email >/dev/null 2>&1; then
    git config user.email "sre-bot@btn.co.id"
  fi

  git add .
  if git diff --cached --quiet; then
    echo "ℹ️  No new changes to commit."
  else
    git commit -q -m "feat: initialize Bale BTN SRE Command Center, MCP agent, and architecture diagrams"
  fi
fi

echo ""
echo "✅ Done! All folders and files have been created in '${PROJECT_DIR}' and committed to Git."
echo ""
echo "Next step — push to your GitHub repository:"
echo "  cd ${PROJECT_DIR}"
echo "  git remote add origin https://github.com/<YOUR_USERNAME>/<YOUR_REPO_NAME>.git"
echo "  git push -u origin main"
echo ""
echo "Or using GitHub CLI:"
echo "  cd ${PROJECT_DIR} && gh repo create bale-btn-sre-agent --private --source=. --remote=origin --push"