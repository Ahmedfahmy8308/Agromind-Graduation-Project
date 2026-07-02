# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, File, UploadFile, HTTPException
from typing import Annotated
import tempfile
import os
import logging
from .service import FishDiseaseDetectionService
from .schemas import FishDiseaseDetectionResponse

logger = logging.getLogger(__name__)

router = APIRouter(
    prefix="/api/aquaculture/fish-disease-detection",
    tags=["Aquaculture - Fish Disease Detection"]
)


@router.post("/predict", response_model=FishDiseaseDetectionResponse)
async def predict_fish_disease(image: Annotated[UploadFile, File(...)]):
    """
    Predict fish disease from an uploaded image
    
    - **image**: JPEG, PNG, or WebP image file (recommended size: 224x224)
    
    Returns:
    - Disease prediction with confidence score and top 5 predictions
    """
    try:
        # Validate file type
        if image.content_type not in ["image/jpeg", "image/png", "image/webp"]:
            raise HTTPException(
                status_code=400,
                detail="Invalid file type. Only JPEG, PNG, and WebP images are supported."
            )
        
        # Save uploaded file temporarily
        with tempfile.NamedTemporaryFile(delete=False, suffix=os.path.splitext(image.filename)[1]) as tmp:
            content = await image.read()
            tmp.write(content)
            tmp_path = tmp.name
        
        try:
            # Perform prediction
            prediction = FishDiseaseDetectionService.predict(tmp_path)
            
            return FishDiseaseDetectionResponse(
                success=True,
                data=prediction,
                message="Fish disease detection successful"
            )
        finally:
            # Clean up temporary file
            if os.path.exists(tmp_path):
                os.unlink(tmp_path)
                
    except HTTPException:
        raise
    except Exception as e:
        logger.error(f"Error in fish disease detection: {str(e)}")
        raise HTTPException(
            status_code=500,
            detail=f"Error during prediction: {str(e)}"
        )
