# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, File, UploadFile, HTTPException
from typing import Annotated
import tempfile
import os
import logging
from .service import ShrimpStockEliminationService
from .schemas import ShrimpStockEliminationResponse

logger = logging.getLogger(__name__)

router = APIRouter(
    prefix="/api/aquaculture/shrimp-stock-elimination",
    tags=["Aquaculture - Shrimp Stock Elimination"]
)

@router.post("/predict", response_model=ShrimpStockEliminationResponse)
async def predict_shrimp_stock(image: Annotated[UploadFile, File(...)]):
    try:
        if image.content_type not in ["image/jpeg", "image/png", "image/webp"]:
            raise HTTPException(status_code=400, detail="Invalid file type.")
        
        with tempfile.NamedTemporaryFile(delete=False, suffix=os.path.splitext(image.filename)[1]) as tmp:
            content = await image.read()
            tmp.write(content)
            tmp_path = tmp.name
        
        try:
            prediction = ShrimpStockEliminationService.predict(tmp_path)
            return ShrimpStockEliminationResponse(
                success=True,
                data=prediction,
                message="Shrimp stock elimination detection successful"
            )
        finally:
            if os.path.exists(tmp_path):
                os.unlink(tmp_path)
    except HTTPException:
        raise
    except Exception as e:
        logger.error(f"Error: {str(e)}")
        raise HTTPException(status_code=500, detail=str(e))
