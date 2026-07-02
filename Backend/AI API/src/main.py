# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import FastAPI, Depends
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse
from fastapi.security import APIKeyHeader

from src.core.config import settings

api_key_header = APIKeyHeader(name="x-api-key", auto_error=False)

# Aquaculture
from src.modules.aquaculture.fish_type_detection.routes import router as fish_type_router
from src.modules.aquaculture.fish_disease_detection.routes import router as fish_disease_router
from src.modules.aquaculture.fish_growth_prediction.routes import router as fish_growth_router
from src.modules.aquaculture.shrimp_disease_detection.routes import router as shrimp_disease_router
from src.modules.aquaculture.water_quality_prediction.routes import router as water_quality_router
from src.modules.aquaculture.fish_stock_elimination.routes import router as fish_stock_router
from src.modules.aquaculture.shrimp_stock_elimination.routes import router as shrimp_stock_router

# Agriculture
from src.modules.agriculture.crop_disease_detection.routes import router as crop_disease_router
from src.modules.agriculture.crop_recommendation.routes import router as crop_recommendation_router
from src.modules.agriculture.crop_yield_prediction.routes import router as crop_yield_router
from src.modules.agriculture.fertilizer_optimization.routes import router as fertilizer_router
from src.modules.agriculture.fruit_ripeness_prediction.routes import router as fruit_ripeness_router
from src.modules.agriculture.fruit_type_prediction.routes import router as fruit_type_router
from src.modules.agriculture.irrigation_management.routes import router as irrigation_router

# Weather
from src.modules.weather.drought_risk_prediction.routes import router as drought_risk_router
from src.modules.weather.flood_probability_prediction.routes import router as flood_probability_router
from src.modules.weather.rainfall_intensity_prediction.routes import router as rainfall_intensity_router
from src.modules.weather.short_term_weather_prediction.routes import router as short_term_weather_router

# Energy
from src.modules.energy.energy_consumption.routes import router as energy_consumption_router
from src.modules.energy.solar_power_forecast.routes import router as solar_power_router


import os

def create_app() -> FastAPI:
    app = FastAPI(
        title=settings.APP_NAME,
        version=settings.APP_VERSION,
        description="AI Intelligence Backend — ML/DL model inference for Aquaculture, Agriculture, Weather & Energy",
        docs_url="/docs",
        redoc_url="/redoc",
        dependencies=[Depends(api_key_header)],
        root_path=os.getenv("ROOT_PATH", ""),
    )

    # CORS
    app.add_middleware(
        CORSMiddleware,
        allow_origins=settings.ALLOWED_ORIGINS,
        allow_credentials=True,
        allow_methods=["*"],
        allow_headers=["*"],
    )

    @app.middleware("http")
    async def verify_api_key(request, call_next):
        public_paths = {"/health", "/docs", "/redoc", "/openapi.json"}
        path = request.url.path
        root_path = request.scope.get("root_path", "")
        if root_path and path.startswith(root_path):
            path = path[len(root_path):]

        if path in public_paths:
            return await call_next(request)

        incoming_key = request.headers.get("x-api-key")
        if not incoming_key or incoming_key != settings.AI_API_KEY:
            return JSONResponse(
                status_code=401,
                content={"detail": "Invalid or missing API key."},
            )

        return await call_next(request)

    # Aquaculture
    app.include_router(fish_type_router)
    app.include_router(fish_disease_router)
    app.include_router(fish_growth_router)
    app.include_router(shrimp_disease_router)
    app.include_router(water_quality_router)
    app.include_router(fish_stock_router)
    app.include_router(shrimp_stock_router)

    # Agriculture
    app.include_router(
        crop_disease_router,
        prefix="/api/agriculture/crop-disease",
        tags=["Agriculture - Crop Disease Detection"],
    )
    app.include_router(
        crop_recommendation_router,
        prefix="/api/agriculture/crop-recommendation",
        tags=["Agriculture - Crop Recommendation"],
    )
    app.include_router(
        crop_yield_router,
        prefix="/api/agriculture/crop-yield",
        tags=["Agriculture - Crop Yield Prediction"],
    )
    app.include_router(
        fertilizer_router,
        prefix="/api/agriculture/fertilizer",
        tags=["Agriculture - Fertilizer Optimization"],
    )
    app.include_router(
        fruit_ripeness_router,
        prefix="/api/agriculture/fruit-ripeness",
        tags=["Agriculture - Fruit Ripeness Prediction"],
    )
    app.include_router(
        fruit_type_router,
        prefix="/api/agriculture/fruit-type",
        tags=["Agriculture - Fruit Type Prediction"],
    )
    app.include_router(
        irrigation_router,
        prefix="/api/agriculture/irrigation",
        tags=["Agriculture - Irrigation Management"],
    )

    # Weather
    app.include_router(drought_risk_router)
    app.include_router(flood_probability_router)
    app.include_router(rainfall_intensity_router)
    app.include_router(short_term_weather_router)

    # Energy
    app.include_router(
        energy_consumption_router,
        prefix="/api/energy/energy-consumption",
        tags=["Energy - Energy Consumption Forecast"],
    )
    app.include_router(
        solar_power_router,
        prefix="/api/energy/solar-power",
        tags=["Energy - Solar Power Forecast"],
    )

    @app.get("/health", tags=["Health"])
    async def health_check():
        return {"status": "healthy", "service": settings.APP_NAME}

    return app
