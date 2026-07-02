# Agromind LLM API

> **The Conversational and Generative Intelligence Engine for the Agromind Platform.**

> [!TIP]
> **🚀 Production API URL**: [https://agromind.ufuq-tech.com/backend/llm/](https://agromind.ufuq-tech.com/backend/llm/)  
> **Production Swagger UI**: [https://agromind.ufuq-tech.com/backend/llm/docs](https://agromind.ufuq-tech.com/backend/llm/docs)  
> Managed via Docker Compose (`agromind-llm` container on port 5030) and reverse proxied under Nginx.

---

## 📑 Table of Contents

1. [Overview](#1-overview)
2. [Tech Stack & Architecture](#2-tech-stack--architecture)
3. [Folder Structure](#3-folder-structure)
4. [Domain Modules](#4-domain-modules)
5. [Prerequisites & Installation](#5-prerequisites--installation)
6. [Running the Application](#6-running-the-application)
7. [Environment Variables](#7-environment-variables)
8. [API Conventions & Response Structure](#8-api-conventions--response-structure)
9. [Integration with Core API](#9-integration-with-core-api)
10. [Error Handling](#10-error-handling)
11. [License & Copyright](#11-license--copyright)

---

## 1. Overview

The **Agromind LLM API** is a dedicated Python microservice designed to handle all Natural Language Processing (NLP) and Large Language Model (LLM) operations within the Agromind ecosystem. 

By separating this from the Core .NET API and the AI (Vision/ML) API, we achieve:
- Isolation of generative AI workloads (like answering farmer queries, generating descriptive reports, or analyzing trends textually).
- Specialized Python environment tailored for frameworks like LangChain, OpenAI APIs, or local HuggingFace transformers.
- Easily scalable endpoints that can handle long-polling or streaming chat interfaces.

---

## 2. Tech Stack & Architecture

### Core Technologies
- **Framework**: `FastAPI` (High performance, async native, auto-generating OpenAPI docs).
- **Web Server**: `Uvicorn` (ASGI server).
- **LLM Integrations**: Prompts and integrations for powerful language models.
- **Validation**: `Pydantic` (for strongly-typed request/response validation).
- **Configuration**: `python-dotenv` for securely managing API keys.

---

## 3. Folder Structure

```text
Backend/LLM API/
├── requirements.txt            # Python dependencies
├── run.py                      # Uvicorn entry point
├── .env                        # Environment configurations (API Keys)
├── scripts/                    # Helper/Utility scripts
└── app/
    ├── main.py                 # FastAPI application and routing entry point
    ├── schemas.py              # Pydantic data models for interactions
    ├── core/                   # Application configs, prompt templates, global states
    └── modules/                # Domain-specific LLM endpoints
        ├── agriculture/        # Agronomy-specific assistants and generative text
        ├── aquaculture/        # Fish/Shrimp expert chat logic
        ├── chat/               # General conversational endpoints & memory handlers
        ├── energy/             # Energy efficiency summarizations
        └── weather/            # Weather alerts and plain-text risk translations
```

---

## 4. Domain Modules

The LLM logic is split to act as highly context-aware assistants tailored to specific features:

1. **`agriculture/`**: Analyzes soil health and crop yields, returning conversational advice to farmers about optimal harvesting times or fertilizer usage.
2. **`aquaculture/`**: Translates raw data (like pH drops) into actionable, plain-language advice for fish/shrimp pond management.
3. **`chat/`**: Provides the main multi-turn conversational interface where farmers can ask open-ended questions. Manages conversational memory/context.
4. **`energy/`**: Summarizes power consumption trends and gives textual recommendations on cutting energy costs.
5. **`weather/`**: Turns complex meteorological data (flood risks, rainfall) into simple, localized alerts for users.

---

## 5. Prerequisites & Installation

### System Requirements
- Python: Version `3.10`+ 
- RAM: Minimum 4GB 

### Installation Steps

1. **Navigate to the Directory**:
   ```bash
   cd "Backend/LLM API"
   ```

2. **Create and Activate a Virtual Environment**:
   ```bash
   python -m venv .venv
   
   # Windows:
   .venv\Scripts\activate
   # macOS/Linux:
   source .venv/bin/activate
   ```

3. **Install Dependencies**:
   ```bash
   pip install -U pip
   pip install -r requirements.txt
   ```

---

## 6. Running the Application

### Development Mode
```bash
python run.py
# OR
uvicorn app.main:app --reload --host 0.0.0.0 --port 5010
```

Once running, interactive documentation is available at:
- **Swagger UI**: `http://localhost:5010/docs`

---

## 7. Environment Variables

The application relies on a `.env` file located at the root of `Backend/LLM API/`. Do **not** commit this file to version control.

**Example `.env`**:
```env
LLM_PROVIDER=openai
OPENAI_API_KEY=sk-your-secure-api-key
TEMPERATURE=0.7
MAX_TOKENS=512
```

---

## 8. API Conventions & Response Structure

All endpoints return a uniform JSON wrapper for consistency with the rest of the Agromind system.

**Success Response (200 OK)**
```json
{
  "success": true,
  "data": {
    "reply": "Based on the recent soil pH drop, I recommend adding lime to stabilize the acidity.",
    "tokens_used": 142
  },
  "message": "Chat response generated successfully"
}
```

---

## 9. Integration with Core API

The `LLM API` does not maintain persistent PostgreSQL states (like user accounts or history lines). 
1. The **Core API** handles authentication and retrieves the user's past messages from the database.
2. The Core API sends a robust payload containing the `context`, `history`, and the `new_prompt` to the LLM API.
3. The **LLM API** generates the intelligent text response.
4. The Core API saves this generated response to the database and streams it to the user's device.

---

## 10. Error Handling

- **`400 Bad Request`**: Malformed prompt arrays or exceeding maximum token limits in context histories.
- **`401 Unauthorized / 403 Forbidden`**: Missing or invalid provider API keys (e.g., OpenAI Key invalid).
- **`503 Service Unavailable`**: The external upstream LLM provider is down or rate-limiting requests.

---

## 11. License & Copyright

**Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University**

Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb

All Rights Reserved. Unauthorized use or reproduction is strictly prohibited unless explicitly granted by the repository license context.
