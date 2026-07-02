# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, File, UploadFile, HTTPException
from typing import Annotated
import tempfile
import os
import logging
from .service import ShrimpDiseaseDetectionService
from .schemas import ShrimpDiseaseDetectionResponse

logger = logging.getLogger(__name__)

router = APIRouter(
    prefix="/api/aquaculture/shrimp-disease-detection",
    tags=["Aquaculture - Shrimp Disease Detection"]
)


@router.post("/predict", response_model=ShrimpDiseaseDetectionResponse)
async def predict_shrimp_disease(image: Annotated[UploadFile, File(...)]):
    """
    Predict shrimp disease from an uploaded image
    
    - **image**: JPEG, PNG, or WebP image file (recommended size: 224x224)
    
    Returns:
    - Disease prediction with confidence score and top predictions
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
            prediction = ShrimpDiseaseDetectionService.predict(tmp_path)
            
            return ShrimpDiseaseDetectionResponse(
                success=True,
                data=prediction,
                message="Shrimp disease detection successful"
            )
        finally:
            # Clean up temporary file
            if os.path.exists(tmp_path):
                os.unlink(tmp_path)
                
    except HTTPException:
        raise
    except Exception as e:
        logger.error(f"Error in shrimp disease detection: {str(e)}")
        raise HTTPException(
            status_code=500,
            detail=f"Error during prediction: {str(e)}"
        )
