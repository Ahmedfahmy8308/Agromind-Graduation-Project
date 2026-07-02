# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field
from typing import Dict


class WaterQualityInput(BaseModel):
    model_config = {
        "json_schema_extra": {
            "example": {
                "temperature": 30.42,
                "turbidity": 26.67,
                "dissolved_oxygen": 5.7282,
                "bod": 5.0639,
                "co2": 8.238,
                "ph": 6.29,
                "alkalinity": 160.4906,
                "hardness": 22.373,
                "calcium": 19.0542,
                "ammonia": 0.0373,
                "nitrite": 1.3048,
                "phosphorus": 0.0129,
                "h2s": 0.0014,
                "plankton": 2362.0
            }
        }
    }

    temperature: float = Field(..., description="Water temperature (C)", example=30.42)
    turbidity: float = Field(..., description="Water turbidity", example=26.67)
    dissolved_oxygen: float = Field(..., description="Dissolved oxygen (mg/L)", example=5.7282)
    bod: float = Field(..., description="Biochemical oxygen demand (mg/L)", example=5.0639)
    co2: float = Field(..., description="Carbon dioxide level (mg/L)", example=8.238)
    ph: float = Field(..., description="pH level", example=6.29)
    alkalinity: float = Field(..., description="Alkalinity (mg/L)", example=160.4906)
    hardness: float = Field(..., description="Hardness (mg/L)", example=22.373)
    calcium: float = Field(..., description="Calcium (mg/L)", example=19.0542)
    ammonia: float = Field(..., description="Ammonia (mg/L)", example=0.0373)
    nitrite: float = Field(..., description="Nitrite (mg/L)", example=1.3048)
    phosphorus: float = Field(..., description="Phosphorus (mg/L)", example=0.0129)
    h2s: float = Field(..., description="Hydrogen sulfide (mg/L)", example=0.0014)
    plankton: float = Field(..., description="Plankton count (No. L-1)", example=2362.0)


class QualityPredictionResult(BaseModel):
    predicted_quality: str
    quality_level: int
    confidence: float
    probabilities: Dict[str, float]


class WaterQualityPredictionResponse(BaseModel):
    success: bool
    data: QualityPredictionResult
    message: str = "Water quality prediction successful"
