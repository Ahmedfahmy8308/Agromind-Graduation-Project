# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field


class IrrigationRequest(BaseModel):
    model_config = {
        "json_schema_extra": {
            "example": {
                "nitrogen": 90,
                "phosphorus": 42,
                "potassium": 43,
                "temperature": 20.87,
                "humidity": 82.0,
                "ph": 6.5,
                "rainfall": 202.93,
                "crop": "rice"
            }
        }
    }

    nitrogen: float = Field(..., description="Nitrogen (N) level in soil")
    phosphorus: float = Field(..., description="Phosphorus (P) level in soil")
    potassium: float = Field(..., description="Potassium (K) level in soil")
    temperature: float = Field(..., description="Temperature in Celsius")
    humidity: float = Field(..., description="Relative humidity (%)")
    ph: float = Field(..., description="Soil pH value")
    rainfall: float = Field(..., description="Rainfall in millimeters")
    crop: str = Field(..., description="Crop type (e.g., rice, wheat, maize)")


class IrrigationResponse(BaseModel):
    recommended_irrigation: str
    confidence: float
    all_recommendations: dict[str, float]


class SupportedCropsResponse(BaseModel):
    crops: list[str]
