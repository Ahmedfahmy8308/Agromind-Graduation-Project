# Agromind — Novel Smart Aquaculture & Agriculture System Based on New AI Techniques

> **Graduation Project — 2025 / 2026**
>
> Faculty of Computers and Information — Kafrelsheikh University

---

<div align="center">
  <img src="./Frontend/public/logo.svg" alt="Agromind Logo" width="250">
</div>

## 📖 The Ultimate Master Documentation (Monorepo)

> [!TIP]
> **🚀 Live Production System is Active!**  
> - **Web Application Portal**: [https://agromind.ufuq-tech.com](https://agromind.ufuq-tech.com)  
> - **Mobile Android Release (APK Download)**: [https://agromind.ufuq-tech.com/mobile/releases/](https://agromind.ufuq-tech.com/mobile/releases/)  
> - **Core API Swagger UI**: [https://agromind.ufuq-tech.com/backend/core/swagger/index.html](https://agromind.ufuq-tech.com/backend/core/swagger/index.html)  
> - **Production Deployment Guide**: [DEPLOYMENT.md](./MDs/DEPLOYMENT.md)

Welcome to the **Agromind Master Repository**. This document serves as the absolute single source of truth for the entire ecosystem. It encompasses the master architecture, deployment pipelines, 20 Active AI Models, and the exhaustive documentation for all 5 major subsystems: Core API, AI API, LLM API, Frontend Web, and Mobile Application. All microservices have been successfully connected, tested, and deployed to production.

---

## 📑 Master Table of Contents

1. [Executive Summary & Global Vision](#1-executive-summary--global-vision)
2. [Global Architecture & Infrastructure](#2-global-architecture--infrastructure)
3. [The 20 Active AI Models (MVP)](#3-the-20-active-ai-models-mvp)
4. [Subsystem 1: Core Backend API (.NET 10)](#4-subsystem-1-core-backend-api-net-10)
5. [Subsystem 2: AI Computer Vision API (FastAPI)](#5-subsystem-2-ai-computer-vision-api-fastapi)
6. [Subsystem 3: LLM & Cognitive API (FastAPI)](#6-subsystem-3-llm--cognitive-api-fastapi)
7. [Subsystem 4: Frontend Web Application (Next.js 15)](#7-subsystem-4-frontend-web-application-nextjs-15)
8. [Subsystem 5: Mobile Application (Flutter)](#8-subsystem-5-mobile-application-flutter)
9. [Database Schema & Orchestration](#9-database-schema--orchestration)
10. [Hardware, IoT & Sensor Integration](#10-hardware-iot--sensor-integration)
11. [Deployment, CI/CD & Infrastructure](#11-deployment-cicd--infrastructure)
12. [Security, Auth & Compliance](#12-security-auth--compliance)
13. [Copyright, Team & Licensing](#13-copyright-team--licensing)

---

## 1. Executive Summary & Global Vision

**Agromind** is an unprecedented distributed AI platform engineered to completely revolutionize smart agriculture and aquaculture. By weaving together deep learning, natural language processing, real-time IoT sensory data, and scalable macro-architecture, Agromind provides predictive, actionable, and conversational operational insights.

### Concept to Execution
The traditional farmer relies on heuristic local knowledge. Agromind replaces heuristic guessing with **Deterministic Predictive Neural Models**. From fish-stock elimination modeling using advanced YOLOv8 bounding algorithms, to complex multi-agent LLM conversations routing advisory agronomy practices — the system is vast, self-healing, and highly interactive.

---

## 2. Global Architecture & Infrastructure

The architecture spans 5 major distributed nodes operating over REST, gRPC, and WebSockets.

```mermaid
graph TD;
    User[Farmer/Admin] --> Web[Frontend - Next.js 15];
    User --> Mob[Mobile App - Flutter];
    Web --> Gateway[API Gateway / Nginx];
    Mob --> Gateway;
    Gateway --> Core[.NET 10 Core API];
    Core --> DB[(PostgreSQL + TimescaleDB)];
    Core --> AI_API[FastAPI AI Models];
    Core --> LLM_API[FastAPI Ollama/Gemini];
    AI_API --> GPU1[YOLO/RF Inference Node];
    LLM_API --> GPU2[Ollama Qwen 2.5 / Gemini API];
```

### Protocol Standards
- **Inter-service Communication**: Strict HTTP/2 with MTLS internally.
- **Client Communication**: HTTPS REST using standard JSON envelopes with Zod/FluentValidation tracking.
- **State Management**: Redis localized caching for JWT tokens and LLM Conversation Context histories.

---

## 3. The 20 Active AI Models (MVP)

For this MVP deployment, Agromind is powered by exactly 20 active AI/ML models across 4 core domains (excluding the cognitive LLM router):

### 3.1 Agriculture Intelligence (7 Models)
1. **Crop Disease Detection** (YOLOv8 Classifiers: `Yolov8s-cls ACC_90.pt`, `Yolov8n-cls ACC_87.pt`) - Detects crop diseases from leaf images.
2. **Crop Recommendation** (Random Forest Classifier: `crop_recommendation_rf_model.joblib`) - Recommends optimal crops based on NPK, pH, temperature, and rainfall.
3. **Crop Yield Prediction** (Tabular Regressor: `crop_yield_model.pkl`) - Forecasts yield t/ha based on pesticide, rainfall, and regional logs.
4. **Fertilizer Optimization** (Random Forest Classifier: `new_fertilizer_rf_model.joblib`) - Formulates optimal fertilizer application rates.
5. **Fruit Ripeness Prediction** (EfficientNet-B0 Classifier: `efficientnet_ripeness.h5`) - Classifies fruit ripeness stages (unripe, ripe, overripe).
6. **Fruit Type Prediction** (CNN Classifier: `stage_weights.h5`) - Identifies fruit types from images.
7. **Irrigation Management** (Tabular Regressor: `irrigation_model.pkl`) - Determines optimal irrigation levels based on crop and soil moisture.

### 3.2 Aquaculture Intelligence (7 Models)
8. **Fish Disease Detection** (EfficientNet-B0 Classifier: `Fish_disease_model.pth`) - Identifies 7 pathogen and disease classes from fish images (Aeromoniasis, Gill Disease, Bacterial Red, Saprolegniasis, Parasitic, White Tail Viral, Healthy).
9. **Fish Growth Prediction** (Linear/XGBoost Regressor: `fish_weight_model.pkl`) - Projects growth rates and final harvest weight.
10. **Fish Stock Counting** (YOLOv8 Detector: `fish_model.pt`) - Counts and estimates fish stock density inside pond images using bounding box detection.
11. **Fish Type Detection** (EfficientNet Classifier: `best_model.h5`) - Classifies fish species under water.
12. **Shrimp Disease Detection** (CNN Classifier: `shrimp_disease_model.h5`) - Detects common shrimp pathogens.
13. **Shrimp Stock Counting** (YOLOv8 Detector: `sh_best_yolov8m.pt`) - Counts and tracks shrimp populations in high-density pond imagery.
14. **Water Quality Prediction** (XGBoost Classifier: `model_final.pkl`) - Predicts safety ratings and spikes in DO/pH/ammonia.

### 3.3 Weather & Environment (4 Models)
15. **Drought Risk Prediction** (Classifier: `drought_model.pkl`) - Evaluates local risk indices for upcoming seasons.
16. **Flood Probability Prediction** (Classifier: `flood_probability_model.pkl`) - Computes flood probability based on weather conditions.
17. **Rainfall Intensity Prediction** (Regressor: `rainfall_model.pkl`) - Predicts rain intensity metrics in mm/hour.
18. **Short Term Weather Prediction** (Time-series Regressor: `weather_model.pkl`) - Provides local 6-hour meteorological forecasts.

### 3.4 Energy Optimization (2 Models)
19. **Energy Consumption** (GRU Classifier/Regressor: `power_cosumptiom_gru.h5`) - Forecasts energy load for the farm zones.
20. **Solar Power Forecast** (Attention-GRU Regressor: `solar_gru_attention_model.h5`) - Forecasts DC solar panel outputs based on cloud cover.

*Note: All 20 models are fully connected to the backend microservice architecture and served via FastAPI in containerized VPS runtimes.*

---

## 4. Subsystem 1: Core Backend API (.NET 10)

The **Agromind Core API** is the primary `.NET 10.0` application backend. While the `AI API` and `LLM API` microservices handle heavy machine learning computations and generative text operations, the **Core API** acts as the crucial gateway and orchestrator. 

It handles:
- User Identity, Authentication, and Role-Based Access Control (RBAC).
- Primary SQL Database connections and business data persistence using Entity Framework Core.
- Complex Business Logic validations.
- Routing and wrapping requests that orchestrate data to and from the AI/LLM microservices.

### Tech Stack & Architecture
The project follows a **Modular Monolith** architecture. Instead of fragmenting early into hard-to-manage microservices, the system groups code into feature-specific business `Modules` communicating within the same process boundary, backed by a single PostgreSQL database.
- **Runtime framework**: `.NET 10.0`
- **Language**: `C# 13`
- **Data Access ORM**: `Entity Framework Core 10.0`
- **Database**: `PostgreSQL` (via `Npgsql`)
- **Authentication**: `ASP.NET Core Identity` & `JWT Bearer`
- **Validation**: `FluentValidation.AspNetCore`
- **API Documentation**: `Swashbuckle / Swagger`
- **Logging**: `Serilog`

### Folder Structure
```text
Backend/Core API/
├── Agromind Core API.csproj     # Project SDK and NuGet dependencies
├── Program.cs                   # Application entry point/DI Registration
├── GlobalUsings.cs              # Project-wide global using directives
├── appsettings.json             # App configurations (DB contexts, JWT secrets)
├── appsettings.Development.json # Dev-specific settings
├── Data/                        # Global Database contexts and EF Migrations
├── Common/                      # Shared DTOs, utilities, exceptions, middlewares
├── logs/                        # Serilog physical log files output
└── Modules/                     # Feature-sliced modular business logic
    ├── Agriculture/             # Endpoints & services for crop, fertilizer, irrigation
    ├── Aquaculture/             # Endpoints & services for fish/shrimp systems
    ├── Auth/                    # Registration, Token generation, Login
    ├── Energy/                  # Power consumption & solar forecasting
    ├── LLM/                     # Proxy and DB tracking for chat interactions
    ├── Users/                   # Profile management, roles
    └── Weather/                 # Integrations for weather tracking
```

### System Modules
1. **`Auth` Module**: Handles secure registration, claims generation, password hashing (ASP.NET Identity), and JWT token minting.
2. **`Users` Module**: Manages farmer and admin profiles, preferences, and multi-tenant scoping if applicable.
3. **`Agriculture` Module**: Wraps AI API agriculture recommendations, storing historical crop data, yields, and farm soil logs.
4. **`Aquaculture` Module**: Manages ponds, water quality sensor mappings, and stores AI diagnostics for fish/shrimp diseases.
5. **`Energy` Module**: Manages solar panel capacities, tracking daily energy bounds and hardware statuses.
6. **`Weather` Module**: Coordinates local weather forecasting schedules, rainfall logs, and localized alerts.
7. **`LLM` Module**: Tracks chat histories and sessions, forwarding prompt instructions securely to the `LLM API`.

### Prerequisites
Before running the Agromind Core API, ensure you have the following installed:
- **.NET 10 SDK**: Required to build and run the C# project.
- **PostgreSQL 14+**: The primary relational database.
- **EF Core CLI Tools**: Install globally using:
  ```bash
  dotnet tool install --global dotnet-ef
  ```

### Installation & Setup
1. **Navigate to the Core API Directory**:
   ```bash
   cd "Backend/Core API"
   ```

2. **Restore NuGet Packages**:
   ```bash
   dotnet restore
   ```

3. **Configure Database & Secrets**:
   Update `appsettings.Development.json` with your active PostgreSQL connection string and secure JWT signing key. For example:
   ```json
   {
     "ConnectionStrings": {
       "DefaultConnection": "Host=localhost;Port=5432;Database=AgromindDB;Username=postgres;Password=YourSecurePassword"
     },
     "Jwt": {
       "Key": "YOUR_SUPER_SECRET_KEY_FOR_JWT_SIGNATURE",
       "Issuer": "AgromindCore",
       "Audience": "AgromindClients",
       "ExpireDays": 7
     }
   }
   ```

4. **Run the Application**:
   ```bash
   dotnet run
   # OR for hot-reload watching:
   dotnet watch run
   ```

5. **Access the API**: 
   A successful run will typically attach to `http://localhost:5000` or `https://localhost:5001`.
   Navigate to **Swagger UI** for testing: `https://localhost:5001/swagger/index.html`

### Database & Migrations
Entity Framework Core is used with the Code-First approach. All models and tables are defined in C# POCO classes. 

To apply the latest models to your local database:
1. **Create a Migration** (when models change):
   ```bash
   dotnet ef migrations add "InitialCreate" -o Data/Migrations
   ```
2. **Update the Database**:
   ```bash
   dotnet ef database update
   ```

### Authentication & Authorization
All secure endpoints require a valid JWT token passed in the `Authorization` header as a Bearer token.
- **Claims**: The token packs intrinsic context such as `uid`, `email`, and `roles`.
- **Identity**: Built atop `Microsoft.AspNetCore.Identity.EntityFrameworkCore`, inheriting secure password policies, lockout protections, and role mappings.

To authenticate locally via Swagger:
1. Hit the `/Auth/Login` endpoint to get your token string.
2. Click the **Authorize** lock button in Swagger.
3. Type: `Bearer YOUR_TOKEN` and click Apply.

### Integration with Microservices (AI & LLM)
Since `AI API` (Python) handles ML executions, the `Core API` does not run PyTorch directly. Instead, when a user queries `POST /Modules/Aquaculture/Pond/PredictDisease`:
1. **Validation**: Core API ensures the user has ponds registered and the image is valid.
2. **HTTP Proxy/Inter-service Call**: An internal configured `HttpClient` forwards the image bytes to `http://localhost:5005/api/aquaculture/fish-disease-detection/predict`.
3. **Database Sink**: Upon success, Core API saves the newly discovered disease event to the PostgreSQL database for the user's history timeline.
4. **Response**: Responds to the frontend efficiently.

### Error Handling & Validation
- **Global Exception Middleware**: Found within `Common/`, a custom middleware wraps all generic exceptions (500s) and unauthorized accesses (401/403s), returning a uniform JSON exception format to ensure the frontend never breaks due to unhandled HTML stack traces.
- **FluentValidation**: Validator classes are paired with DTOs in the `Common/` or `Modules/*/DTOs` folders. Incoming JSON is intercepted and validated cleanly before hitting controllers.

### Logging & Monitoring
**Serilog** replaces the default .NET console logger. Configurations span across `appsettings.json` allowing dynamic log leveling.
- **Console Sink**: Highlighted, structured logging in the developer terminal.
- **File Sink**: Asynchronous disk logging targeting the `logs/` directory. Events are rolled daily (e.g., `log-20260517.txt`) capping size to ensure the server disk doesn't overflow.

---

## 5. Subsystem 2: AI Computer Vision API (FastAPI)

The **Agromind AI API** is a dedicated Python backend service designed to serve machine learning and deep learning models. By exposing RESTful endpoints built on **FastAPI**, this backend handles complex predictive modeling and computer vision tasks. For this MVP, all 20 AI models are fully operational with their respective pre-trained weights. Other routes/endpoints serve as integration layouts or mock endpoints for testing.

### Tech Stack & Libraries
- **Framework**: `FastAPI` (provides extremely fast performance, auto-generated Swagger UI, and async support).
- **Web Server**: `Uvicorn` (ASGI server).
- **AI / Data Libraries**:
  - `PyTorch` / `torchvision`: Deep learning architectures.
  - `Ultralytics`: YOLOv8 object detection.
  - `LightGBM` / `XGBoost`: Advanced gradient boosting models.
  - `scikit-learn`: Data preprocessing, scaling, and traditional ML.
  - `NumPy` / `Pandas`: Data wrangling.
- **Validation**: `Pydantic` (V2) for all schemas.

### Request Flow
1. Client (Frontend / Mobile / Core API) sends an HTTP Request (JSON or Multipart Form Data) to an endpoint.
2. `routes.py` receives the request, validates the input through `schemas.py`.
3. The request data is routed to `service.py`.
4. `service.py` performs feature engineering, loads the respective weight file, and runs predict.
5. The parsed response is converted back to a Pydantic model and returned to the client.

### Folder Structure
```text
Backend/AI API/
├── requirements.txt            # All necessary Python dependencies
├── run.py                      # Uvicorn entry point
├── scripts/                    # Helper scripts for automated setup
└── src/
    ├── main.py                 # FastAPI application instance and router aggregation
    ├── core/                   # Core application configurations, global models, and configs
    ├── utils/                  # Shared utilities (image processing, data normalization)
    └── modules/                # AI Prediction Modules grouped by domain
        ├── agriculture/        # Crop, yield, fertilizer models
        ├── aquaculture/        # Fish/Shrimp disease, stock, water quality
        ├── energy/             # Solar, consumption models
        └── weather/            # Flood, rainfall, drought risk
```

### Prerequisites & Installation
- OS: Windows 10/11, Ubuntu 20.04+, macOS 12+
- Python: Version `3.10` to `3.12` (Strictly recommended to avoid dependency conflicts)
- RAM: Minimum 8GB (16GB recommended for heavy CV models)
- GPU: (Optional but recommended) NVIDIA GPU with CUDA 11.8+ for YOLO & Deep Learning models.

#### Installation Steps
1. **Navigate to the Directory**:
   ```bash
   cd "Backend/AI API"
   ```
2. **Create a Virtual Environment**:
   ```bash
   python -m venv venv
   ```
3. **Activate the Environment**:
   - On Windows: `venv\Scripts\activate`
   - On macOS/Linux: `source venv/bin/activate`
4. **Install Dependencies**:
   ```bash
   pip install -U pip
   pip install -r requirements.txt
   ```

### Running the Application
#### Development Mode
Run the application using Uvicorn with auto-reload enabled:
```bash
python run.py
# OR
uvicorn src.main:app --reload --host 0.0.0.0 --port 5005
```

#### Production Mode
For production, run using Gunicorn with Uvicorn workers:
```bash
gunicorn src.main:app -w 4 -k uvicorn.workers.UvicornWorker --bind 0.0.0.0:5005
```

#### Swagger Documentation
Once the server is running, navigate to:
- **Swagger UI**: `http://localhost:5005/docs`
- **ReDoc**: `http://localhost:5005/redoc`

### API Conventions & Response Structure
All APIs follow a strict standard payload response based on a generic success wrapper:

#### Success Response (200 OK)
```json
{
  "success": true,
  "data": {
    "prediction": 45.2,
    "confidence": 0.98,
    "...": "..."
  },
  "message": "Prediction successful"
}
```

#### Error Response (4xx / 5xx)
```json
{
  "success": false,
  "error": {
    "code": 400,
    "type": "Validation Error",
    "details": "Input 'temperature' must be between -10 and 50"
  }
}
```

### Adding a New Model
To add a new AI model, adhere strictly to the following conventions:
1. **Create the Folder**: `src/modules/{domain}/{new-model-name}/`
2. **Add Weight Files**: Place `.pt`, `.pkl`, or `.h5` models in a `weights/` sub-directory.
3. **Schemas (`schemas.py`)**: Define Pydantic models for Input Parameters and Output formatting to provide automatic validation.
4. **Service (`service.py`)**: Load the model globally (outside function scope to prevent loading it on every request). Create a class with a `predict()` method containing scaling and inference logic.
5. **Routes (`routes.py`)**: Define the FastAPI `@router.post()` mapping to your schemas and service.
6. **Include Router**: Finally, register the new router in `src/main.py`.

Example of `main.py` registration:
```python
from src.modules.domain.new_model.routes import router as new_model_router
app.include_router(new_model_router)
```

### Performance Optimization
1. **Model Quantization**: Where possible, models are converted to FP16 or quantized to ONNX/TensorRT for faster CPU inference.
2. **Global Model Caching**: Models are initialized into memory upon the *first* request or app startup, not repeatedly instantiated.
3. **Async File I/O**: Uploaded files (Multipart) are read using asynchronous `await image.read()` to free up the event loop for handling concurrent requests.
4. **Memory Cleanup**: Temporary files written during predictions are immediately removed using `os.unlink()` within a `finally:` block.

---

## 6. Subsystem 3: LLM & Cognitive API (FastAPI)

The **Agromind LLM API** is a dedicated Python microservice designed to handle all Natural Language Processing (NLP) and Large Language Model (LLM) operations within the Agromind ecosystem.

By separating this from the Core .NET API and the AI (Vision/ML) API, we achieve:
- Isolation of generative AI workloads (like answering farmer queries, generating descriptive reports, or analyzing trends textually).
- Specialized Python environment tailored for frameworks like LangChain, OpenAI APIs, or local HuggingFace transformers.
- Easily scalable endpoints that can handle long-polling or streaming chat interfaces.

### Tech Stack & Architecture
- **Framework**: `FastAPI` / `Uvicorn` (ASGI server).
- **LLM Integrations**: Local Ollama instance (`qwen2.5:3b`) or Google `Gemini API` (`gemini-3.1-flash-lite`).
- **Validation**: `Pydantic` (for strongly-typed request/response validation).
- **Configuration**: `python-dotenv` for securely managing API keys.

### Folder Structure
```text
Backend/LLM API/
├── requirements.txt            # Python dependencies
├── run.py                      # Uvicorn entry point
├── .env                        # Environment configurations (API Keys)
└── app/
    ├── main.py                 # FastAPI application and routing entry point
    ├── schemas.py              # Pydantic data models for interactions
    ├── core/                   # Application configs, prompt templates
    └── modules/                # Domain-specific LLM endpoints
        ├── agriculture/        # Agronomy-specific assistants
        ├── aquaculture/        # Fish/Shrimp expert chat logic
        ├── chat/               # General conversational endpoints & memory handlers
        ├── energy/             # Energy efficiency summarizations
        └── weather/            # Weather alerts and plain-text risk translations
```

### Domain Modules
The LLM logic is split to act as highly context-aware assistants tailored to specific features:
1. **`agriculture/`**: Analyzes soil health and crop yields, returning conversational advice to farmers about optimal harvesting times or fertilizer usage.
2. **`aquaculture/`**: Translates raw data (like pH drops) into actionable, plain-language advice for fish/shrimp pond management.
3. **`chat/`**: Provides the main multi-turn conversational interface where farmers can ask open-ended questions. Manages conversational memory/context.
4. **`energy/`**: Summarizes power consumption trends and gives textual recommendations on cutting energy costs.
5. **`weather/`**: Turns complex meteorological data (drought risks, rainfall) into simple, localized alerts for users.

### Prerequisites & Installation
- Python: Version `3.10`+ 
- RAM: Minimum 4GB 

#### Installation Steps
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

### Running the Application
```bash
python run.py
# OR
uvicorn app.main:app --reload --host 0.0.0.0 --port 5010
```
Once running, interactive documentation is available at: `http://localhost:5010/docs`

### Environment Variables
The application relies on a `.env` file located at the root of `Backend/LLM API/`. Do **not** commit this file to version control.

**Example `.env`**:
```env
LLM_PROVIDER=ollama
OLLAMA_BASE_URL=http://localhost:11434
OLLAMA_MODEL=qwen2.5:3b
TEMPERATURE=0.35
MAX_TOKENS=512
```

### Integration with Core API
The `LLM API` does not maintain persistent PostgreSQL states (like user accounts or history lines). 
1. The **Core API** handles authentication and retrieves the user's past messages from the database.
2. The Core API sends a robust payload containing the `context`, `history`, and the `new_prompt` to the LLM API.
3. The **LLM API** generates the intelligent text response.
4. The Core API saves this generated response to the database and streams it to the user's device.

---

## 7. Subsystem 4: Frontend Web Application (Next.js 15)

The **Agromind Frontend** is a cutting-edge web application built to serve as the highly interactive, visually compelling, and performant user interface for the Agromind ecosystem.

### Key Architectural Decisions
- **React Server Components (RSC) First**: With the adoption of Next.js 15 and React 19, the default rendering method is strictly server-side. The `"use client"` directive is utilized exclusively at the interactive edges of the component tree.
- **App Router Architecture**: We use the `src/app` directory for routing. This provides nested layouts, sophisticated loading states (via `loading.tsx`), and granular error handling (`error.tsx`).

### Tech Stack Deep Dive
- **Next.js 15.2+**: The overarching React framework powering SSR/SSG.
- **React 19.2+**: The UI library, utilizing the new React Compiler pipeline.
- **TypeScript 5+**: Ensuring uncompromising type safety.
- **Tailwind CSS v4**: Utility-first CSS architecture for rapid, zero-bloat styling.
- **Shadcn UI & Radix Primitives**: Unstyled, accessible components.
- **Framer Motion 12**: Industrial-grade animation library handling layout transitions.
- **Axios**: Configured with interceptors to inject JWTs cleanly (defined in `proxy.ts`).

### Folder & File Structure
```text
frontend/
├── components.json             # Shadcn configuration registry
├── next.config.ts              # Next.js build runtime configs
├── package.json                # Project dependencies and script commands
├── postcss.config.mjs          # Tailwind v4 standard PostCSS pipe
├── tailwind.config.ts          # Theme tokens, branded colors
├── public/                     # Static graphical assets
│   └── logo.svg                # Agromind Logo
└── src/
    ├── app/                    # Next.js App Router root
    │   ├── (auth)/             # Login and Registration routes
    │   ├── chat/               # Conversational LLM interface route
    │   ├── dashboard/          # Primary user portal (Charts, widgets, overview)
    │   └── models/             # Interfaces to specific deep-learning models
    ├── components/             # Reusable UI elements
    │   ├── ui/                 # Atomic Shadcn components
    │   ├── shared/             # Global composite components (Sidebar, TopNav)
    │   └── forms/              # Validated form layers
    ├── hooks/                  # Custom React Hooks
    └── lib/                    # Core utilities and business constants
        ├── types/              # Comprehensive TypeScript interfaces
        ├── utils/              # Helper functions
        └── proxy.ts            # Pre-configured Axios instances routing to Microservices
```

### Prerequisites & Environment Setup
- **Node.js**: Minimum `v20.x.x` (LTS).
- **Package Manager**: `npm` or `pnpm`.

#### Environment Schema (`.env.local`)
```env
NEXT_PUBLIC_CORE_API_URL=http://localhost:5000/api
NEXT_PUBLIC_AI_API_URL=http://localhost:5005/api
NEXT_PUBLIC_LLM_API_URL=http://localhost:5010/api
NEXT_PUBLIC_APP_URL=http://localhost:3000
```

### Installation & Getting Started
1. Navigate and Install:
   ```bash
   cd frontend
   npm install --legacy-peer-deps
   ```
2. Start Dev Server:
   ```bash
   npm run dev
   ```
   Access at `http://localhost:3000`.

### UI/UX Design System
The UI follows a philosophy of "Data-dense but Breathable." The agriculture tech sphere often creates overly cluttered dashboards. Agromind spaces data out using standardized Tailwind layout utility blocks (`gap-6`, `p-6`, `rounded-xl`).
- **Color Tokens**: The custom color blocks feature primary Agromind greens, warning/critical reds, and muted slate backgrounds mapping to dark/light modes.

### Authentication & Authorization Flow
1. User logs in at `/login`.
2. Core API returns a secure JWT.
3. The JWT is intercepted by the global `proxy.ts` Axios instance and injected in headers.
4. If a `401 Unauthorized` occurs, the interceptor handles redirection to `/login` and scrubs local context.

---

## 8. Subsystem 5: Mobile Application (Flutter)

The **Agromind Mobile App** is a responsive, natively compiled application built for iOS and Android using the Flutter framework.

### Tech Stack
- **Flutter SDK**: The cross-platform framework.
- **Dart 3.7+**: Powering the logic with exhaustive pattern matching and soundness.
- **State Management**: `Riverpod` for compile-safe, reactive state nodes.
- **Routing**: `GoRouter` for declarative page routing.
- **Hardware Integration**: `image_picker` for cameras and `geolocator` for GPS coordinates.

### Folder Structure
```text
mobile/
├── android/                   # Native Android OS configurations
├── ios/                       # Native iOS OS configurations (Podfile, Info.plist)
├── assets/                    # Local binary assets
│   └── images/                # Backgrounds, Launch Icons
├── pubspec.yaml               # Package manifests and dependency registry
└── lib/
    ├── main.dart              # Global entry point
    ├── core/                  # Core mechanics shared across the application
    │   ├── theme/             # Global AppTheme (Colors, TextStyles)
    │   ├── network/           # API Clients, Interceptors
    │   └── router/            # GoRouter configurations
    └── features/              # Feature-sliced business components
        ├── auth/              # Registration, Login, Token management
        ├── diagnostics/       # The AI Computer Vision inference screens
        ├── weather/           # Geolocator integrations
        └── chat/              # LLM Conversational interface
```

### Installation & Setup
1. **Navigate to mobile directory**:
   ```bash
   cd mobile
   ```
2. **Resolve packages**:
   ```bash
   flutter pub get
   ```
3. **Run on target device**:
   ```bash
   flutter run
   ```

### Permissions & Privacy
#### Android Specifics (`AndroidManifest.xml`)
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
```

#### iOS Specifics (`Info.plist`)
```xml
<key>NSCameraUsageDescription</key>
<string>Required to diagnose crop or fish specimens for AI diagnosis.</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>Required to retrieve local coordinates for farm micro-climate forecasts.</string>
```

---

## 9. Database Schema & Orchestration

Agromind uses a bifurcated Database methodology to separate core relational data from high-frequency IoT streaming logs.

### PostgreSQL (Core Relational Database)
Houses relational configurations. The primary user registration, authentication, dynamic roles, and diagnostic histories are mapped inside PostgreSQL.
- **Migrations**: Controlled Code-First through Entity Framework Core.
- **Backup Strategy**: Handled via automated cron execution.

### TimescaleDB (Time-Series Metrics)
Bolted onto PostgreSQL, used specifically to capture real-time IoT metrics, Weather data points, and Energy consumption arrays at sub-second intervals without locking the primary relational table.

#### SQL Table Schema Overview
```sql
-- User Account Table managed by Identity
CREATE TABLE "AspNetUsers" (
    "Id" TEXT PRIMARY KEY,
    "UserName" TEXT,
    "Email" TEXT,
    "PasswordHash" TEXT,
    "Role" TEXT
);

-- Field plots mapping
CREATE TABLE "Fields" (
    "Id" INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "UserId" TEXT REFERENCES "AspNetUsers"("Id") ON DELETE CASCADE,
    "Name" TEXT NOT NULL,
    "CropType" TEXT,
    "Area" DOUBLE PRECISION,
    "CreatedAt" TIMESTAMP DEFAULT NOW()
);

-- Ponds mapping
CREATE TABLE "Ponds" (
    "Id" INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "UserId" TEXT REFERENCES "AspNetUsers"("Id") ON DELETE CASCADE,
    "Name" TEXT NOT NULL,
    "PondType" TEXT,
    "CapacityLiters" DOUBLE PRECISION,
    "CreatedAt" TIMESTAMP DEFAULT NOW()
);

-- Crop Yield prediction logs
CREATE TABLE "YieldPredictions" (
    "Id" INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "FieldId" INT REFERENCES "Fields"("Id") ON DELETE CASCADE,
    "PredictedYield" DOUBLE PRECISION,
    "Confidence" DOUBLE PRECISION,
    "CreatedAt" TIMESTAMP DEFAULT NOW()
);
```

---

## 10. Hardware, IoT & Sensor Integration

Agromind software protocols are primed to ingest data via MQTT/AMQP from:
- **DHT11/DHT22**: Ambient Temp/Humidity.
- **TDS Sensors**: Water Turbidity in Fish Ponds.
- **DO (Dissolved Oxygen) Probes**: Critical for shrimp vitality.
- **NPK Soil Sensors**: Sub-terrain agronomy.
- **Relay Modules**: Remote App-driven actuation of water pumps.

---

## 11. Deployment, CI/CD & Infrastructure

### Host VPS Production Environment
The complete ecosystem has been successfully deployed to a cloud VPS running Ubuntu.

### Unified Nginx SSL Gateway
Nginx listens on port 443 with TLS 1.3 certificates, acting as the reverse proxy gateway at [agromind.ufuq-tech.com](https://agromind.ufuq-tech.com). All calls run through this same-origin gateway, fully eliminating CORS configurations. Static APK bundles are hosted at `/var/www/agromind/mobile/releases/` and exposed via `/mobile/releases/` for direct download.

#### Nginx Configuration block (`/etc/nginx/conf.d/agromind.ufuq-tech.com.conf`)
```nginx
# HTTPS Server
server {
    listen 443 ssl http2;
    server_name agromind.ufuq-tech.com;
    
    # SSL Certificates (Certbot)
    ssl_certificate /etc/letsencrypt/live/agromind.ufuq-tech.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/agromind.ufuq-tech.com/privkey.pem;

    ssl_protocols TLSv1.2 TLSv1.3;

    # Next.js Frontend App
    location / {
        proxy_pass http://127.0.0.1:3003;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }

    # Core Backend .NET API Gateway
    location /backend/core/ {
        proxy_pass http://127.0.0.1:5020/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_read_timeout 600s;
    }

    # AI API Python microservice
    location /backend/ai/ {
        proxy_pass http://127.0.0.1:5025/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }

    # LLM API Python microservice
    location /backend/llm/ {
        proxy_pass http://127.0.0.1:5030/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }

    # APK Release downloads
    location /mobile/releases/ {
        alias /var/www/agromind/mobile/releases/;
        autoindex on;
    }
}
```

### Docker Compose Configuration (`docker-compose.yml`)
```yaml
version: '3.8'

services:
  agromind-core:
    build:
      context: ./Backend/Core API
      dockerfile: Dockerfile
    container_name: agromind-core
    restart: always
    ports:
      - "5020:5000"
    volumes:
      - ./Backend/Core API/wwwroot/uploads:/app/wwwroot/uploads
    extra_hosts:
      - "host.docker.internal:host-gateway"

  agromind-ai:
    build:
      context: ./Backend/AI API
      dockerfile: Dockerfile
    container_name: agromind-ai
    restart: always
    ports:
      - "5025:5005"
    env_file:
      - ./Backend/AI API/.env
    environment:
      - ROOT_PATH=/backend/ai
    extra_hosts:
      - "host.docker.internal:host-gateway"

  agromind-llm:
    build:
      context: ./Backend/LLM API
      dockerfile: Dockerfile
    container_name: agromind-llm
    restart: always
    ports:
      - "5030:5010"
    env_file:
      - ./Backend/LLM API/.env
    environment:
      - ROOT_PATH=/backend/llm
    extra_hosts:
      - "host.docker.internal:host-gateway"

  agromind-frontend:
    build:
      context: ./Frontend
      dockerfile: Dockerfile
    container_name: agromind-frontend
    restart: always
    ports:
      - "3003:3000"
    environment:
      - NODE_ENV=production
    depends_on:
      - agromind-core
```

---

## 12. Security, Auth & Compliance

- **Data Encryption**: AES-256 for all stored database secrets. BCRypt/Argon2id for passwords.
- **Token Forensics**: JWT Tokens possess 60-minute TTLs with hardened HttpOnly rotation cookies.
- **API Abuse**: Rate Limiting / Throttling implemented natively on the .NET Gateway (60 requests / minute / IP).
- **CORS Mitigation**: Strict Origin compliance rejecting arbitrary Cross-site scripting.

---

## 13. Copyright, Team & Licensing

**Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University**

### Key Contributors & Engineers:

| Name | Specialization | GitHub Nexus |
| :--- | :--- | :--- |
| **Ahmed Fahmy** | Backend Developer & DevOps Engineer | [@Ahmedfahmy8308](https://github.com/Ahmedfahmy8308) |
| **Mohamed Samy** | Frontend Architect (Next.js / UI) | [@mohamedsamy04](https://github.com/mohamedsamy04) |
| **Mohamed Mohsen**| Backend Systems (.NET / Integration) | [@Mohamedmohsen179](https://github.com/Mohamedmohsen179) |
| **Malak Alsyed** | Mobile Engineer (Flutter) | [@Malak308](https://github.com/Malak308) |
| **Marwa Eldeeb** | Applied AI / Computer Vision / ML | [@MarwaEl-deeb](https://github.com/MarwaEl-deeb) |

### Supervised By:
*(Academic Supervision Team - FCI Kafrelsheikh)*

**License Clause:**
This monolithic architecture, including all proprietary sub-components, pre-trained AI weights (Agromind-YOLO, Agromind-U-Net), and cognitive prompting pipelines are intellectual properties of the development team. 
Unauthorized commercial replication, distribution, or decompilation is strictly forbidden without express written consent.

---
> *"Bridging the gap between the soil, the water, and the neural network."*
