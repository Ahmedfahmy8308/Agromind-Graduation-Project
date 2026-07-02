# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field
from typing import Dict


class DroughtRiskInput(BaseModel):

    rh2m: float
    t2m_max: float
    t2m_min: float
    t2m: float
    ws2m: float
    allsky_sfc_sw_dwn: float
    prectotcorr: float
    spei: float
    latitude: float
    longitude: float
    month: int


class DroughtRiskResult(BaseModel):
    drought_risk: str
    confidence: float
    probabilities: Dict[str, float]


class DroughtRiskPredictionResponse(BaseModel):
    success: bool
    data: DroughtRiskResult
    message: str
