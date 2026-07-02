# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field, model_validator
from typing import Optional


class DroughtRiskInput(BaseModel):
    """
    Strong validation schema for drought prediction input
    """

    model_config = {
        "json_schema_extra": {
            "example": {
                "rh2m": 59.6,
                "t2m_max": 28.0,
                "t2m_min": 14.6,
                "ws2m": 3.2,
                "t2m": 20.8,
                "allsky_sfc_sw_dwn": 200.0,
                "prectotcorr": 0.5,
                "latitude": -21.75,
                "longitude": 151.25,
                "month": 7
            }
        }
    }

    # =========================
    # METEOROLOGICAL FEATURES
    # =========================
    rh2m: float = Field(..., ge=0, le=100, description="Relative humidity (%)")
    
    t2m_max: float = Field(..., ge=-80, le=70, description="Max temperature (°C)")
    t2m_min: float = Field(..., ge=-80, le=70, description="Min temperature (°C)")
    t2m: float = Field(..., ge=-80, le=70, description="Mean temperature (°C)")
    
    ws2m: float = Field(..., ge=0, le=100, description="Wind speed (m/s)")
    
    allsky_sfc_sw_dwn: float = Field(
        ..., ge=0, le=1500,
        description="Solar radiation (W/m²)"
    )
    
    prectotcorr: float = Field(
        ..., ge=0, le=500,
        description="Precipitation (mm)"
    )

    # =========================
    # GEOGRAPHIC FEATURES
    # =========================
    latitude: float = Field(..., ge=-90, le=90)
    longitude: float = Field(..., ge=-180, le=180)

    month: int = Field(..., ge=1, le=12)

    # =========================
    # CROSS-FIELD VALIDATION
    # =========================
    @model_validator(mode="after")
    def validate_temperatures(self):
        if self.t2m_min > self.t2m_max:
            raise ValueError("t2m_min cannot be greater than t2m_max")

        if not (self.t2m_min <= self.t2m <= self.t2m_max):
            raise ValueError("t2m must be between t2m_min and t2m_max")

        return self


# =========================
# RESPONSE MODELS
# =========================
class DroughtRiskResult(BaseModel):
    drought_risk: float = Field(..., ge=0, le=1)
    drought_probability: float = Field(..., ge=0, le=1)
    risk_level: str


class DroughtRiskPredictionResponse(BaseModel):
    success: bool
    data: Optional[DroughtRiskResult] = None
    message: str
