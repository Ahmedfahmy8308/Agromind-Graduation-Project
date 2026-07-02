# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field


class FertilizerRequest(BaseModel):
    model_config = {
        "json_schema_extra": {
            "example": {
                "soil_type": 2,
                "soil_ph": 6.5,
                "soil_moisture": 42.0,
                "organic_carbon": 1.8,
                "nitrogen": 45,
                "phosphorus": 30,
                "potassium": 25,
                "crop_type": 9,
                "crop_growth_stage": 7,
            }
        }
    }

    soil_type: float = Field(..., description="Soil type (encoded)")
    soil_ph: float = Field(..., description="Soil pH value")
    soil_moisture: float = Field(..., description="Soil moisture level")
    organic_carbon: float = Field(..., description="Organic carbon content")
    nitrogen: float = Field(..., description="Nitrogen level in soil")
    phosphorus: float = Field(..., description="Phosphorus level in soil")
    potassium: float = Field(..., description="Potassium level in soil")
    crop_type: float = Field(..., description="Crop type (encoded)")
    crop_growth_stage: float = Field(..., description="Crop growth stage (encoded)")


class FertilizerResponse(BaseModel):
    recommended_fertilizer: str
    confidence: float
    top_recommendations: dict[str, float]
