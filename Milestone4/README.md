# FranchiseOps AI — Milestone 4

### Docker Deployment · Copilot Question Feeding · AI Optimization · Verification

**Infosys Springboard Internship 7.0 | Batch 4**

---

## Project Overview

Milestone 4 focuses on preparing FranchiseOps AI for reproducible Docker-based deployment, expanding the AI Copilot's knowledge through 200+ domain-specific questions, optimizing response handling, and validating application reliability.

This milestone covers:

- Docker containerization and deployment.
- FULL, LITE, and OFF execution configurations.
- AI Copilot question feeding and knowledge integration.
- Copilot routing and RAG optimization.
- Implementation fixes and verification.
- Deployment documentation and evidence collection.

> **Documentation scope:** This README covers Milestone 4 deliverables only. For the complete application architecture, agents, simulators, and role-based access control, refer to the root `README.md`.

---

# 1. Docker Deployment and Execution Modes

FranchiseOps AI is packaged using Docker and Docker Compose to provide a consistent deployment environment.

### Deployment Architecture

| Component | Description |
|---|---|
| Dockerfile | Builds the application container image |
| docker-compose.yml | Defines the primary application service |
| docker-compose.gpu.yml | Provides GPU-enabled deployment configuration |
| entrypoint.sh | Initializes the application container |
| appuser | Non-root application execution user (`1000:1000`) |
| app_data | Persistent application data volume |
| hf_cache | Persistent Hugging Face model cache |

### Execution Mode Comparison

| Configuration | Hardware Target | AI Configuration | Verification |
|---|---|---|---|
| FULL | NVIDIA Tesla T4 | Qwen2.5-3B, NLLB-200, MiniLM embeddings and cross-encoder reranker | Live T4 execution VERIFIED and PASS |
| LITE | HP Victus RTX 2050 (4 GB VRAM) | Qwen2.5-0.5B on CPU, NLLB and MiniLM on CUDA, reranker disabled | Live Docker PASS |
| OFF | CPU-only environment | AI model downloads disabled; SQL, taught Q&A, BM25 RAG and RBAC remain active | Live Docker PASS |

### 1.1 OFF Mode — CPU Deployment

OFF mode allows the application to operate without downloading machine-learning models.

**Configuration:**
- `AI_MODE=off`
- `INSTALL_ML=0`
- No ML model downloads.
- SQL, taught Q&A, BM25 RAG and RBAC remain available.

**Deployment commands:**

```powershell
Copy-Item .env.example .env

# Configure JWT_SECRET_KEY and ADMIN_PASSWORD
notepad .env

docker compose --env-file .env -f docker-compose.yml up -d --build

# Verify application health
curl http://127.0.0.1:8000/api/health
```

### 1.2 LITE Mode — Local GPU Deployment

LITE mode is configured for the local NVIDIA RTX 2050 environment.

**Configuration:**
- `AI_MODE=lite`
- `INSTALL_ML=1`
- Qwen2.5-0.5B runs on CPU.
- NLLB-200 and MiniLM embeddings run on CUDA.
- Cross-encoder reranking is disabled.

**Deployment commands:**

```powershell
Copy-Item .env.victus.example .env.victus

# Configure JWT_SECRET_KEY and ADMIN_PASSWORD
notepad .env.victus

docker compose -p franchiseops-ai --env-file .env.victus -f docker-compose.yml -f docker-compose.gpu.yml up -d --build

# Verify application health
curl http://127.0.0.1:18000/api/health
```

**Application URL:** `http://127.0.0.1:18000`

### 1.3 FULL Mode — High-Performance GPU Deployment

FULL mode is configured for NVIDIA Tesla T4 hardware.

**Configuration:**
- `AI_MODE=full`
- `INSTALL_ML=1`
- `GPU_QUANT=nf4`
- Qwen2.5-3B with NF4/FP16 configuration.
- NLLB-200 translation.
- MiniLM embeddings.
- Cross-encoder reranking.

**Deployment commands:**

```bash
cp .env.t4.example .env.t4

# Configure JWT_SECRET_KEY and ADMIN_PASSWORD
docker compose --env-file .env.t4 -f docker-compose.yml -f docker-compose.gpu.yml up -d --build

# Verify application health
curl http://127.0.0.1:8000/api/health
```

**Verification status:** Static configuration PASS. Live T4 execution is not verified in the documented audit.

### 1.4 Health and Model Readiness Verification

The application exposes a health endpoint:

```http
GET /api/health
```

The `models_ready` field indicates whether all required models for the active execution mode have reached the ready state.

| Mode | Required Model States |
|---|---|
| OFF | No ML models required |
| LITE | LLM, NLLB and embeddings |
| FULL | LLM, NLLB, embeddings and reranker |

The Admin → System Check interface provides additional verification of:

