# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, HTTPException

from src.modules.agriculture.irrigation_management.schemas import (
    IrrigationRequest,
    IrrigationResponse,
    SupportedCropsResponse,
)
from src.modules.agriculture.irrigation_management.service import predict, get_supported_crops

router = APIRouter()


@router.post("/", response_model=IrrigationResponse)
async def recommend_irrigation(body: IrrigationRequest):
    """Recommend the best irrigation method based on soil nutrients, climate, and crop type."""
    try:
        return await predict(
            nitrogen=body.nitrogen,
            phosphorus=body.phosphorus,
            potassium=body.potassium,
            temperature=body.temperature,
            humidity=body.humidity,
            ph=body.ph,
            rainfall=body.rainfall,
            crop=body.crop,
        )
    except ValueError as e:
        raise HTTPException(status_code=400, detail=str(e))


@router.get("/crops", response_model=SupportedCropsResponse)
async def list_supported_crops():
    """Get list of all supported crop types for irrigation recommendation."""
    return {"crops": get_supported_crops()}
