# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter

from src.modules.agriculture.fertilizer_optimization.schemas import (
    FertilizerRequest,
    FertilizerResponse,
)
from src.modules.agriculture.fertilizer_optimization.service import predict

router = APIRouter()


@router.post("/", response_model=FertilizerResponse)
async def recommend_fertilizer(body: FertilizerRequest):
    """Recommend optimal fertilizer based on soil and crop conditions."""
    return await predict(
        soil_type=body.soil_type, soil_ph=body.soil_ph,
        soil_moisture=body.soil_moisture, organic_carbon=body.organic_carbon,
        nitrogen=body.nitrogen, phosphorus=body.phosphorus,
        potassium=body.potassium, crop_type=body.crop_type,
        crop_growth_stage=body.crop_growth_stage,
    )
