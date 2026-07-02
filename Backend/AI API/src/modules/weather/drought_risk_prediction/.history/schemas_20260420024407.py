# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field, model_validator
from typing import Optional


class DroughtRiskInput(BaseModel):

    model_config = {
        "json_schema_extra": {
            "example": {
                "rh2m": 60.0,
                "t2m_max": 30.0,
                "t2m_min": 15.0,
                "ws2m": 3.0,
                "t2m": 22.0,
                "allsky_sfc_sw_dwn": 200.0,
                "prectotcorr": 0.5,
                "latitude": -21.75,
                "longitude": 151.25,
                "month": 7
            }
        }
    }

    rh2m: float = Field(..., ge=0, le=100)
    t2m_max: float = Field(..., ge=-80, le=70)
    t2m_min: float = Field(..., ge=-80, le=70)
    t2m: float = Field(..., ge=-80, le=70)

    ws2m: float = Field(..., ge=0, le=100)
    allsky_sfc_sw_dwn: float = Field(..., ge=0, le=1500)
    prectotcorr: float = Field(..., ge=0, le=500)

    latitude: float = Field(..., ge=-90, le=90)
    longitude: float = Field(..., ge=-180, le=180)
    month: int = Field(..., ge=1, le=12)

    @model_validator(mode="after")
    def check_temp_logic(self):
        if self.t2m_min > self.t2m_max:
            raise ValueError("t2m_min cannot be greater than t2m_max")
        return self


class DroughtRiskResult(BaseModel):
    drought_risk: float
    drought_probability: float
    risk_level: str


class DroughtRiskPredictionResponse(BaseModel):
    success: bool
    data: Optional[DroughtRiskResult]
    message: str
