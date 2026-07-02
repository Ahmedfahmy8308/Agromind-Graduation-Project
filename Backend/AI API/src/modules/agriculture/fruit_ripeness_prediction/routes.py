# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, UploadFile, File, HTTPException

from src.modules.agriculture.fruit_ripeness_prediction.schemas import FruitRipenessResponse
from src.modules.agriculture.fruit_ripeness_prediction.service import predict

router = APIRouter()

ALLOWED_TYPES = {"image/jpeg", "image/png", "image/webp"}


@router.post("/", response_model=FruitRipenessResponse)
async def predict_fruit_ripeness(file: UploadFile = File(...)):
    """Upload a fruit image and get ripeness classification (Ripe, Rotten, or Unripe)."""
    if file.content_type not in ALLOWED_TYPES:
        raise HTTPException(status_code=400, detail=f"Invalid file type: {file.content_type}. Allowed: {ALLOWED_TYPES}")
    image_bytes = await file.read()
    return await predict(image_bytes)
