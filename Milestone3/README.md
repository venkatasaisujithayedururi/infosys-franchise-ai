# FranchiseOps AI – Milestone 3

**Infosys Springboard Internship 7.0 | Batch 4 | Team 03**

**Project Title:** Agentic AI for Franchise Management System with Performance Monitoring Assistance

**Project Name:** FranchiseOps AI – Agentic Franchise Operations Intelligence Platform

**Domain:** Artificial Intelligence

**Tagline:** Transforming Franchise Operations into Intelligent, Data-Driven Decisions.

---

## 1. Project Overview

FranchiseOps AI is an Agentic AI-powered platform developed to improve franchise management and operational performance monitoring.

The system integrates intelligent agents, a hybrid Retrieval-Augmented Generation (RAG) system, an AI Copilot, operational simulators and administrative controls.

It helps franchise owners and administrators monitor operations, identify potential problems, retrieve information from franchise-related documents and make informed business decisions.

## 2. Objectives

- Automate franchise operational monitoring using AI agents.
- Provide intelligent answers through the AI Copilot.
- Implement hybrid document retrieval using FAISS and BM25.
- Build a knowledge base containing franchise-related information.
- Support unanswered-question teaching through Teach Copilot.
- Simulate operational scenarios without modifying live data.
- Implement authentication and role-based access control.
- Maintain audit logs and system health monitoring.

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Core development |
| FastAPI | Backend API |
| Streamlit | Application interface |
| SQLite | Database |
| FAISS | Vector-based retrieval |
| BM25 | Keyword-based retrieval |
| RAG | Knowledge-based question answering |
| Google Colab | Model processing and notebook execution |
| PowerPoint | Project presentation |

## 4. Major Features and Implementation

### 4.1 AI Copilot

- Answers franchise-related questions.
- Uses SQL-based answers for supported structured queries.
- Uses operational agents, knowledge retrieval and GPU-based language models for open questions.
- Supports follow-up questions and multilingual interaction.
- Provides source information for knowledge-based answers.

### 4.2 Hybrid RAG Knowledge Base

The RAG system combines FAISS vector retrieval and BM25 keyword retrieval.

Implementation includes:
- Collection of websites and PDF documents.
- Document text extraction and processing.
- Text chunking.
- Vector index creation.
- BM25 index creation.
- Retrieval of relevant information for answering questions.

**Knowledge Base Results:**

| Metric | Achieved Result |
|---|---:|
| PDFs saved in Google Drive | 855 |
| PDFs with extractable text | 786 |
| Synthetic documents | 20 |
| Total chunks generated | 35,720 |
| Average chunk size | 251 words |
| Knowledge sources target | 150+ |
| Knowledge sources target status | Reached |

### 4.3 Teach Copilot

Teach Copilot improves the AI Copilot by allowing administrators to add unanswered questions and their correct answers.

Features:
- Find unanswered questions.
- Add correct answers.
- Add keywords and alternative question patterns.
- Test questions again after teaching.

**Teaching Results:**

| Metric | Result |
|---|---:|
| Target questions | 50 |
| Questions taught | 67 |
| Target status | Achieved |
| Unanswered questions found | 0 |
| Still open | 0 |

### 4.4 Operational AI Agents

The platform includes six operational agents:

| Agent | Responsibility |
|---|---|
| Workforce Agent | Employee and staffing monitoring |
| Outlet Agent | Outlet performance monitoring |
| Inventory Agent | Stock and inventory monitoring |
| Marketing Agent | Marketing performance analysis |
| Sentiment Agent | Customer feedback and review analysis |
| Audit Agent | Audit readiness and compliance monitoring |

### 4.5 Agent Simulators

The simulators support what-if analysis using private copies of operational data.

| Simulator | Purpose |
|---|---|
| Inventory Simulator | Stock and inventory scenarios |
| Workforce Simulator | Staffing scenarios |
| P&L Simulator | Financial performance scenarios |
| Marketing Simulator | Marketing impact scenarios |
| Sentiment Simulator | Customer rating and review scenarios |
| Audit Simulator | Audit readiness and compliance scenarios |

