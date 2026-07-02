# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from __future__ import annotations

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.openapi.utils import get_openapi

from app.core.config import settings
from app.core.security import ApiKeyMiddleware
from app.modules.agriculture.routes import router as agriculture_router
from app.modules.aquaculture.routes import router as aquaculture_router
from app.modules.chat.routes import router as chat_router
from app.modules.energy.routes import router as energy_router
from app.modules.weather.routes import router as weather_router

import os

app = FastAPI(
    title=settings.APP_NAME,
    version=settings.APP_VERSION,
    description="Lightweight Ollama-backed API for agriculture, aquaculture, weather, energy, and chat.",
    docs_url="/docs",
    redoc_url="/redoc",
    root_path=os.getenv("ROOT_PATH", ""),
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.ALLOWED_ORIGINS,
    allow_credentials=True,
    allow_methods=["GET", "POST", "OPTIONS"],
    allow_headers=["*"],
)
app.add_middleware(ApiKeyMiddleware)

app.include_router(agriculture_router, prefix="/api/agriculture", tags=["Agriculture"])
app.include_router(aquaculture_router, prefix="/api/aquaculture", tags=["Aquaculture"])
app.include_router(weather_router, prefix="/api/weather", tags=["Weather"])
app.include_router(energy_router, prefix="/api/energy", tags=["Energy"])
app.include_router(chat_router, prefix="/api/chat", tags=["Chat"])


def custom_openapi():
    if app.openapi_schema:
        return app.openapi_schema

    openapi_schema = get_openapi(
        title=settings.APP_NAME,
        version=settings.APP_VERSION,
        description="Lightweight Ollama-backed API for agriculture, aquaculture, weather, energy, and chat.",
        routes=app.routes,
    )

    openapi_schema.setdefault("components", {}).setdefault("securitySchemes", {})["ApiKeyAuth"] = {
        "type": "apiKey",
        "in": "header",
        "name": "X-API-Key",
        "description": "Paste the Agromind API key here.",
    }
    openapi_schema["security"] = [{"ApiKeyAuth": []}]

    app.openapi_schema = openapi_schema
    return app.openapi_schema


app.openapi = custom_openapi


@app.get("/health", tags=["Health"])
async def health() -> dict[str, str]:
    return {
        "status": "healthy",
        "service": settings.APP_NAME,
        "model_path": settings.OLLAMA_MODEL,
        "port": str(settings.PORT),
    }