# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter

from src.modules.agriculture.crop_yield_prediction.schemas import (
    CropYieldRequest,
    CropYieldResponse,
)
from src.modules.agriculture.crop_yield_prediction.service import (
    predict,
    get_supported_areas,
    get_supported_crops,
)

router = APIRouter()


@router.post("/", response_model=CropYieldResponse)
async def predict_crop_yield(body: CropYieldRequest):
    """Predict crop yield based on area, crop type, and environmental conditions."""
    return await predict(
        area=body.area, item=body.item, year=body.year,
        avg_rainfall=body.avg_rainfall, pesticides=body.pesticides,
        avg_temperature=body.avg_temperature,
    )


@router.get("/areas")
async def list_areas():
    """Return supported area/country names."""
    areas = get_supported_areas()
    return {"areas": areas, "count": len(areas)}


@router.get("/crops")
async def list_crops():
    """Return supported crop types."""
    crops = get_supported_crops()
    return {"crops": crops, "count": len(crops)}