Simulation requirements include:
- Configurable assumptions.
- Random seed support.
- 10th–90th percentile analysis.
- Results based on copied data.
- No modification of live operational records.

### 4.6 Authentication and Access Control

The platform supports:
- Login and registration.
- JWT-based authentication.
- User profile management.
- Role-Based Access Control (RBAC).
- Permission validation.
- HTTP 403 responses for unauthorized access.
- Admin access management.
- IST timestamps.

Supported roles:
- Admin
- Franchise Owner
- Store Manager
- Staff
- Customer

### 4.7 Admin Dashboard

The Admin module provides:
- Runtime monitoring.
- GPU and model status.
- Decisions and approvals.
- User and access management.
- Audit logs.
- Copilot insights.
- Teach Copilot.
- System health checks.
- Data governance.

## 5. Screenshots and Implementation Evidence

The following screenshots demonstrate the implemented modules.

### 5.1 RAG Knowledge Base Results

![RAG Knowledge Base Results](Screenshots/01_RAG_Knowledge_Base_Results.webp.jpeg)

### 5.2 RAG Document Ingestion

![RAG Document Ingestion](Screenshots/02_RAG_Document_Ingestion.webp.jpeg)

### 5.3 Admin – Teach Copilot

![Admin Teach Copilot Questions](Screenshots/03_Admin_Teach_Copilot_Questions.webp.jpeg)

### 5.4 AI Copilot – Taught Answer

![AI Copilot Taught Answer](Screenshots/04_AI_Copilot_Taught_Answer.webp.jpeg)

### 5.5 Audit Readiness Simulator

![Audit Readiness Simulator](Screenshots/07_Audit_Readiness_Simulator.webp)

### 5.6 Sentiment Reviews and Rating Simulator

![Sentiment Reviews and Rating Simulator](Screenshots/08_Sentiment_Reviews_Rating_Simulator.webp)

## 6. Project Files

The Milestone 3 folder contains the following submitted deliverables:

- `Milestone2_FranchiseOps_Task3.ipynb` – Project notebook.
- `Presentation.pptx` – Project presentation.
- `Presentation.pdf` – PDF version of the presentation.
- `taught_questions.csv` – Taught questions dataset.
- `README.md` – Project documentation.
- `Screenshots/` – Implementation screenshots.

## 7. Execution Environment

The project uses Google Colab for notebook execution and Google Drive for storing knowledge-base documents and generated indexes.

General execution workflow:

1. Open the project notebook in Google Colab.
2. Connect the required Google Drive storage.
3. Configure the execution environment and dependencies.
4. Execute the document ingestion and RAG-building process.
5. Generate and load the FAISS and BM25 indexes.
6. Initialize the application and required AI agents.
7. Access the application and test the available modules.

Refer to the project notebook for the actual configuration and execution instructions.

## 8. Security and Data Management

- Sensitive credentials and API keys must not be committed to GitHub.
- Database files containing private data must not be uploaded.
- Authentication is managed using JWT.
- User permissions are validated through RBAC.
- Administrative activities are recorded through audit logs.
- Simulations use copied data rather than modifying live records.

## 9. Team Information

**Internship:** Infosys Springboard Internship 7.0

**Batch:** 4

**Team Number:** 03

**Domain:** Artificial Intelligence

**Project:** FranchiseOps AI

## 10. Conclusion

FranchiseOps AI demonstrates the application of Agentic AI, Retrieval-Augmented Generation and operational simulations in franchise management.

The platform integrates intelligent agents, knowledge-based question answering, administrative monitoring, user access control and what-if analysis.

The implementation aims to support better operational visibility, improve decision-making and provide an intelligent approach to franchise performance management.

---

**GitHub Repository:**  
https://github.com/venkatasaisujithayedururi/infosys-franchise-ai

**Developed as part of Infosys Springboard Internship 7.0 – Batch 4, Team 03.**
