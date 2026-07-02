# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter

from src.modules.agriculture.crop_recommendation.schemas import (
    CropRecommendationRequest,
    CropRecommendationResponse,
)
from src.modules.agriculture.crop_recommendation.service import predict

router = APIRouter()


@router.post("/", response_model=CropRecommendationResponse)
async def recommend_crop(body: CropRecommendationRequest):
    """Recommend the best crop based on soil nutrients and environmental conditions."""
    return await predict(
        temperature=body.temperature,
        humidity=body.humidity,
        ph=body.ph, rainfall=body.rainfall,
    )
