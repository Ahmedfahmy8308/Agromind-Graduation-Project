# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, UploadFile, File, HTTPException

from src.modules.agriculture.crop_disease_detection.schemas import CropDiseaseResponse
from src.modules.agriculture.crop_disease_detection.service import predict

router = APIRouter()

ALLOWED_TYPES = {"image/jpeg", "image/png", "image/webp"}


@router.post("/", response_model=CropDiseaseResponse)
async def detect_crop_disease(file: UploadFile = File(...)):
    """Upload a crop image and get disease classification."""
    if file.content_type not in ALLOWED_TYPES:
        raise HTTPException(status_code=400, detail=f"Invalid file type: {file.content_type}. Allowed: {ALLOWED_TYPES}")
    image_bytes = await file.read()
    return await predict(image_bytes)
