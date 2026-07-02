# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field
from typing import Optional, Dict


class FishMeasurements(BaseModel):
    model_config = {
        "json_schema_extra": {
            "example": {
                "length1": 25.5,
                "length2": 27.8,
                "length3": 30.1,
                "height": 8.2,
                "width": 4.1,
                "species": "Bream"
            }
        }
    }

    length1: float = Field(..., description="First fish length measurement (cm)", example=25.5)
    length2: float = Field(..., description="Second fish length measurement (cm)", example=27.8)
    length3: float = Field(..., description="Third fish length measurement (cm)", example=30.1)
    height: float = Field(..., description="Fish height (cm)", example=8.2)
    width: float = Field(..., description="Fish width (cm)", example=4.1)
    species: Optional[str] = Field(
        None,
        description="Optional fish species label used by the trained model (e.g., Bream, Roach, Pike).",
        example="Bream"
    )


class GrowthPredictionResult(BaseModel):
    predicted_weight: float
    weight_unit: str = "grams"
    confidence_interval: Optional[Dict[str, float]] = None


class FishGrowthPredictionResponse(BaseModel):
    success: bool
    data: GrowthPredictionResult
    message: str = "Fish growth prediction successful"
