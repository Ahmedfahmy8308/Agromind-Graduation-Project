# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field


class CropRecommendationRequest(BaseModel):
    model_config = {
        "json_schema_extra": {
            "example": {
                "temperature": 26.14,
                "humidity": 93.28,
                "ph": 6.07,
                "rainfall": 195.41,
            }
        }
    }

    temperature: float = Field(..., description="Temperature in Celsius")
    humidity: float = Field(..., description="Relative humidity (%)")
    ph: float = Field(..., description="Soil pH value")
    rainfall: float = Field(..., description="Rainfall in millimeters")


class CropRecommendationResponse(BaseModel):
    recommended_crop: str
    confidence: float
    top_recommendations: dict[str, float]
