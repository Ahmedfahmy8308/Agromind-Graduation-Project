# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, HTTPException
from .schemas import SolarPowerRequest, SolarPowerResponse
from .service import predict, FEATURE_NAMES

router = APIRouter()


@router.post("/", response_model=SolarPowerResponse)
async def forecast_solar_power(req: SolarPowerRequest):
    for i, row in enumerate(req.sequence):
        if len(row) != len(FEATURE_NAMES):
            raise HTTPException(
                status_code=422,
                detail=f"Row {i} has {len(row)} values; expected {len(FEATURE_NAMES)}",
            )
    result = await predict(req.sequence)
    return result


@router.get("/features")
async def get_features():
    return {"features": FEATURE_NAMES, "sequence_length": 24}