- IST clock configuration.
- SQLite table row counts.
- Agent freshness.
- RAG chunk index.
- Model device and initialization state.

### 1.5 Docker and GPU Verification

Check the Docker environment:

```powershell
docker version
docker compose version
docker compose ps
```

Check CUDA availability inside the application container:

```powershell
docker compose exec franchiseops python -c "import torch; print('CUDA available:', torch.cuda.is_available()); print('GPU:', torch.cuda.get_device_name(0) if torch.cuda.is_available() else 'No GPU detected')"
```

Check NVIDIA GPU visibility:

```powershell
docker compose exec franchiseops nvidia-smi
```
The following screenshot shows the LITE deployment running on the
NVIDIA GeForce RTX 2050, with the AI models initialized.

![LITE Mode GPU and Model Status](./evidence/docker/lite_gpu_models.png)

**Observed status:**
- GPU: NVIDIA GeForce RTX 2050
- VRAM used: 1.6 GB / 4.0 GB
- LLM: Qwen2.5-0.5B-Instruct — Ready (CPU)
- NLLB-200 — Ready (CUDA)
- MiniLM embeddings — Ready (CUDA)
- Cross-encoder reranker — Off (LITE mode)
- LLM speed: 3.6 tokens/second
---

# 2. AI Copilot — Question Feeding and Knowledge Expansion

The AI Copilot knowledge base was expanded using structured SQL questions and knowledge-based question-answer pairs.

### 2.1 Question Dataset Summary

| Dataset | Unique Questions | Type |
|---|---:|---|
| `teach_copilot_questions.csv` | 242 | 142 SQL + 100 KB |
| `taught_questions.csv` | 60 | Milestone 3 base taught questions |

The main Milestone 4 dataset contains 242 unique questions, with an additional 60 base entries in the Milestone 3 dataset.

### 2.2 Question Import and Integration

The `load_dataset_242()` process synchronizes the 242 dataset entries into `copilot_dataset_242`.

The 100 KB answers are seeded into:

- `copilot_taught`
- BM25 knowledge base

Verification records include:

- `imported_meta=242`
- `kb_taught=100`

The existing 60-question CSV is also used for base question seeding.

### 2.3 SQL Query Validation

The Copilot uses `APPROVED_SQL_MAP` and `_resolve_param_dataset_q()` to process supported dataset questions.

Key safeguards include:

- Read-only SQLite query execution.
- Outlet-level filtering through `WHERE outlet_id = ?`.
- Validated SQL query mappings.
- Explicit `dataset_unavailable` responses when required schemas are unavailable.

### 2.4 Official Topic Coverage

The following table maps the dataset categories to the official Milestone 4 topic requirements.

| Official Topic | Required Minimum | Documented Coverage |
|---|---:|---|
| Franchise agreements and fees | 25 | Royalty & Finance (25) + Policies & KB (15) |
| Staffing and labour rules | 25 | Staff & HR (15) + Training (10) |
| Food safety (FSSAI, HACCP) | 25 | Audits & Compliance subset (20) + external FSSAI/OSHA PDFs in RAG |
| Customer service | 20 | Support Tickets (10) + M3 taught/SOP entries |
| Inventory and supply chain | 25 | Inventory & Supply (26) |
| Marketing and ROI | 20 | Marketing (10) |
| Outlet audits | 20 | Audits & Compliance (20) |
| Finance and GST | 20 | Covered within Royalty & Finance (25) |
| App and KPI definitions | 20 | Platform & Copilot (30) |
| Why, what-if and compare (live data) | 20 | Sales (26), Outlets (20), Orders (15), Leads & Onboarding (20) |

**Dataset verification:** The primary CSV contains 242 unique questions, exceeding the overall target of 220.

However, the documented CSV category counts do not independently establish that every official topic-level minimum is satisfied. In particular, Marketing and Support Tickets have 10 entries each, and the exact food-safety split has not been established.

---

# 3. Copilot Tuning, Problems and Fixes

Several reliability, functionality and response-handling improvements were implemented during Milestone 4.

| Identified Problem | Improvement Implemented | Documented Result |
|---|---|---|
| Repeated `taught_match` database scans | Added `_TAUGHT_CACHE` with invalidation on `teach()` and `taught_del()` | Median lookup reduced from 7.246 ms to 0.060 ms |
| Dataset 242 and follow-up overhead | Added `_DS242_CACHE` and skipped RAG for `resolve_general_followup()` | 8.631 ms → 5.658 ms; 10.414 ms → 0.538 ms |
| Stale RAG cache | Introduced versioned RAG cache keys | `test_rag_quality_fix` PASS |
| Qwen offline cache errors | Added `local_files_only=True` fallback in `gpu.py` | Offline fallback verification PASS |
| Partial multilingual UI translation | Added `translateShell()`, `_orig` tracking, `_trLock` and `fast=True` | 37/37 languages and Chrome UI PASS |
| Invalid sales CSV ingestion | Added mandatory `REQUIRED_COLS` validation | 5/5 data-feed tests and live HTTP 400 rejection PASS |
| API key exposure in live API tab | Replaced exposed value with `YOUR_API_KEY` and rotated the key | Security correction recorded |
| UTC lockout display | Added `format_lockout_ist()` | 4/4 IST lockout tests PASS |
| Colab Cell 74 import failure | Added deterministic `_CAND_DIRS` validation and `init_db()` / `seed_all()` | `verify_cell74_fresh.py` checks 1–11 PASS |


