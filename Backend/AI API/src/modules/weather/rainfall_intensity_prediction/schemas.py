# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field
from typing import Optional, Dict


class RainfallInput(BaseModel):
    model_config = {
        "json_schema_extra": {
            "example": {
                "year": 2016,
                "month": 10,
                "day": 1,
                "temperature": 15.45,
                "relative_humidity": 78.81,
                "specific_humidity": 15.56
            }
        }
    }

    year: int = Field(..., example=2016)
    month: int = Field(..., example=10)
    day: int = Field(..., example=1)
    temperature: float = Field(..., example=15.45)
    relative_humidity: float = Field(..., example=78.81)
    specific_humidity: float = Field(..., example=15.56)


class RainfallIntensityResult(BaseModel):
    predicted_precipitation: float
    precipitation_unit: str = "mm"
    intensity_level: str
    confidence_interval: Optional[Dict[str, float]] = None


class RainfallIntensityPredictionResponse(BaseModel):
    success: bool
    data: RainfallIntensityResult
    message: str = "Rainfall intensity prediction successful"
