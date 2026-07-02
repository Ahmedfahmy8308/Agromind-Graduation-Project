# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field


class DroughtRiskInput(BaseModel):

    rh2m: float = Field(..., ge=0, le=100)
    t2m_max: float = Field(..., ge=-80, le=70)
    t2m_min: float = Field(..., ge=-80, le=70)
    t2m: float = Field(..., ge=-80, le=70)

    ws2m: float = Field(..., ge=0, le=100)
    allsky_sfc_sw_dwn: float = Field(..., ge=0, le=1500)
    prectotcorr: float = Field(..., ge=0, le=500)

    spei: float = Field(..., ge=-5, le=5)

    latitude: float = Field(..., ge=-90, le=90)
    longitude: float = Field(..., ge=-180, le=180)
    month: int = Field(..., ge=1, le=12)


class DroughtRiskResult(BaseModel):
    from pydantic import BaseModel, Field


class DroughtRiskInput(BaseModel):

    rh2m: float = Field(..., ge=0, le=100)
    t2m_max: float = Field(..., ge=-80, le=70)
    t2m_min: float = Field(..., ge=-80, le=70)
    t2m: float = Field(..., ge=-80, le=70)

    ws2m: float = Field(..., ge=0, le=100)
    allsky_sfc_sw_dwn: float = Field(..., ge=0, le=1500)
    prectotcorr: float = Field(..., ge=0, le=500)

    spei: float = Field(..., ge=-7, le=5)

    latitude: float = Field(..., ge=-90, le=90)
    longitude: float = Field(..., ge=-180, le=180)
    month: int = Field(..., ge=1, le=12)


class DroughtRiskResult(BaseModel):
    drought_risk: str
    probability: float
    confidence: float


class DroughtRiskPredictionResponse(BaseModel):
    success: bool
    data: DroughtRiskResult
    message: str
drought_risk: str  # 🔥 now string label instead of 0/1
    drought_probability: float
    risk_level: str


class DroughtRiskPredictionResponse(BaseModel):
    success: bool
    data: DroughtRiskResult
    message: str