---


# 4. Screenshots and Verification Evidence

Visual evidence is maintained in the `evidence/` directory.

### 4.1 Evidence Index

All project screenshots are organized into the following folders:

| Evidence Category | Folder |
|---|---|
| Docker and GPU screenshots | `evidence/docker/` |
| AI Copilot screenshots | `evidence/copilot/` |
| Multilingual UI screenshots | `evidence/multilingual/` |

**Note:** Open the `evidence/` folder in the repository to view the screenshots.

### 4.2 Multilingual UI Evidence

The application supports 37 languages. Selected screenshots demonstrate multilingual UI functionality.

**Telugu**

![Telugu UI](./evidence/multilingual/Telugu.png)

**Hindi**

![Hindi UI](./evidence/multilingual/Hindi.png)

**Tamil**

![Tamil UI](./evidence/multilingual/Tamil.png)

**Marathi**

![Marathi UI](./evidence/multilingual/Marathi.png)

**French**

![French UI](./evidence/multilingual/French.png)

**English**

![English UI](./evidence/multilingual/English.png)

### 4.3 AI Copilot — Live Data Analysis Evidence

The following screenshots demonstrate the AI Copilot's ability to analyze live franchise outlet data using read-only SQL queries and AI agent insights.

**Outlet Operational Risk Analysis**

The Copilot evaluates outlet performance using sales trends, inventory availability, employee performance, audit compliance and customer satisfaction. It presents operational risk classifications and identifies outlets with the highest number of open support tickets.

![AI Copilot Outlet Operational Risk Analysis](./evidence/copilot/outlet_operational_risk_analysis.png)

**Open Support Tickets by Outlet**

The Copilot generates a visual comparison of outlets with the highest number of open tickets, including critical ticket counts.

![Open Tickets by Outlet Chart](./evidence/copilot/open_tickets_by_outlet.png)

**Observed capabilities:**
- Live, read-only SQL query execution.
- Combined insights from five AI agents.
- Operational risk classification.
- Identification of outlets with high open-ticket counts.
- Automatic chart generation.
- Follow-up questions and CSV export.


---

# 5. Project Structure

The FranchiseOps AI Milestone 4 project is organized into modular components for application development, AI-powered operations, data management, Docker deployment and verification.

### Directory Structure

```text
Milestone4/
├── app/                       # Application source code
├── evidence/                  # Project screenshots and verification evidence
│   ├── copilot/               # AI Copilot screenshots
│   ├── docker/                # Docker and GPU verification screenshots
│   └── multilingual/          # Multilingual UI screenshots
├── FranchiseOps_Milestone4.ipynb
├── teach_copilot_questions.csv
├── taught_questions.csv
├── Dockerfile
├── docker-compose.yml
├── docker-compose.gpu.yml
├── entrypoint.sh
├── requirements.txt
├── .dockerignore
├── .gitignore
├── .env.example
├── .env.victus.example
└── README.md
```

### Main Components

| Component | Description |
|---|---|
| `app/` | Core application source code and modules |
| `evidence/` | Docker, Copilot and multilingual screenshots |
| `FranchiseOps_Milestone4.ipynb` | Main development and implementation notebook |
| `teach_copilot_questions.csv` | Copilot question dataset |
| `taught_questions.csv` | Stored taught question-answer records |
| `Dockerfile` | Defines the application container image |
| `docker-compose.yml` | Standard Docker deployment configuration |
| `docker-compose.gpu.yml` | GPU-enabled Docker configuration |
| `entrypoint.sh` | Container startup initialization |
| `requirements.txt` | Python dependencies |
| `.dockerignore` | Excludes unnecessary Docker build files |
| `.gitignore` | Prevents unwanted files and sensitive data from being committed |
| `.env.example` | Environment configuration template |

### Technology Stack

| Category | Technologies |
|---|---|
| Backend | Python, FastAPI |
| Database | SQLite |
| AI Models | Qwen2.5, NLLB-200 |
| Embeddings | Sentence Transformers, MiniLM |
| Retrieval | RAG, BM25 |
| AI Agents | LangGraph |
| Containerization | Docker, Docker Compose |
| GPU Acceleration | NVIDIA CUDA |
| Development | Jupyter Notebook, Google Colab |

