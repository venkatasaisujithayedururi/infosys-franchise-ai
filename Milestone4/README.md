# FranchiseOps AI — Agentic Franchise Operations Intelligence Platform

**Infosys Springboard Internship 7.0 — Batch 4**  
> *"One platform. Every outlet. Smarter decisions."*

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Problem Statement](#2-problem-statement)
3. [Proposed Solution](#3-proposed-solution)
4. [Key Features](#4-key-features)
5. [AI Agents](#5-ai-agents)
6. [AI Copilot](#6-ai-copilot)
7. [Digital Twin and Operational Simulators](#7-digital-twin-and-operational-simulators)
8. [Roles, Permissions and Governance](#8-roles-permissions-and-governance)
9. [System Architecture](#9-system-architecture)
10. [Database Architecture](#10-database-architecture)
11. [Technology Stack](#11-technology-stack)
12. [Installation and Execution](#12-installation-and-execution)
13. [Complete Project Folder Structure](#13-complete-project-folder-structure)
14. [Screenshots and Demonstration](#14-screenshots-and-demonstration)
15. [Requirements and Dependencies](#15-requirements-and-dependencies)
16. [Verification and Testing](#16-verification-and-testing)
17. [What Was Built](#17-what-was-built)
18. [Problems Faced and Solutions](#18-problems-faced-and-solutions)
19. [Team Members and Contributions](#19-team-members-and-contributions)
20. [Project Deliverables](#20-project-deliverables)
21. [Security and Repository Hygiene](#21-security-and-repository-hygiene)
22. [Limitations and Future Work](#22-limitations-and-future-work)
23. [License](#23-license)

---

## 1. Project Overview

**FranchiseOps AI** is a full-stack, multi-agent franchise operations intelligence platform developed for the **Infosys Springboard Internship 7.0 (Batch 4)**. It unifies authentication, role-based access control (RBAC), real-time operational telemetry, 8 autonomous AI agents orchestrated with LangGraph, 6 Monte Carlo / what-if operational simulators, a Digital Twin, a hybrid BM25 + dense-vector RAG AI Copilot, 37-language NLLB-200 UI and Copilot translation, and CPU/GPU Docker deployment.

### Main Objectives
- Centralize multi-outlet monitoring across **120+ franchise outlets** (sales, inventory, workforce, marketing, audits, and customer sentiment).
- Automate anomaly detection, stock-reorder recommendations, attrition prediction, and compliance checks using ML + rule-based AI agents.
- Enforce **human-in-the-loop governance** through ordered multi-step approval chains, four-eyes rules, and immutable audit logging.
- Deliver deterministic SQL + grounded RAG + LLM advisory answers in **37 languages** via an interactive SSE-streaming Copilot.
- Package the complete platform for reproducible execution on **Google Colab** and **Docker** (`FULL`, `LITE`, and `OFF` AI modes).

### Project Highlights
- **8 Autonomous AI Agents** (`outlet`, `inventory`, `staff`, `marketing`, `audit`, `feedback`, `anomaly`, `digest`) orchestrated via LangGraph.
- **6 Operational Simulators & Digital Twin** (`inventory`, `workforce`, `pnl`, `marketing`, `sentiment`, `audit`) with P10/P50/P90 risk bands.
- **242-Question Structured Dataset** (`teach_copilot_questions.csv`: 142 SQL-type, 100 KB-type) + **60 Milestone 3 taught Q&As** (`taught_questions.csv`).
- **37-Language Runtime** powered by `facebook/nllb-200-distilled-600M` across Copilot prompts, document translation, and full DOM UI translation.
- **Hardware-Adaptive Execution (`AI_MODE`):** Runs cleanly in `full` (GPU NF4/FP16), `lite` (hybrid CPU LLM + CUDA NLLB/MiniLM), `off` (deterministic SQL + BM25 without ML downloads), and `auto` modes.
  
---

## 2. Problem Statement

Multi-outlet franchise networks face fragmented operational visibility and delayed decision-making:
- **Siloed Data:** POS sales, SKU inventory, staff attendance, marketing ROI, hygiene audits, and customer reviews live in disconnected spreadsheets or tools.
- **Reactive Operations:** Stockouts, staffing shortages, and outlet health drops are discovered only after revenue or CSAT declines.
- **Uncontrolled Automation Risk:** Fully automated actions without human oversight risk erroneous purchase orders or policy violations, whereas manual workflows scale poorly.
- **Language & Access Barriers:** Store managers and regional staff operate across diverse regional languages and require strict outlet-level data isolation (`OUT-xxx`), PII masking, and role-based permissions.

---

## 3. Proposed Solution

**FranchiseOps AI** solves these challenges with a single FastAPI + SQLite (WAL) platform combining:
1. **Continuous Agent Cycles (`live_engine.py` + `domain_franchise.py`):** Periodically scores every outlet's weighted health (`outlet 30%`, `inventory 20%`, `staff 20%`, `marketing 15%`, `audit 15%`), detects anomalies, and raises prioritized `Critical`, `Warning`, and `Info` action tickets.
2. **Human-in-the-Loop Approvals:** Configurable autonomy policies (`auto` vs `approval`) route high-impact or critical recommendations through multi-step role approval chains with full audit trails.
3. **What-If Simulators & Digital Twin:** Allows owners and managers to test demand spikes, overtime caps, price/cost inflation, or audit interventions before committing operational changes.
4. **Grounded AI Copilot:** Combines taught question-answer pairs, read-only SQLite query execution (`?mode=ro` and `PRAGMA query_only = ON`) for structured factual queries, hybrid BM25/MiniLM knowledge retrieval with citations, and Qwen2.5 language-model synthesis. It uses available structured data, taught answers, operational agent information, and knowledge-base content to generate grounded responses rather than inventing metrics when the required data is unavailable.
5. **Enterprise RBAC & Security:** Enforces PBKDF2 password hashing, JWT cookie/bearer sessions with UTC revocation, progressive lockout with IST display, outlet scoping, and CSV/PDF reporting.

---

## 4. Key Features

| Area | Implemented Capabilities |
| :--- | :--- |
| **Centralized Command Dashboard** | Real-time network health score, live SSE pulse stream (`/api/stream`), open/critical ticket counters, entity drawer (`OUT-xxx`, `STF-xxx`), and Command Center views. |
| **Outlet & Inventory Management** | 120-outlet directory, KMeans health clustering, SKU stock-cover calculation (`weekly_demand` & `lead_time_days`), reorder quantity proposals, and purchase order tracking. |
| **Staff & Workforce Management** | Employee directory, attendance tracking, `LogisticRegression` attrition risk scoring, top attrition-driver attribution, and salary/PII masking by role. |
| **Marketing Analysis** | Campaign ROI tracking (`(revenue - budget) / budget`), channel breakdown, and KMeans (`k=3`) customer segmentation (`High-Value`, `Frequent`, `Churned`). |
| **Audit & Feedback** | Latest outlet compliance audit scoring (`Pass >= 80`, `Warning >= 60`, `Fail < 60`), VADER/lexicon sentiment analysis, and issue categorization. |
| **Live Map** | Interactive Leaflet + bundled TopoJSON (`world.topo.json`) geospatial outlet view with health/risk overlays. |
| **Data Feeder** | Multi-channel ingestion: File Upload (`.csv`, `.xlsx`, `.json`), Live API Push (`POST /ingest/{table}` with `X-API-Key` & `Idempotency-Key`), REST/CSV URL Polling, Folder Inbox watcher, `REQUIRED_COLS` schema validation, and `feed_rejects` quarantine. |
| **AI Copilot** | SSE-streaming assistant (`/api/copilot`) with query suggestions, exact SQL preview, CSV export, multi-turn general follow-ups, voice input (browser Web Speech API), and Copilot Insights analytics. |
| **Knowledge Base & RAG** | Built-in SOP & compliance pack + private PDF/text uploads + Google Drive corpus import (`kb_export.json` / `all_chunks.jsonl`), BM25 + MiniLM dense retrieval, and optional cross-encoder reranking. |
| **Approvals & Audit Trail** | Tabbed Approvals workspace (`Awaiting approval`, `All open tickets`, `Request approval`, `Who approves what`, `Decisions & audit trail`, `Autonomy policy`) with comments and role-gated actions. |
| **Reports & Exports** | On-demand ReportLab PDF generation (`/api/report/{rid}`), scoped CSV table exports (`/api/export/{table}.csv`), and Gmail SMTP report delivery (`smtp.gmail.com:587` STARTTLS when configured). |
| **Multilingual Support** | 37-language UI and Copilot translation via NLLB-200, centralized DOM text/attribute translation with client/SQLite caching, structured ID preservation (`OUT-xxx`), and instant English restoration. |
| **Admin Monitoring & Profile** | Runtime performance scatter charts, GPU/VRAM & model-state monitor, System Check diagnostics, user/role/outlet-scope management, Teach Copilot backlog/CSV import, and My Profile preferences/security. |

---

## 5. AI Agents

All **8 Franchise agents** are implemented in `Milestone4/domain_franchise.py` (`AGENTS` registry) and orchestrated by `Milestone4/live_engine.py`:

| # | Agent Name (`AGENTS` key) | Responsibility | Input Data | Analysis / Algorithm | Output / Findings | Related Simulator (`sim_fr.py`) |
| :-: | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | **Outlet Agent** (`outlet`) | Benchmarks outlet performance and segments stores by operational health | 30-day `sales`, `outlets`, `customers_fr` | `StandardScaler` + `KMeans (k=4)` clustering ranked into `Excellent`, `Good`, `Needs Attention`, `Critical` | Per-outlet cluster scores, top/bottom performers, `health_alert` actions | `run_pnl` (Outlet P&L Simulator) |
| 2 | **Inventory Agent** (`inventory`) | Detects stockout risks and recommends replenishment orders | `inventory`, `purchase_orders`, `live_state` (`demand_mult`, `forecast_ratio`) | Daily demand cover (`current_stock / daily_demand`), weekday-seasonal trend (Prophet optional), reorder rule (`max(min*3, lead+7 need)`) | Flagged SKU count, per-outlet stock scores, `reorder` tickets (`Critical` / `Warning`) | `run_inventory` (Inventory Simulator) |
| 3 | **Staff Agent** (`staff`) | Predicts employee attrition risk and flags under-staffed outlets | `staff`, `attendance`, optional `hr_training` | `LogisticRegression` (`StandardScaler` over 7 features: salary, overtime, satisfaction, tenure, WLB, age, attendance) | `predicted_attrition_prob` updates, AUC/accuracy metrics in `ml_metrics`, `retention_plan` & `staffing_shortage` tickets | `run_workforce` (Workforce Simulator) |
| 4 | **Marketing Agent** (`marketing`) | Evaluates campaign ROI and identifies customer churn segments | `marketing`, `customers_fr` | ROI calculation `(revenue - budget) / budget`; `KMeans (k=3)` customer segmentation (`High-Value`, `Frequent`, `Churned`) | Segment counts, campaign performance, `win_back_campaign` & `pause_promo` cross-agent actions | `run_marketing` (Marketing Simulator) |
| 5 | **Audit Agent** (`audit`) | Tracks outlet compliance scores and links SOP remediation hints | `audits`, `kb_chunks` (RAG) | Threshold scoring (`Pass >= 80`, `Warning >= 60`, `Fail < 60`) + RAG SOP lookup for failed/warning outlets | Compliance risk score, audit summary, compliance action tickets | `run_audit` (Audit Simulator) |
| 6 | **Feedback Agent** (`feedback`) | Analyzes customer reviews and categorizes recurring service complaints | `feedback` | `vaderSentiment` (`SentimentIntensityAnalyzer`) when installed, with lexicon + star-rating blend & keyword issue categorization | Sentiment distribution, top complaint themes, `service_recovery` tickets | `run_sentiment` (Sentiment Simulator) |
| 7 | **Anomaly Agent** (`anomaly`) | Flags unusual outlet revenue or sentiment deviations | Recent `sales` vs baseline, `feedback` sentiment | `IsolationForest` outlier detection over sales-vs-baseline ratio, volatility, and sentiment | Anomaly scores and `anomaly_review` tickets | — *(Cross-domain live monitor)* |
| 8 | **Digest Agent** (`digest`) | Compiles scheduled executive summaries and critical alert digests | Latest agent findings & `agent_actions` | Daily/weekly trigger schedule + `mailer.send()` SMTP dispatch when configured | Stored digest event (`digest_sent`) and optional email alerts | — *(Notification & digest)* |

### Agent Orchestration, Planning & Human Approval
- **LangGraph Cycle (`live_engine.py`):** Compiles a stateful workflow (`planner` → `agent` loop → `engine` → `act_node`) with a pure-Python fallback if `langgraph` is unavailable.
- **Planner & Re-Planning (`domain_franchise.plan()`):** Routes targeted manual requests via keyword matching (`KW`) or runs all 7 operational agents (`base`), while cross-agent rules in `engine()` synthesize compound alerts (e.g., `pause_promo` when an outlet has both low stock and an active marketing campaign; `staffing_shortage` `Critical` when short-staffed during low stock).
- **Decision Generation & Human Approval:** Actions governed by `approval` in the autonomy policy enter `agent_actions` with `status='proposed'` and an ordered `approval_steps` chain until signed off by authorized human roles.

---

## 6. AI Copilot

The AI Copilot (`Milestone4/copilot_pro.py`, `Milestone4/qa.py`, `Milestone4/analyst.py`, `Milestone4/rag.py`, `Milestone4/server.py`) uses a multi-layer deterministic-first pipeline streamed over Server-Sent Events (`POST /api/copilot`):

1. **Small-Talk, Help & Show-SQL Resolution:** Handles conversational greetings and `"show SQL"` requests for the previous query.
2. **Taught Q&A Lookup (`copilot_taught`):** In-memory `_TAUGHT_CACHE` + normalized fuzzy matching against admin-taught and pre-loaded KB answers.
3. **242-Question Dataset SQL Router (`copilot_dataset_242` + `APPROVED_SQL_MAP`):** Matches against 142 SQL-mapped questions (`_DS242_CACHE`), enforces strict read-only SQLite execution (`?mode=ro` + `PRAGMA query_only = ON`), applies outlet scoping (`WHERE outlet_id = ?`) for scoped roles, and issues honest `dataset_unavailable` disclosures for schema tables/columns not present in SQLite (e.g., `orders`, `menu_items`, `suppliers`).
4. **PII & RBAC Guards:** Blocks or redacts salary/payroll queries (`Q120`) and staff PII for unauthorized roles and enforces outlet isolation.
5. **Analytical SQL & Live Agent Evidence (`analyst.py`, `qa.py`, `live_engine.py`):** Answers aggregate, ranking, bottom-N, and two-outlet comparison queries directly from SQLite and attaches live agent findings.
6. **Hybrid RAG Retrieval (`rag.py`):** Combines BM25 lexical scoring with `sentence-transformers/paraphrase-multilingual-MiniLM-L12-v2` dense embeddings (and `cross-encoder/ms-marco-MiniLM-L-6-v2` reranking in `FULL` mode), emitting numbered `[1] [2] [3]` source citations and excluding off-topic academic/OSHA noise.
7. **LLM Advisory Synthesis (`gpu.py`):** In `LITE` (`Qwen/Qwen2.5-0.5B-Instruct` CPU) and `FULL` (`Qwen/Qwen2.5-3B-Instruct` GPU) modes, synthesizes grounded operational advice; in `OFF` mode, returns an explicit deterministic-mode notice without hallucinating.
8. **Multilingual Translation (`gpu.py`):** Supports **37 languages** via `facebook/nllb-200-distilled-600M` with protected-token regexes (`OUT-001`, numbers, currency, URLs), script validation gates, and SQLite `tr_cache` persistence.
9. **Copilot Insights & Unknown-Answer Handling:** Logs unanswered/weak queries and 👍/👎 feedback to `copilot_log` and `copilot_feedback`, surfacing gaps in **Admin → Copilot insights** and **Admin → Teach Copilot**.

### Verified Question Datasets
| File | Verified Total | Breakdown | Storage & Role |
| :--- | :---: | :--- | :--- |
| `Milestone4/teach_copilot_questions.csv` | **242** unique questions | **142** `SQL` + **100** `KB` across 13 categories (`Sales` 26, `Inventory & Supply` 26, `Platform & Copilot` 30, `Royalty & Finance` 25, `Outlets` 20, `Audits & Compliance` 20, `Leads & Onboarding` 20, `Orders` 15, `Staff & HR` 15, `Policies & KB` 15, `Training` 10, `Marketing` 10, `Support Tickets` 10) | Synced idempotently into `copilot_dataset_242`; the `100` `KB` rows also seed `copilot_taught` & RAG (`dataset_242`). |
| `Milestone4/taught_questions.csv` | **60** questions | 60 Milestone 3 domain Q&A pairs (`question`, `answer`, `keywords`) | Seeded into `copilot_taught` (`60 + 100 = 160` rows in `copilot_taught`; overlap/duplicates across files are skipped by `teach_non_overwrite`). |

---

## 7. Digital Twin and Operational Simulators

Implemented in `Milestone4/sim_fr.py` (`run_inventory`, `run_workforce`, `run_pnl`, `run_marketing`, `run_sentiment`, `run_audit`) and `Milestone4/twin.py` / `Milestone4/twin2.py`:

- **6 Interactive Simulators (accessible from each agent page's `Simulator` tab):**
  - **Inventory Simulator (`run_inventory`):** Simulates demand surge `%`, lead-time buffer, CV%, and reorder policies, producing volume fill `%` and estimated loss.
  - **Workforce Simulator (`run_workforce`):** Models attrition/overtime cap `%` and temporary staffing, calculating total cost and `leavers_by_tenure`.
  - **Outlet P&L Simulator (`run_pnl`):** Performs Monte Carlo P&L simulation, calculating expected profit and `P10`–`P90` bands across price, COGS, wage, and rent inflation.
  - **Marketing Simulator (`run_marketing`):** Simulates budget shift `%`, channel attribution `alpha`, and ad fatigue, producing conversions and ROI `P10`–`P90` results.
  - **Sentiment Simulator (`run_sentiment`):** Simulates service recovery interventions and review volume, reporting `top_complaint` and `CSAT lift`.
  - **Audit Simulator (`run_audit`):** Models audit strictness, pass-threshold increases, and fines, estimating expected failures and remediation days `P10`–`P90`.

- **Digital Twin & Approval Integration:** What-if runs and Digital Twin proposals calculate simulated outcomes without mutating live operational tables (`sales`, `inventory`, `staff`, `outlets`). Actionable recommendations can be submitted as `proposed` tickets in `agent_actions` for human approval before execution.

---

## 8. Roles, Permissions and Governance

FranchiseOps AI implements dual-layer Role-Based Access Control (RBAC): `Milestone4/rbac.py` manages menu and route capabilities, while `Milestone4/live_rbac.py` manages Command Center and operational capabilities.

| Role | Scope | Menu Access (`views_core` / `rbac`) | Operational Capabilities (`live_rbac.CAPS` + `rbac.ROLE_CAPS`) |
| :--- | :--- | :--- | :--- |
| **Admin** | System-wide (all 120 outlets) | Copilot, Approvals, All Agents, Twin, Reports, Notifications, Data Feeds, Admin, Profile, Command | `view`, `resolve`, `approve`, `run` (`run_agents`), `feeder`, `admin`, `quote`, `users`, `activity_log`, `submit_review` |
| **Franchise Owner** | All outlets (network-wide) | Copilot, Approvals, Agents, Twin, Reports, Notifications, Data Feeds, Profile | `view`, `resolve`, `approve`, `run` (`run_agents`), `feeder`, `quote`, `submit_review` |
| **Store Manager** | **Strictly scoped** to assigned outlet (e.g. `OUT-003`) | Copilot, Approvals, Workforce, Outlets, Inventory, Sentiment, Audit, Reports (scoped), Profile | `view`, `resolve`, `submit_review` (cannot approve, run global admin/feeds, or access other outlets; cross-outlet requests return `403`) |
| **Staff** | **Strictly scoped** (fail-closed if unassigned) | Copilot, Profile | `view` (scoped only; unassigned Staff receives empty outlet data and `403` on detail/reports/exports/inventory/admin routes) |
| **Auditor** | Read/audit access across all outlets | Copilot, Workforce, Outlets, Inventory, Marketing, Sentiment, Audit, Reports, Profile | `view` (read-only compliance and report access; cannot approve, run agents, feed data, or access Admin mutation endpoints) |

### Governance Controls

- **Ordered Approval Chains (`approval_steps`):** Proposed tickets follow sequential role-based approval steps (`L1` → `L2`). The next step unlocks only after the preceding step is approved, and `Critical` items escalate to include Admin sign-off.
- **Four-Eyes Rule:** Users cannot approve their own requests or approve two consecutive steps on the same ticket (`by != actor` enforced in `live_engine.decide()`).
- **Autonomy Policy:** Admins configure execution modes (`auto` vs `approval`) for each action type under **Approvals → Autonomy policy**.
- **Audit Trail (`audit_log`):** Records login and logout events, role and scope changes, account locks, approvals and rejections, report exports, Copilot teaching imports, and data feed events, with IST timestamps.

  ---

## 9. System Architecture

```mermaid
flowchart LR
    UI["Browser UI (static/index.html, app.js, ECharts, Leaflet)"]
    API["FastAPI Backend (server.py, auth.py, authx.py, rbac.py)"]
    DB[("SQLite WAL Database<br/>/data/franchise_database.db")]
    LE["LangGraph Runtime & Orchestrator<br/>(live_engine.py, domain_franchise.py)"]
    SIM["6 Simulators & Digital Twin<br/>(sim_fr.py, twin.py, twin2.py)"]
    COP["AI Copilot & Hybrid RAG<br/>(copilot_pro.py, qa.py, analyst.py, rag.py)"]
    GPU["Model Runtime (gpu.py)<br/>Qwen2.5 · NLLB-200 · MiniLM · CrossEncoder"]
    FEED["Data Feeder & Validator<br/>(data_feeder.py, validate.py)"]

    UI <-->|"HTTP/JSON + SSE (/api/copilot, /api/stream)"| API
    API -->|"auth / RBAC / scoped queries"| DB
    API --> LE
    API --> SIM
    API --> COP
    API --> FEED
    FEED -->|"validate & upsert"| DB
    LE -->|"8 agents + approval_steps"| DB
    COP -->|"read-only SQL (?mode=ro)"| DB
    COP --> GPU
    API -->|"/api/translate_batch"| GPU
```

- **Frontend:** Vanilla JS SPA (`static/app.js`) with bundled ECharts, Leaflet, and TopoJSON (`static/vendor/` — zero external CDN dependencies), light/dark themes, and centralized NLLB DOM translation.
- **Backend API:** FastAPI + Uvicorn (`server.py`) serving REST endpoints, SSE streams, PDF/CSV downloads, and static assets.
- **Database:** SQLite in `WAL` mode persisted to `/data/franchise_database.db` (Docker named volume `app_data` or Google Drive backup via `persist.py`).
- **AI Processing & Translation:** Non-blocking background initialization (`gpu.start()`) with offline cached-snapshot fallback (`_valid_hf_snapshot`), adapting automatically to `AI_MODE` (`full`, `lite`, `off`, `auto`).

---

## 10. Database Architecture

- **Engine:** SQLite 3 (`WAL` journal mode, `APP_DATA_DIR/franchise_database.db`).
- **Total Verified Tables:** **54** tables observed in `/data/franchise_database.db`:

| Table Group | Actual Tables | Purpose & Key Relationships |
| :--- | :--- | :--- |
| **Authentication, Sessions & RBAC** | `users`, `app_users`, `user_scope`, `user_prefs`, `revoked_before`, `otp`, `auth_otp_records`, `auth_recovery_attempts`, `auth_reset_tokens` | Dual-compatible user auth (`app_users` + `users`), PBKDF2 hashes, progressive lockouts, OTP resets, token revocation timestamps (`revoked_before`), and `user_scope` (`email → OUT-xxx`). |
| **Core Franchise Operations** | `outlets`, `outlet_geo`, `staff`, `attendance`, `inventory`, `purchase_orders`, `sales`, `marketing`, `audits`, `feedback`, `customers_fr`, `hr_training` | Core operational tables linked by `outlet_id` (`OUT-001`–`OUT-120`) and `staff_id`, feeding agents, simulators, reports, and Copilot SQL. |
| **Multi-Agent & Governance** | `agent_runs`, `agent_actions`, `approval_steps`, `decisions`, `ticket_comments`, `alerts`, `live_events`, `live_state`, `audit_log`, `ml_models`, `ml_metrics` | Stores agent execution telemetry, proposed/open tickets, ordered approval chains (`approval_steps.action_id → agent_actions.action_id`), weighted decisions, ML metrics, and audit trail. |
| **AI Copilot, RAG & Translation** | `copilot_dataset_242`, `copilot_taught`, `copilot_log`, `copilot_feedback`, `copilot_unanswered`, `copilot_chats`, `chat_history`, `kb_chunks`, `kb_import_meta`, `tr_cache` | Stores the 242-question dataset, 160 taught Q&As, conversation history, BM25/dense RAG passages, retrieval import state, and persistent NLLB translation cache (`tr_cache`). |
| **Data Ingestion & Feed Tracking** | `feed_log`, `feed_urls`, `feed_rejects`, `feed_idem`, `ais_map` | Tracks uploaded/pushed/polled feeds, quarantined invalid rows (`feed_rejects`), and webhook idempotency keys (`feed_idem`). |
| **Shared Multi-Domain Tables** | `ports`, `carriers`, `shipments`, `customers`, `freight_quotes`, `freight_rates`, `weather_risks` | Shared freight-domain tables initialized by the multi-domain schema when `APP_KIND=Freight` is selected (unused when `APP_KIND=Franchise`). |

---

## 11. Technology Stack

| Layer | Technologies Verified in Codebase & Docker |
| :--- | :--- |
| **Backend** | Python 3.10+, FastAPI (`0.115.6`), Uvicorn (`0.32.1`), Starlette, `python-multipart` (`0.0.19`), `PyJWT` (`2.10.1`) |
| **Frontend** | HTML5, CSS3, Vanilla JavaScript (`static/app.js`), Server-Sent Events (`EventSource`) |
| **Database** | SQLite 3 (WAL mode, read-only URI `?mode=ro` + `PRAGMA query_only = ON` for Copilot SQL) |
| **AI Agents** | LangGraph (`0.2.59`), custom `live_engine.py` stateful planner/orchestrator |
| **Machine Learning** | `scikit-learn` (`1.5.2`: `KMeans`, `LogisticRegression`, `IsolationForest`, `StandardScaler`), `pandas` (`2.2.3`), `numpy` (`2.1.3`), `scipy` (`1.14.1`), `vaderSentiment` (`3.3.2`), optional `prophet` |
| **Language Models** | `transformers` (`>=4.46.0,<4.51.0`), `accelerate` (`>=1.0.0,<1.5.0`), `Qwen/Qwen2.5-3B-Instruct` (`FULL`), `Qwen/Qwen2.5-0.5B-Instruct` (`LITE`) |
| **Embeddings & Retrieval** | `sentence-transformers` (`>=3.2.0,<4.0.0`), `paraphrase-multilingual-MiniLM-L12-v2`, `cross-encoder/ms-marco-MiniLM-L-6-v2`, custom BM25 (`rag.py`) |
| **Translation** | `facebook/nllb-200-distilled-600M` (37 languages), `sentencepiece` (`>=0.2.0`), `langdetect` (`1.0.9`) |
| **Visualization & Docs** | ECharts (bundled), Leaflet + TopoJSON (bundled), `matplotlib` (`3.9.3`), `reportlab` (`4.2.5`), `pdfplumber` (`0.11.4`) |
| **Containerization & GPU** | Docker, Docker Compose v2 (`docker-compose.yml` + `docker-compose.gpu.yml`), `torch` (`>=2.4.0,<2.7.0`), `bitsandbytes` (`>=0.44.0`, NF4 4-bit), `hf_transfer` (`>=0.1.8`), NVIDIA Container Toolkit |
| **Development Environment** | Google Colab (T4 GPU / CPU), Windows 11 + Docker Desktop (RTX 2050 4 GB VRAM local validation) |

---

## 12. Installation and Execution

### Prerequisites
- **Python 3.10+** & **Git**
- **Docker Desktop** & **Docker Compose** (for containerized execution)
- **NVIDIA Drivers + NVIDIA Container Toolkit** (required for `LITE` CUDA acceleration and `FULL` GPU mode)

### Option A: Google Colab Execution
1. Open [`Milestone4/FranchiseOps_Milestone4.ipynb`](./Milestone4/FranchiseOps_Milestone4.ipynb) in Google Colab.
2. Select **Runtime → Change runtime type → T4 GPU** (or CPU for `lite`/`off`).
3. Optional: add secrets (`HF_TOKEN`, `JWT_SECRET_KEY`, `EMAIL_ID`, `EMAIL_PASSWORD`, `NGROK_AUTHTOKEN`) in Colab Secrets.
4. Click **Runtime → Run all** (or run Sections 1–7 sequentially):
   - **Cell 4** installs dependencies and creates `/content/app/static/vendor`.
   - **Cells 6–64** extract all `57` application modules, static assets, and `teach_copilot_questions.csv`.
   - **Cell 68** mounts Google Drive (optional persistence/RAG corpus) and starts Uvicorn on port `8000`.
   - **Cell 70** verifies `/api/health` and opens a **Cloudflare Quick Tunnel** (`https://*.trycloudflare.com`) + Colab Proxy link.

### Option B: Docker Modes (`Milestone4/`)

Navigate to the `Milestone4` directory before running any Compose command:

#### 1. Docker `OFF` Mode (CPU-Only, No ML Downloads)
- **Files:** [`Milestone4/docker-compose.yml`](./Milestone4/docker-compose.yml), [`Milestone4/.env.example`](./Milestone4/.env.example)
- **Setup:** Copy `.env.example` to `.env` and populate `JWT_SECRET_KEY` and `ADMIN_PASSWORD`.
- **Command:**
  ```bash
  docker compose --env-file .env -f docker-compose.yml up -d --build
  ```
- **Available Functionality:** Full Web UI, JWT/RBAC, 8 agents, 6 simulators, deterministic SQL Copilot (142 dataset queries + analytical QA), 160+ taught Q&As, BM25 RAG search, Data Feeder, CSV/PDF reports, and `/api/health` — with zero ML model downloads (`models_ready: true`).

#### 2. Docker `LITE` Mode (4 GB VRAM / Hybrid CPU+GPU Profile)
- **Files:** [`Milestone4/docker-compose.yml`](./Milestone4/docker-compose.yml), [`Milestone4/docker-compose.gpu.yml`](./Milestone4/docker-compose.gpu.yml), [`Milestone4/.env.victus.example`](./Milestone4/.env.victus.example)
- **Setup:** Copy `.env.victus.example` to `.env.victus` and set `JWT_SECRET_KEY` and `ADMIN_PASSWORD`.
- **Command:**
  ```bash
  docker compose --env-file .env.victus -f docker-compose.yml -f docker-compose.gpu.yml up -d --build
  ```
- **Model Configuration:** `Qwen/Qwen2.5-0.5B-Instruct` on CPU (`cpu-fp32`), `facebook/nllb-200-distilled-600M` on CUDA, `paraphrase-multilingual-MiniLM-L12-v2` on CUDA, and cross-encoder reranker intentionally disabled (`off`).
  
#### 3. Docker `FULL` Mode (NVIDIA Tesla T4 Profile)
  - **Files:** [`Milestone4/docker-compose.yml`](./Milestone4/docker-compose.yml), [`Milestone4/docker-compose.gpu.yml`](./Milestone4/docker-compose.gpu.yml), [`Milestone4/.env.t4.example`](./Milestone4/.env.t4.example)
  - **Setup:** Copy `.env.t4.example` to `.env.t4` and set `JWT_SECRET_KEY` and `ADMIN_PASSWORD`.
  - **Command:**
    ```bash
    docker compose --env-file .env.t4 -f docker-compose.yml -f docker-compose.gpu.yml up -d --build
    ```
  - **Model Configuration:** `AI_MODE=full`, `GPU_QUANT=nf4`, `Qwen/Qwen2.5-3B-Instruct` (NF4 4-bit with FP16 fallback), `facebook/nllb-200-distilled-600M`, `paraphrase-multilingual-MiniLM-L12-v2`, and `cross-encoder/ms-marco-MiniLM-L-6-v2` reranker.
  
  ### Hardware & Verification Matrix
  
  | Mode | Target Hardware | Model Configuration | Verification Status |
  | :--- | :--- | :--- | :--- |
  | **FULL** | NVIDIA Tesla T4 (Google Colab; 14.6 GB reported GPU memory) | `Qwen2.5-3B-Instruct` (NF4 with FP16 fallback), NLLB-200, MiniLM embeddings, Cross-Encoder reranker | **LIVE VERIFIED — PASS** (HTTP Health Check: `200 OK`; `ai_mode=full`; `backend=cuda-auto`; Tesla T4 detected; GPU memory: 3.61/14.6 GB; LLM Ready; NLLB Ready; throughput: 6.8 tok/s) |
  | **LITE** | NVIDIA RTX 2050 (`4 GB` VRAM) | `Qwen2.5-0.5B-Instruct` (CPU `fp32`), NLLB-200 (CUDA), MiniLM embeddings (CUDA), reranker `off` | **LIVE VERIFIED & PASS** (`http://127.0.0.1:18000`, `models_ready=true`, `1.60 GB` VRAM allocated) |
  | **OFF** | CPU-only | All 4 ML models `off`; SQL, taught Q&A, BM25 RAG, agents, simulators, RBAC active | **LIVE VERIFIED & PASS** (`p8_off_test`, zero HF downloads, `models_ready=true`) |

---
## 13. Complete Project Folder Structure

The repository is organised into four milestones, with separate notebooks, documentation, datasets, Docker configuration, and evidence screenshots.

```text
infosys-franchise-ai/
├── LICENSE                                         # Repository license file
├── README.md                                       # Overall repository README
│
├── Milestone1/                                     # Milestone 1: Auth & notebook foundation
│   ├── Milestone1.ipynb                            # Milestone 1 Colab notebook
│   ├── README.md                                   # Milestone 1 documentation
│   ├── Creation.png                                # Account creation screenshot
│   └── Login.png                                   # Login screen screenshot
│
├── Milestone2/                                     # Milestone 2: Core platform & UI screenshots
│   ├── FranchiseOps_Milestone2.ipynb               # Milestone 2 Colab notebook
│   ├── README.md                                   # Milestone 2 documentation
│   ├── Screenshot 2026-11-03 182636.png            # Milestone 2 UI screenshot
│   ├── Screenshot 2026-11-03 182646.png            # Milestone 2 UI screenshot
│   ├── Screenshot 2026-11-03 182655.png            # Milestone 2 UI screenshot
│   ├── Screenshot 2026-11-03 182707.png            # Milestone 2 UI screenshot
│   ├── Screenshot 2026-11-03 182719.png            # Milestone 2 UI screenshot
│   ├── Screenshot 2026-11-03 182729.png            # Milestone 2 UI screenshot
│   ├── image.png                                   # Milestone 2 diagram/UI image
│   ├── image-1.png                                 # Milestone 2 diagram/UI image
│   ├── image-2.png                                 # Milestone 2 diagram/UI image
│   ├── image-3.png                                 # Milestone 2 diagram/UI image
│   ├── image-4.png                                 # Milestone 2 diagram/UI image
│   └── image-5.png                                 # Milestone 2 diagram/UI image
│
├── Milestone3/                                     # Milestone 3: RAG builder, agents & taught Q&As
│   ├── FranchiseOpsAI_RAG_Builder_Milestone3_Task1.ipynb # RAG builder notebook
│   ├── FranchiseOps_Milestone3.ipynb               # Milestone 3 Colab notebook
│   ├── README.md                                   # Milestone 3 documentation
│   ├── taught_questions.csv                        # Milestone 3 taught Q&A dataset
│   ├── Screenshot 2026-11-15 143330.png            # Milestone 3 UI screenshot
│   ├── Screenshot 2026-11-15 203328.png            # Milestone 3 UI screenshot
│   ├── Screenshot 2026-11-15 204122.png            # Milestone 3 UI screenshot
│   ├── Screenshot 2026-11-15 204240.png            # Milestone 3 UI screenshot
│   └── Screenshot 2026-11-15 205014.png            # Milestone 3 UI screenshot
│
└── Milestone4/                                     # Milestone 4: Integrated platform, Docker & evidence
    ├── FranchiseOps_Milestone4.ipynb               # Milestone 4 Colab notebook
    ├── README.md                                   # Milestone 4 documentation
    ├── Dockerfile                                  # Container build definition
    ├── docker-compose.yml                          # Base Compose service & volumes
    ├── docker-compose.gpu.yml                      # GPU Compose override
    ├── entrypoint.sh                               # Container startup script
    ├── requirements.txt                            # Python dependencies
    ├── .dockerignore                               # Docker build exclusions
    ├── .env.example                                # Base environment template
    ├── .env.victus.example                         # LITE GPU environment template
    ├── .gitignore                                  # Git ignore rules
    ├── teach_copilot_questions.csv                 # Milestone 4 Copilot dataset
    ├── taught_questions.csv                        # Taught Q&A dataset
    │
    └── evidence/                                   # Milestone 4 verification screenshots
        ├── authentication/                         # Authentication & access control captures
        │   ├── login.png
        │   ├── registration.png
        │   ├── profile.png
        │   └── access_denied_403.png
        │
        ├── dashboard/                              # Home dashboard & application module captures
        │   ├── home.png
        │   ├── copilot.png
        │   ├── approvals.png
        │   ├── workforce.png
        │   ├── outlets.png
        │   ├── inventory.png
        │   ├── marketing.png
        │   ├── sentiment.png
        │   ├── audit.png
        │   ├── digital_twin.png
        │   ├── reports.png
        │   ├── notifications.png
        │   ├── live_map.png
        │   ├── data_feed.png
        │   └── admin.png
        │
        ├── agents/                                 # AI domain agent execution captures
        │   ├── outlet_agent.png
        │   ├── inventory_agent.png
        │   ├── staff_agent.png
        │   ├── marketing_agent.png
        │   ├── audit_agent.png
        │   ├── feedback_agent.png
        │   ├── anomaly_agent_dashboard.png
        │   └── digest_agent_weekly_summary.png
        │
        ├── simulators/                             # Operational what-if simulator captures
        │   ├── inventory_simulator.png
        │   ├── workforce_simulator.png
        │   ├── outlet_pnl_simulator.png
        │   ├── marketing_simulator.png
        │   ├── sentiment_simulator.png
        │   └── audit_simulator.png
        │
        ├── copilot/                                # Copilot chart & analysis captures
        │   ├── open_tickets_by_outlet.png
        │   └── outlet_operational_risk_analysis.png
        │
        ├── docker/                                 # Docker GPU/model verification captures
        │   └── lite_gpu_models.png
        │
        └── multilingual/                           # Multilingual UI translation captures
            ├── English.png
            ├── French.png
            ├── Hindi.png
            ├── Marathi.png
            ├── Tamil.png
            └── Telugu.png
```

---

## 14. Screenshots and Demonstration

All project screenshots are organised under the `Milestone4/evidence/` directory. The following sections demonstrate the application's main interfaces, AI agents, operational simulators, AI Copilot, Docker deployment, and multilingual functionality.

### 14.1 Authentication and Access Control

| Screenshot | Description |
|---|---|
| **01 — Login**<br>![Login](./Milestone4/evidence/authentication/login.png) | Shows the application sign-in page and authenticated access. |
| **02 — Registration**<br>![Registration](./Milestone4/evidence/authentication/registration.png) | Shows the user registration interface. |
| **03 — User Profile**<br>![User Profile](./Milestone4/evidence/authentication/profile.png) | Shows the signed-in user's profile and account information. |
| **04 — Access Denied (HTTP 403)**<br>![Access Denied](./Milestone4/evidence/authentication/access_denied_403.png) | Demonstrates role-based access restrictions. |

### 14.2 Home Dashboard and Main Application Modules

| Screenshot | Description |
|---|---|
| **05 — Home / Command Center**<br>![Home Dashboard](./Milestone4/evidence/dashboard/home.png) | Shows network-level KPIs, outlet health, alerts, and operational summaries. |
| **06 — AI Copilot**<br>![AI Copilot](./Milestone4/evidence/dashboard/copilot.png) | Shows the AI-powered question-and-answer interface. |
| **07 — Approvals**<br>![Approvals](./Milestone4/evidence/dashboard/approvals.png) | Shows pending proposals and approval workflows. |
| **08 — Workforce**<br>![Workforce](./Milestone4/evidence/dashboard/workforce.png) | Shows employee, attendance, and workforce information. |
| **09 — Outlets**<br>![Outlets](./Milestone4/evidence/dashboard/outlets.png) | Shows outlet performance and operational health. |
| **10 — Inventory**<br>![Inventory](./Milestone4/evidence/dashboard/inventory.png) | Shows inventory levels and replenishment information. |
| **11 — Marketing**<br>![Marketing](./Milestone4/evidence/dashboard/marketing.png) | Shows marketing performance and campaign analysis. |
| **12 — Customer Sentiment**<br>![Customer Sentiment](./Milestone4/evidence/dashboard/sentiment.png) | Shows customer feedback and sentiment analysis. |
| **13 — Audit**<br>![Audit](./Milestone4/evidence/dashboard/audit.png) | Shows compliance findings and audit information. |
| **14 — Digital Twin**<br>![Digital Twin](./Milestone4/evidence/dashboard/digital_twin.png) | Shows the operational scenario and simulation interface. |
| **15 — Reports**<br>![Reports](./Milestone4/evidence/dashboard/reports.png) | Shows available operational reports. |
| **16 — Notifications**<br>![Notifications](./Milestone4/evidence/dashboard/notifications.png) | Shows application notifications and alerts. |
| **17 — Live Map**<br>![Live Map](./Milestone4/evidence/dashboard/live_map.png) | Shows outlet locations and geographical operational information. |
| **18 — Data Feed Center**<br>![Data Feed Center](./Milestone4/evidence/dashboard/data_feed.png) | Shows data ingestion options and feed information. |
| **19 — Admin Panel**<br>![Admin Panel](./Milestone4/evidence/dashboard/admin.png) | Shows administrative and system management options. |

### 14.3 AI Agent Execution Screenshots

| Screenshot | Description |
|---|---|
| **20 — Outlet Agent**<br>![Outlet Agent](./Milestone4/evidence/agents/outlet_agent.png) | Shows outlet performance analysis and operational health. |
| **21 — Inventory Agent**<br>![Inventory Agent](./Milestone4/evidence/agents/inventory_agent.png) | Shows stock monitoring and inventory risk analysis. |
| **22 — Staff Agent**<br>![Staff Agent](./Milestone4/evidence/agents/staff_agent.png) | Shows workforce and staffing analysis. |
| **23 — Marketing Agent**<br>![Marketing Agent](./Milestone4/evidence/agents/marketing_agent.png) | Shows campaign and marketing performance analysis. |
| **24 — Audit Agent**<br>![Audit Agent](./Milestone4/evidence/agents/audit_agent.png) | Shows compliance and inspection analysis. |
| **25 — Feedback Agent**<br>![Feedback Agent](./Milestone4/evidence/agents/feedback_agent.png) | Shows customer feedback and sentiment analysis. |
| **26 — Anomaly Agent**<br>![Anomaly Agent](./Milestone4/evidence/agents/anomaly_agent_dashboard.png) | Shows operational anomaly detection results. |
| **27 — Digest Agent**<br>![Digest Agent](./Milestone4/evidence/agents/digest_agent_weekly_summary.png) | Shows consolidated operational summaries. |

### 14.4 Operational Simulator Screenshots

| Screenshot | Description |
|---|---|
| **28 — Inventory Simulator**<br>![Inventory Simulator](./Milestone4/evidence/simulators/inventory_simulator.png) | Shows inventory scenario inputs and simulation results. |
| **29 — Workforce Simulator**<br>![Workforce Simulator](./Milestone4/evidence/simulators/workforce_simulator.png) | Shows staffing scenarios and workforce impact. |
| **30 — Outlet P&L Simulator**<br>![P&L Simulator](./Milestone4/evidence/simulators/outlet_pnl_simulator.png) | Shows financial scenario inputs and projected outcomes. |
| **31 — Marketing Simulator**<br>![Marketing Simulator](./Milestone4/evidence/simulators/marketing_simulator.png) | Shows marketing budget scenarios and projected results. |
| **32 — Sentiment Simulator**<br>![Sentiment Simulator](./Milestone4/evidence/simulators/sentiment_simulator.png) | Shows customer sentiment scenarios and projected effects. |
| **33 — Audit Simulator**<br>![Audit Simulator](./Milestone4/evidence/simulators/audit_simulator.png) | Shows audit scenarios and compliance projections. |

### 14.5 AI Copilot and Operational Analysis

| Screenshot | Description |
|---|---|
| **34 — Outlet Operational Risk Analysis**<br>![Outlet Operational Risk Analysis](./Milestone4/evidence/copilot/outlet_operational_risk_analysis.png) | Demonstrates outlet-level operational risk analysis. |
| **35 — Open Tickets by Outlet**<br>![Open Tickets by Outlet](./Milestone4/evidence/copilot/open_tickets_by_outlet.png) | Demonstrates a Copilot-generated operational chart. |

### 14.6 Docker and GPU Verification

| Screenshot | Description |
|---|---|
| **36 — LITE GPU Models**<br>![LITE GPU Models](./Milestone4/evidence/docker/lite_gpu_models.png) | Shows model and GPU information for the LITE deployment. |

### 14.7 Multilingual Application Interface

| Screenshot | Description |
|---|---|
| **37 — English**<br>![English Interface](./Milestone4/evidence/multilingual/English.png) | Shows the application interface in English. |
| **38 — French**<br>![French Interface](./Milestone4/evidence/multilingual/French.png) | Shows the application interface in French. |
| **39 — Hindi**<br>![Hindi Interface](./Milestone4/evidence/multilingual/Hindi.png) | Shows the application interface in Hindi. |
| **40 — Marathi**<br>![Marathi Interface](./Milestone4/evidence/multilingual/Marathi.png) | Shows the application interface in Marathi. |
| **41 — Tamil**<br>![Tamil Interface](./Milestone4/evidence/multilingual/Tamil.png) | Shows the application interface in Tamil. |
| **42 — Telugu**<br>![Telugu Interface](./Milestone4/evidence/multilingual/Telugu.png) | Shows the application interface in Telugu. |


---

## 15. Requirements and Dependencies

Verified from [`Milestone4/requirements.txt`](./Milestone4/requirements.txt) and [`Milestone4/Dockerfile`](./Milestone4/Dockerfile):

| Group | Verified Packages & Versions | Purpose |
| :--- | :--- | :--- |
| **Web & Security** | `fastapi==0.115.6`, `uvicorn[standard]==0.32.1`, `python-multipart==0.0.19`, `pyjwt==2.10.1`, `requests==2.32.3`, `httpx==0.27.2` | Async REST/SSE API server, file uploads, HS256 JWT tokens, and URL feed/HTTP requests. |
| **Data & ML** | `pandas==2.2.3`, `numpy==2.1.3`, `scipy==1.14.1`, `scikit-learn==1.5.2`, `vaderSentiment==3.3.2` *(optional `prophet` in Colab)* | DataFrames, KMeans clustering, LogisticRegression attrition, IsolationForest anomalies, and sentiment scoring. |
| **Agents** | `langgraph==0.2.59` | Stateful multi-agent planner → agent → decision graph orchestration. |
| **AI Models & RAG** *(installed when `INSTALL_ML=1`)* | `torch>=2.4.0,<2.7.0`, `transformers>=4.46.0,<4.51.0`, `accelerate>=1.0.0,<1.5.0`, `sentence-transformers>=3.2.0,<4.0.0`, `sentencepiece>=0.2.0`, `protobuf>=4.25.0,<6.0.0`, `huggingface_hub==0.26.2`, `hf_transfer>=0.1.8`, `langdetect==1.0.9` | Qwen2.5 LLM inference, NLLB-200 translation, MiniLM embeddings, cross-encoder reranking, language detection, and HF Hub downloads. |
| **GPU Quantization** *(installed when `INSTALL_ML=1`)* | `bitsandbytes>=0.44.0` *(optional `llama-cpp-python` / `optimum[openvino]` if configured)* |  NF4 4-bit GPU quantization when supported, with FP16 fallback for Tesla T4 `FULL` mode (`Qwen2.5-3B-Instruct`). |
| **Documents & Charts** | `pdfplumber==0.11.4`, `reportlab==4.2.5`, `matplotlib==3.9.3` | PDF knowledge-base text extraction, executive PDF report generation, and chart plotting. |


---

## 16. Verification and Testing

The verification results summarized below are based on the project's Milestone 4 implementation and testing records.

| Category | Test Suite / Check | Result | Scope & Notes |
| :--- | :--- | :---: | :--- |
| **Unit Tests** | `p7b5_unit_tests.py` | **PASS (4/4)** | Offline HF cache fallback, incomplete/missing snapshot error handling. |
| **Unit Tests** | `test_mailer_smtp.py` | **PASS (3/3)** | Mocked `smtp.gmail.com:587` STARTTLS, missing credentials, auth failure redaction. |
| **Unit & Validation Tests** | `test_data_feed_validation.py` | **PASS (5/5)** | Rejects `inventory.csv` / `customers_fr.csv` → `sales`; preserves valid CSV ingestion. |
| **Unit Tests** | `test_lockout_ist.py` | **PASS (4/4)** | UTC-to-IST lockout conversion including midnight and year-boundary crossings. |
| **Integration Tests** | `stage5_verify.py` & `test_p1_p2_batch.py` | **PASS (8/8 & 11/11)** | 242-dataset sync, SQL routing, taught cache invalidation, RBAC, briefings, Freight isolation. |
| **Copilot & RAG Tests** | `test_rag_quality_fix.py` | **PASS (PASS 1–29)** | SOP/OSHA filtering, advisory routing, PII masking, ticket rows, NLLB routing, RAG cache invalidation. |
| **Translation Tests** | `test_universal_translation.py` & `p8_tr_all_langs.py` | **PASS (4/4 & 37/37)** | Dynamic tokenizer registry, 16 bidirectional pairs, script gate, all 37 selector languages with `OUT-003` preserved. |
| **Live Docker UAT (`LITE`)** | `UAT-01` through `UAT-12` (`p7b1`–`p7b4`), `p8_live_feed_reject`, `p8_perf_after` | **PASS** | Auth/logout/revocation, cross-outlet isolation, inventory/comparison RBAC, Copilot LLM/RAG/NLLB, PDF/CSV exports, briefs, feed rejection, platform latency. |
| **Docker `OFF` Mode** | `p8_off_test` (`AI_MODE=off`) | **PASS** | `models_ready=true`, all 4 models `off`, zero HF downloads, SQL & RAG operational. |
| **Notebook Fresh Runtime** | `verify_cell74_fresh.py` | **PASS (11/11)** | Extracted 57 `%%writefile` modules into clean temp dir; Cell 74 integration audit passed. |
| **Docker `FULL` (Tesla T4)** | Live Docker Compose test on Tesla T4 | **PASS** | Live T4 inference and reranking tested successfully; Docker FULL configuration and NF4 fallback verified. |
| **External Gmail SMTP** | Live `/api/report/email` test | **PASS** | Gmail SMTP connection and report email delivery tested successfully. |

---

## 17. What Was Built

- Unified **FastAPI backend** (`server.py`, 54-table SQLite WAL schema) integrating Milestone 1–4 auth, RBAC, agents, simulators, Copilot, RAG, Data Feeder, and reporting.
- **8-agent LangGraph orchestration** + **6 Monte Carlo / interactive what-if simulators** + **Digital Twin** + **ordered multi-step approval workflows**.
- **242-question SQL/KB Copilot** with read-only SQL execution, hybrid BM25 + MiniLM RAG, Qwen2.5 LLM synthesis, and 37-language NLLB-200 UI/Copilot translation.
- **CPU/GPU Docker packaging** (`Dockerfile`, `docker-compose.yml`, `docker-compose.gpu.yml`, `entrypoint.sh`) with non-root `appuser`, persistent `/data` & `/hf_cache` volumes, and an **84-cell synchronized notebook** (`FranchiseOps_Milestone4.ipynb`).

---

## 18. Problems Faced and Solutions

| Problem / Bug | Root Cause | Solution Implemented |
| :--- | :--- | :--- |
| **Logout left session active** | `POST /api/logout` did not clear all cookie names or revoke active Bearer tokens. | Cleared `sid`, `token`, `access_token`, and `session` cookies and recorded `revoked_before` timestamps in `authx.py` checked by `user_of()`. |
| **False `"session revoked"` after login** | `auth.py` used `datetime.datetime.utcnow().timestamp()` which shifted `iatf` by `-5.5h` under `TZ=Asia/Kolkata`. | Updated `create_access_token()` to use timezone-aware `datetime.datetime.now(datetime.timezone.utc).timestamp()`. |
| **HF restart outage on cached Qwen** | `gpu._download()` called online `snapshot_download()` without offline cache fallback when `huggingface.co` timed out. | Added `_valid_hf_snapshot()` and `local_files_only=True` fallback in `gpu.py`. |
| **Concurrent `transformers` import race** | `_load_nllb()` and `_load_llm()` imported `AutoTokenizer` concurrently on parallel startup threads. | Pre-resolved `transformers` lazy exports on a single bootstrap thread in `gpu.start()`. |
| **Partial English UI when Telugu selected** | `translateUI` skipped `#nav`, `#tabs`, `<td >` badges (`<4` words), capped at 300 nodes, and 5s refreshes overwrote DOM mid-translation. | Built centralized `translateShell()` + `translateUI()` with `_orig` tracking, serialized `_trLock`, `_trBusy` refresh guard, and `fast=True` NLLB batching. |
| **Mismatched CSVs ingested into `sales`** | `auto_map()` matched only `outlet_id`; `validate.py` skipped absent `ts`/`amount` columns and `INTEGER` PKs left `need=[]`. | Added `REQUIRED_COLS` map for all 18 tables in `data_feeder.py`, rejecting mismatched CSVs before any DB write. |
| **Live API key exposed in curl example** | `views_misc.feeds(tab="api")` interpolated `os.environ["INGEST_KEY"]` into the UI markdown. | Replaced with `YOUR_API_KEY` placeholder, added `INGEST_KEY` forwarding in `docker-compose.yml`, and rotated `.env.victus`. |
| **Notebook Cell 74 `No module named 'config'`** | Cell 74 fell back to `./runtime_data` before Section 3 modules were extracted or seeded. | Added deterministic `_APP_DIR` + `_REQ_MODS` pre-import validation and idempotent `_db.init_db(); _sd.seed_all()`. |

---


## 19. Team Members and Contributions

The following contribution summary reflects the roles and responsibilities undertaken by each team member during the development of the FranchiseOps AI project.

| Team Member | Role / Focus | Contribution |
|---|---|---|
| **Aditya Kumar** | UI / Frontend Development & GitHub Repository Management | Worked on the frontend interface, user interface development, application screen integration, and GitHub repository management. |
| **Mrunali Karmore** | RAG Integration & Knowledge Base | Worked on RAG integration and knowledge base development, supporting document-based information retrieval for the AI Copilot. |
| **Yedururi Venkata Sai Sujitha** |PowerPoint Presentation | Prepared and organized the project presentation, covering the problem statement, proposed solution, architecture, technology stack, and project outcomes. |
| **Akshita Pator** | Testing, Question Feeding & Documentation | Worked on application testing, feeding questions to the AI Copilot, evaluating responses, and project documentation. |
| **Chokkarapuwar Sujal** | Backend Development, Docker Integration, CPU/GPU Optimization & AI Copilot Tuning | Developed the Admin Dashboard and Profile backend. Worked on Docker integration and deployment, CPU/GPU model optimization, and AI Copilot tuning. |

**Mentor:** Mohamed Sipli M

---

## 20. Project Deliverables

| Deliverable | Path / Location | Status |
| :--- | :--- | :---: |
| **Overall Root README** | `./README.md` | **Complete** |
| **Milestone 4 README** | `./Milestone4/Milestone4-README.md` | **Complete** |
| **Master Notebook (84 cells)** | `./Milestone4/FranchiseOps_Milestone4.ipynb` | **Complete & Synchronized** |
| **Application Source Code** | `./Milestone4/*.py`, `./Milestone4/static/` | **Complete** |
| **Docker Files & Templates** | `./Milestone4/Dockerfile`, `docker-compose.yml`, `docker-compose.gpu.yml`, `entrypoint.sh`, `.env*.example` | **Complete** |
| **Copilot Question Datasets** | `./Milestone4/teach_copilot_questions.csv` (`242` rows), `./Milestone4/taught_questions.csv` (`60` rows) | **Complete** |
| **Screenshots** | `./Milestone3/` (`5` listed), `./Milestone4/evidence/` (`37` listed across 7 folders) | **Complete (as listed in repository tree)** |

---

## 21. Security and Repository Hygiene

- **Secret Exclusion:** `.gitignore` and `Milestone4/.dockerignore` exclude `.env`, `.env.*`, `*.db`, `*.sqlite`, `.jwt_secret`, `.admin_initial`, and `*.log`.
- **Safe Templates:** `.env.example`, `.env.t4.example`, and `.env.victus.example` contain empty placeholders only (`JWT_SECRET_KEY=`, `ADMIN_PASSWORD=`, `HF_TOKEN=`, `EMAIL_ID=`, `EMAIL_PASSWORD=`, `INGEST_KEY=`).
- **Container Hardening:** Non-root `appuser` (`uid=1000`, `gid=1000`), `no-new-privileges:true`, `DEMO_MODE=0` production default, PBKDF2 password hashing, HS256 JWTs with `revoked_before`, and read-only SQLite connections (`?mode=ro`) for Copilot SQL.
- **Pre-Commit Check:** Run `git status` before pushing to verify no `.env`, `.db`, or model cache files are staged.

---

## 22. Limitations and Future Work

### Current Limitations

- Default operational records are seeded or simulated. Production POS, HR, inventory, and marketing data require real feed configuration and validation.
- The eight built-in Franchise knowledge documents provide illustrative sample SOPs. They can be replaced or supplemented with organisation-approved policies for production deployment.
- The Copilot teaching datasets must be imported into each target database. The repository contains the source CSV files, while live taught-answer records are stored in the application database.
- The SQL percentage displayed in Copilot Insights represents query-routing or answer-source distribution, not overall answer quality. A separately graded, versioned evaluation dataset is required for accuracy claims.
- FULL, LITE, and OFF execution modes are configured through environment settings and Docker Compose profiles. The application adapts model loading to available hardware, but does not currently provide an in-app mode selector. CPU-only OFF mode operates without loading the LLM.
- Eight AI agents are implemented alongside six dedicated operational simulators. Digest and Anomaly agents operate without individual simulator pages.
- GPU memory is shared by the LLM, translation, embedding, and reranking models. Successful model initialization and inference depend on model size, concurrent workload, and available VRAM.
- Email, Slack, Teams, and SMS notifications require external credentials and integrations before they can deliver messages.

### Future Work

1. Introduce an explicit, tested hardware-mode selector and status panel for FULL, LITE, and OFF, including clear capability indicators for CPU-only execution.
2. Build a repeatable Copilot evaluation framework covering SQL correctness, retrieval recall, citation faithfulness, taught-answer matching, and refusal behaviour.
3. Expand integration adapters for real POS, HR, inventory, CRM, and accounting systems, with schema mapping, validation, idempotency, and error recovery.
4. Expand the knowledge corpus with organisation-approved documents, source and version metadata, scheduled refresh, and an evaluation dataset independent of the knowledge corpus.
5. Extend simulator coverage to Digest and Anomaly scenarios where dedicated simulation workflows provide meaningful operational value.
6. Evaluate managed relational databases and external vector stores for larger-scale, multi-user deployments.
7. Strengthen automated testing, CI workflows, structured monitoring, backup and restoration exercises, and production security reviews.

---
## 23. License

This project is licensed under the **MIT License**.

The MIT License permits reuse, modification, distribution, and commercial use, subject to its terms and conditions.

See the [LICENSE](LICENSE) file in the repository root for the complete license text.

