# FranchiseOps AI – Milestone 3

### Agentic AI for Franchise Management System with Performance Monitoring Assistance

**Internship:** Infosys Springboard Internship 7.0 – Batch 4  
**Domain:** Artificial Intelligence  
**Team:** Team 03  
**Project:** FranchiseOps AI – Agentic Franchise Operations Intelligence Platform

**Tagline:** Transforming franchise operations into intelligent, data-driven decisions.

---

## 1. Project Overview

FranchiseOps AI is an AI-powered franchise operations intelligence platform designed to help franchise owners, store managers, and administrators monitor business performance and make informed decisions.

The platform brings together franchise management, performance monitoring, Retrieval-Augmented Generation (RAG), an AI Copilot, and simulation-based analysis.

It aims to simplify operational decision-making by providing access to franchise-related knowledge, answering business questions, and supporting scenario-based performance analysis.

## 2. Problem Statement

Franchise businesses manage several operational activities, including inventory, workforce, financial performance, marketing, customer feedback, and audit readiness.

Managing these activities manually can create challenges such as:

- Difficulty accessing relevant franchise information.
- Time-consuming searches through documents and knowledge resources.
- Delays in identifying operational problems.
- Difficulty understanding business performance.
- Limited support for scenario-based decision-making.
- Challenges in maintaining consistent operational standards.

FranchiseOps AI addresses these challenges through an integrated AI-powered platform.

## 3. Project Objectives

The main objectives are:

1. Develop a centralized platform for franchise operations.
2. Provide role-based access for different users.
3. Build a document-based RAG knowledge system.
4. Develop an AI Copilot to answer franchise-related questions.
5. Support administrators in teaching and managing questions.
6. Provide simulation-based analysis for important business areas.
7. Help users understand operational performance and make better decisions.

## 4. Key Features and Modules

### 4.1 User Authentication and Role-Based Access Control

The platform provides a login system with role-based access control.

The application supports different user roles:

- **Admin:** Manages users, knowledge resources, and administrative functions.
- **Franchise Owner:** Monitors franchise performance and business information.
- **Store Manager:** Handles store-level operational activities.
- **Staff:** Accesses permitted operational information.
- **Auditor:** Reviews audit-related information and readiness.

Access to protected resources is controlled based on user permissions.

### 4.2 RAG-Based Knowledge Management

The platform uses Retrieval-Augmented Generation (RAG) to retrieve relevant information from franchise-related knowledge documents.

The knowledge management workflow includes:

1. Collecting franchise-related documents.
2. Extracting readable text from documents.
3. Splitting the text into smaller chunks.
4. Preparing the chunks for retrieval.
5. Searching for relevant information when a question is asked.
6. Providing retrieved context to the AI system for answering.

The retrieval system uses:

- FAISS for vector-based similarity search.
- BM25 for keyword-based retrieval.
- RAG to support context-aware answers.

### 4.3 AI Copilot

The AI Copilot helps users ask questions related to franchise operations.

It supports knowledge-based question answering using the available franchise documents and taught questions.

Main capabilities:

- Answers franchise-related questions.
- Retrieves relevant information from the knowledge base.
- Supports taught questions.
- Helps users access operational information.
- Provides responses based on available knowledge resources.

### 4.4 Admin – Teach Copilot

The Teach Copilot feature allows administrators to manage and teach questions and answers to improve the system's responses.

Key functions:

- Add franchise-related questions.
- Maintain taught questions and answers.
- Improve question matching through synonyms.
- Support consistent responses to frequently asked questions.

### 4.5 Franchise Performance Simulators

The platform includes simulation modules for different areas of franchise operations.

**Inventory Simulator**

Supports inventory-related scenario analysis and helps understand possible stock-level changes.

**Workforce Simulator**

Supports workforce-related scenario analysis, including staffing and operational requirements.

**P&L Simulator**

Supports financial scenario analysis to understand possible changes in revenue, expenses, and profitability.

**Marketing Simulator**

Supports marketing-related scenario analysis to understand possible campaign and performance outcomes.

**Sentiment Simulator**

Supports analysis of customer feedback and review-related scenarios.

**Audit Readiness Simulator**

Supports audit-readiness analysis by helping users understand potential compliance and operational gaps.

The simulators are intended for scenario-based analysis. They use assumptions and controlled simulation inputs rather than directly changing live business records.

## 5. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Core programming language |
| FastAPI | Backend API development |
| Streamlit | Application interface |
| SQLite | Database management |
| FAISS | Vector similarity search |
| BM25 | Keyword-based retrieval |
| RAG | Context-aware question answering |
| Google Colab | Development and execution environment |
| PowerPoint | Project presentation |

## 6. System Workflow

The overall workflow of the platform is:

1. The user logs into the application.
2. The system verifies authentication and user permissions.
3. The user accesses the available modules based on their role.
4. The RAG system retrieves relevant information from the knowledge base.
5. The AI Copilot uses the retrieved context to answer questions.
6. Administrators can manage taught questions and knowledge resources.
7. Users can access the available performance simulators.
8. Simulation results support operational understanding and decision-making.

## 7. Screenshots and Implementation Evidence

The following screenshots demonstrate the available implementation and application workflow.

