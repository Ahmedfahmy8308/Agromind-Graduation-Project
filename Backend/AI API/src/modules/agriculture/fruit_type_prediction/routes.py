# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, UploadFile, File, HTTPException

from src.modules.agriculture.fruit_type_prediction.schemas import FruitTypeResponse
from src.modules.agriculture.fruit_type_prediction.service import predict

router = APIRouter()

ALLOWED_TYPES = {"image/jpeg", "image/png", "image/webp"}


@router.post("/", response_model=FruitTypeResponse)
async def predict_fruit_type(file: UploadFile = File(...)):
    """Upload a fruit image and get fruit type classification from 131 fruit classes."""
    if file.content_type not in ALLOWED_TYPES:
        raise HTTPException(status_code=400, detail=f"Invalid file type: {file.content_type}. Allowed: {ALLOWED_TYPES}")
    image_bytes = await file.read()
    return await predict(image_bytes)
