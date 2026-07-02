# Agromind Core API 

> **The Central Nervous System of the Agromind Smart Agriculture & Aquaculture Platform.**

> [!TIP]
> **🚀 Production API URL**: [https://agromind.ufuq-tech.com/backend/core/](https://agromind.ufuq-tech.com/backend/core/)  
> **Production Swagger UI**: [https://agromind.ufuq-tech.com/backend/core/swagger/index.html](https://agromind.ufuq-tech.com/backend/core/swagger/index.html)  
> Managed via Docker Compose (`agromind-core` container on port 5020) and reverse proxied under Nginx.

---

## 📑 Table of Contents

1. [Overview](#1-overview)
2. [Tech Stack & Architecture](#2-tech-stack--architecture)
3. [Folder Structure](#3-folder-structure)
4. [System Modules](#4-system-modules)
5. [Prerequisites](#5-prerequisites)
6. [Installation & Setup](#6-installation--setup)
7. [Database & Migrations](#7-database--migrations)
8. [Authentication & Authorization](#8-authentication--authorization)
9. [Integration with Microservices (AI & LLM)](#9-integration-with-microservices-ai--llm)
10. [Error Handling & Validation](#10-error-handling--validation)
11. [Logging & Monitoring](#11-logging--monitoring)
12. [License & Copyright](#12-license--copyright)

---

## 1. Overview

The **Agromind Core API** is the primary `.NET 10.0` application backend. While the `AI API` and `LLM API` microservices handle heavy machine learning computations and generative text operations, the **Core API** acts as the crucial gateway and orchestrator. 

It handles:
- User Identity, Authentication, and Role-Based Access Control (RBAC).
- Primary SQL Database connections and business data persistence using Entity Framework Core.
- Complex Business Logic validations.
- Routing and wrapping requests that orchestrate data to and from the AI/LLM microservices.

---

## 2. Tech Stack & Architecture

### High-Level Architecture
The project follows a **Modular Monolith** architecture. Instead of fragmenting early into hard-to-manage microservices, the system groups code into feature-specific business `Modules` (e.g., `Auth`, `Agriculture`) communicating within the same process boundary, backed by a single PostgreSQL database.

### Core Technologies
- **Runtime framework**: `.NET 10.0`
- **Language**: `C# 13`
- **Data Access ORM**: `Entity Framework Core 10.0`
- **Database**: `PostgreSQL` (via `Npgsql`)
- **Authentication**: `ASP.NET Core Identity` & `JWT Bearer`
- **Validation**: `FluentValidation.AspNetCore`
- **API Documentation**: `Swashbuckle / Swagger`
- **Logging**: `Serilog`

---

## 3. Folder Structure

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

---

## 4. System Modules

The core business logic resides under the `Modules/` directory:

1. **`Auth` Module**: Handles secure registration, claims generation, password hashing (ASP.NET Identity), and JWT token minting.
2. **`Users` Module**: Manages farmer and admin profiles, preferences, and multi-tenant scoping if applicable.
3. **`Agriculture` Module**: Wraps AI API agriculture recommendations, storing historical crop data, yields, and farm soil logs.
4. **`Aquaculture` Module**: Manages ponds, water quality sensor mappings, and stores AI diagnostics for fish/shrimp diseases.
5. **`Energy` Module**: Manages solar panel capacities, tracking daily energy bounds and hardware statuses.
6. **`Weather` Module**: Coordinates local weather forecasting schedules, rainfall logs, and localized alerts.
7. **`LLM` Module**: Tracks chat histories and sessions, forwarding prompt instructions securely to the `LLM API`.

---

## 5. Prerequisites

Before running the Agromind Core API, ensure you have the following installed:
- **.NET 10 SDK**: Required to build and run the C# project.
- **PostgreSQL 14+**: The primary relational database.
- **EF Core CLI Tools**: Install globally using:
  ```bash
  dotnet tool install --global dotnet-ef
  ```

---

## 6. Installation & Setup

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

---

## 7. Database & Migrations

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
*(This commands creates the SQL script based on migration diffs and executes them against the connection string specified in `appsettings.json`)*.

---

## 8. Authentication & Authorization

All secure endpoints require a valid JWT token passed in the `Authorization` header as a Bearer token.
- **Claims**: The token packs intrinsic context such as `uid`, `email`, and `roles`.
- **Identity**: Built atop `Microsoft.AspNetCore.Identity.EntityFrameworkCore`, inheriting secure password policies, lockout protections, and role mappings.

To authenticate locally via Swagger:
1. Hit the `/Auth/Login` endpoint to get your token string.
2. Click the **Authorize** lock button in Swagger.
3. Type: `Bearer YOUR_TOKEN` and click Apply.

---

## 9. Integration with Microservices (AI & LLM)

Since `AI API` (Python) handles ML executions, the `Core API` does not run PyTorch directly. Instead, when a user queries `POST /Modules/Aquaculture/Pond/PredictDisease`:
1. **Validation**: Core API ensures the user has ponds registered and the image is valid.
2. **HTTP Proxy/Inter-service Call**: An internal configured `HttpClient` forwards the image bytes to `http://localhost:5005/api/aquaculture/fish-disease-detection/predict`.
3. **Database Sink**: Upon success, Core API saves the newly discovered disease event to the PostgreSQL database for the user's history timeline.
4. **Response**: Responds to the frontend efficiently.

---

## 10. Error Handling & Validation

- **FluentValidation**: Replaces standard DataAnnotations. Look for `Validator` classes paired with DTOs in the `Common/` or `Modules/*/DTOs` folders. Incoming JSON is intercepted and validated cleanly before hitting controllers.
- **Global Exception Middleware**: Found within `Common/`, a custom middleware wraps all generic exceptions (500s) and unauthorized accesses (401/403s), returning a uniform JSON exception format to ensure the frontend never breaks due to unhandled HTML stack traces.

---

## 11. Logging & Monitoring

**Serilog** replaces the default .NET console logger. Configurations span across `appsettings.json` allowing dynamic log leveling.
- **Console Sink**: Highlighted, structured logging in the developer terminal.
- **File Sink**: Asynchronous disk logging targeting the `logs/` directory. Events are rolled daily (e.g., `log-20260517.txt`) capping size to ensure the server disk doesn't overflow.

---

## 12. License & Copyright

**Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University**

Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb

All Rights Reserved. Unauthorized use or reproduction is strictly prohibited unless explicitly granted by the repository license context.