### Application Execution Flow

1. Docker Compose starts the application using the selected execution mode.
2. The container initializes the backend application.
3. The application connects to its configured database and knowledge base.
4. The AI Copilot processes questions using SQL, taught answers, RAG and available AI models.
5. AI agents analyze franchise operational data and generate insights.
6. Results are presented through the application interface.

### Deployment Modes

| Mode | Description |
|---|---|
| FULL | Full AI model configuration for supported GPU hardware. |
| LITE | Reduced-resource AI configuration for limited GPU hardware. |
| OFF | Runs supported application functionality without loading ML models. |

---

# 6. Prerequisites and First-Time Setup

### Required Software

| Requirement | Purpose |
|---|---|
| Docker Desktop | Container execution |
| WSL 2 | Windows Docker backend |
| Git for Windows | Repository cloning |
| NVIDIA drivers | GPU compute support for GPU modes |
| Internet connectivity | Initial package and model downloads |
| Available disk space | Container images and persistent model cache |

### Environment Configuration

Create a local environment file using the appropriate example template.

**OFF:**

```powershell
Copy-Item .env.example .env
```

**LITE:**

```powershell
Copy-Item .env.victus.example .env.victus
```

**FULL:**

```powershell
Copy-Item .env.t4.example .env.t4
```

Configure the required secrets locally, including `JWT_SECRET_KEY` and `ADMIN_PASSWORD`.

> Never commit actual `.env` files, access tokens, passwords, database files or downloaded model weights to GitHub.

---

# 7. Useful Docker Commands

Run the commands from the Milestone 4 project directory.

| Operation | Command |
|---|---|
| Validate Compose configuration | `docker compose config --quiet` |
| Build and start | `docker compose up --build -d` |
| View running services | `docker compose ps` |
| View application logs | `docker compose logs -f franchiseops` |
| View recent logs | `docker compose logs --tail 100 franchiseops` |
| Restart application | `docker compose restart franchiseops` |
| Rebuild after source changes | `docker compose up -d --build` |
| Recreate application container | `docker compose up -d --force-recreate franchiseops` |
| Stop containers | `docker compose down` |

### Persistent Storage

The application uses persistent storage for its database and downloaded model cache.

| Volume | Container Path | Purpose |
|---|---|---|
| `app_data` | `/data` | SQLite database and persisted runtime data |
| `hf_cache` | `/hf_cache` | Hugging Face model cache |

Stopping or rebuilding the containers does not normally remove named volumes.

**Important:** Do not use `docker compose down -v` during normal shutdown. This can delete persistent application data and cached models.

---

# 8. Troubleshooting

| Issue | Recommended Check |
|---|---|
| Docker command not recognized | Start Docker Desktop and verify the Docker engine |
| Compose configuration not found | Run commands from the directory containing `docker-compose.yml` |
| Port 8000 already in use | Change the configured host port |
| CUDA unavailable | Verify NVIDIA drivers, WSL 2 and Docker GPU access |
| Models still loading | Check application logs and model status |
| Container exits during startup | Inspect the last 200 lines of Docker logs |
| Admin credentials unexpected | Check environment variables and account synchronization settings |

### Useful Diagnostic Commands

```powershell
docker compose ps

docker compose logs --tail 200 franchiseops

docker compose exec franchiseops nvidia-smi
```

The application interface may become available before all AI models finish downloading and loading. Check the Admin model-status page before assuming model initialization is complete.

---

# 9. Repository Security and Hygiene

Before committing the project to GitHub, verify that the repository does not contain:

- `.env` files or actual credentials.
- Hugging Face access tokens.
- API keys or passwords.
- SQLite databases and database backups.
- Downloaded model weights.
- Python virtual environments.
- Temporary logs and generated cache files.

Review the repository changes before committing:

```powershell
git status --short
```

Review tracked files:

```powershell
git ls-files
```

Ensure that safe environment templates such as `.env.example` contain placeholders only, never real credentials.

---


## 👥 Team Members

| Team Member | Role / Focus | Contribution |
|---|---|---|
| Aditya Kumar | UI / Frontend Development & GitHub Repository Management | Worked on the frontend interface, UI development, and GitHub repository management. |
| Mrunali Kamore | RAG Integration & Knowledge Base | Worked on RAG integration and knowledge base development. |
| Yedururi Venkata Sai Sujitha | PowerPoint Presentation | Prepared and organized the project presentation and its slide content. |
| Akshita Pator | Testing, Question Feeding & Documentation | Worked on application testing, Copilot question feeding, and project documentation. |
| Chokkarapuwar Sujal | Docker Integration, CPU/GPU Optimization & Copilot Tuning | Worked on Docker integration, CPU/GPU model optimization, and AI Copilot tuning. |

---

**Mentor:** Mohamed Sipli M
