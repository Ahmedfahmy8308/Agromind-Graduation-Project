# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, HTTPException
from .schemas import (
    DroughtRiskInput,
    DroughtRiskPredictionResponse,
    DroughtRiskResult
)
from .service import DroughtRiskPredictionService
import logging

router = APIRouter(
    prefix="/api/weather/drought-risk-prediction",
    tags=["Weather - Drought Risk Prediction"]
)

logger = logging.getLogger(__name__)


@router.post("/predict", response_model=DroughtRiskPredictionResponse)
async def predict(payload: DroughtRiskInput):

    try:
        result = DroughtRiskPredictionService.predict(payload.dict())

        return DroughtRiskPredictionResponse(
            success=True,
            data=DroughtRiskResult(**result),
            message="Prediction successful"
        )

    except Exception as e:
        logger.error(f"Prediction error: {e}")
        raise HTTPException(status_code=500, detail=str(e))
