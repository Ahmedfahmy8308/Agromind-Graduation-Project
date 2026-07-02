# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field


class CropYieldRequest(BaseModel):
    model_config = {
        "json_schema_extra": {
            "example": {
                "area": "India",
                "item": "Rice, paddy",
                "year": 2013,
                "avg_rainfall": 1083.0,
                "pesticides": 36187.0,
                "avg_temperature": 23.49,
            }
        }
    }

    area: str = Field(..., description="Country or region name")
    item: str = Field(..., description="Crop type name")
    year: int = Field(..., description="Year of prediction")
    avg_rainfall: float = Field(..., description="Average rainfall per year (mm)")
    pesticides: float = Field(..., description="Pesticides usage (tonnes)")
    avg_temperature: float = Field(..., description="Average temperature (°C)")


class CropYieldResponse(BaseModel):
    predicted_yield: float
    unit: str
    area: str
    crop: str
    year: int