### 7.1 RAG Knowledge Base Results

![RAG Knowledge Base Results](01_RAG_Knowledge_Base_Results.webp.jpeg)

### 7.2 RAG Document Ingestion

![RAG Document Ingestion](02_RAG_Document_Ingestion.webp.jpeg)

### 7.3 Admin – Teach Copilot Questions

![Admin Teach Copilot Questions](03_Admin_Teach_Copilot_Questions.webp.jpeg)

### 7.4 AI Copilot – Taught Answer

![AI Copilot Taught Answer](04_AI_Copilot_Taught_Answer.webp.jpeg)

### 7.5 Audit Readiness Simulator

The Audit Readiness Simulator provides controls for exploring inspection pass marks, violations, fines, and remediation days. Simulations run on a copy of the data.

![Audit Readiness Simulator](05_Audit_Readiness_Simulator.webp.webp)

### 7.6 Sentiment Reviews & Rating Simulator

The Sentiment Simulator allows users to explore how negative reviews may affect outlet ratings and revenue at risk, and how many positive reviews may be needed for recovery.

![Sentiment Reviews and Rating Simulator](06_Sentiment_Reviews_Rating_Simulator.webp.webp)

## 8. Project Structure

The Milestone 3 folder contains the following main project files:

```text
Milestone3/
│
├── FranchiseOpsAI_RAG_Builder_Milestone3.ipynb
├── FranchiseOps_AI_Milestone3__Final.ipynb
├── Milestone2_FranchiseOps_Task3.ipynb
│
├── Presentation.pdf
├── Presentation.pptx
├── README.md
├── taught_questions.csv
│
├── 01_RAG_Knowledge_Base_Results.webp.jpeg
├── 02_RAG_Document_Ingestion.webp.jpeg
├── 03_Admin_Teach_Copilot_Questions.webp.jpeg
├── 04_AI_Copilot_Taught_Answer.webp.jpeg
├── 05_Audit_Readiness_Simulator.webp.webp
└── 06_Sentiment_Reviews_Rating_Simulator.webp.webp
```

## 9. Installation and Execution

### Prerequisites

- Python 3.x
- Google account
- Google Colab
- Required Python libraries
- Access to the project files and knowledge resources

### Execution Steps

1. Open the RAG Builder notebook in Google Colab.
2. Connect Google Drive.
3. Configure the required knowledge-base resources.
4. Run the notebook cells to prepare the RAG knowledge base.
5. Open the final FranchiseOps AI application notebook.
6. Configure the required environment variables and Colab Secrets.
7. Enable access to the required secrets.
8. Run the application setup and backend cells.
9. Start the application and verify its health endpoint.
10. Open the application interface and log in using the configured credentials.

**Important:** Required credentials, API keys, JWT secrets, and other sensitive configuration values must be stored securely. Do not upload passwords, tokens, or private database files to GitHub.

## 10. Security and Data Management

The platform incorporates security and data-management considerations, including:

- Authentication for application access.
- Role-based authorization.
- Protected administrative operations.
- Secure handling of application secrets.
- Separation of simulation scenarios from live business data.
- Controlled access to operational information.

## 11. Challenges Faced

During the development of the project, the team encountered challenges such as:

- Collecting and preparing franchise-related knowledge documents.
- Extracting useful text from different document formats.
- Organizing documents into suitable chunks for retrieval.
- Improving the relevance of RAG-based responses.
- Integrating vector search and keyword-based retrieval.
- Managing authentication and role-based permissions.
- Designing useful simulation workflows.
- Testing different application modules and resolving integration issues.

These challenges helped the team understand practical aspects of AI application development, knowledge retrieval, backend integration, and system testing.

## 12. Future Enhancements

Possible future improvements include:

- Integration with real-time franchise business data.
- Advanced business performance dashboards.
- Improved AI-based recommendations.
- More detailed predictive analytics.
- Additional franchise performance indicators.
- Enhanced reporting and visualization.
- Improved knowledge-base updating and management.

## 13. Conclusion

FranchiseOps AI demonstrates how Artificial Intelligence can support franchise management and operational decision-making.

By combining RAG-based knowledge retrieval, an AI Copilot, role-based access control, and performance simulators, the platform provides an integrated approach to franchise operations intelligence.

The project helped the team gain practical exposure to AI technologies, document processing, information retrieval, backend development, application integration, and collaborative project development.

**FranchiseOps AI – Transforming Franchise Operations into Intelligent, Data-Driven Decisions.**

---

## 14. Team Details

**Internship:** Infosys Springboard Internship 7.0 – Batch 4  
**Domain:** Artificial Intelligence  
**Team:** Team 03

**Project Mentor:** Mohamedsipli M.

**Team Members:**
- Moghitha
- Kaushik
- Aditya Kumar
- Mrunali Karmore
- Sujitha

---

## 15. Repository

**GitHub Repository:**  
https://github.com/venkatasaisujithayedururi/infosys-franchise-ai

**Milestone 3 Folder:**  
https://github.com/venkatasaisujithayedururi/infosys-franchise-ai/tree/main/Milestone3

---

**Developed as part of Infosys Springboard Internship 7.0 – Batch 4.**
