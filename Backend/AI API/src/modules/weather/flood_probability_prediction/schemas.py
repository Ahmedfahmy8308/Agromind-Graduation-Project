# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field
from typing import Dict


class FloodProbabilityInput(BaseModel):
    model_config = {
        "json_schema_extra": {
            "example": {
                "monsoon_intensity": 4,
                "topography_drainage": 6,
                "river_management": 3,
                "deforestation": 5,
                "urbanization": 6,
                "climate_change": 7,
                "dams_quality": 8,
                "siltation": 7,
                "agricultural_practices": 8,
                "encroachments": 4,
                "ineffective_disaster_preparedness": 8,
                "drainage_systems": 5,
                "coastal_vulnerability": 7,
                "landslides": 5,
                "watersheds": 6,
                "deteriorating_infrastructure": 3,
                "population_score": 6,
                "wetland_loss": 4,
                "inadequate_planning": 4,
                "political_factors": 5,
                "aspect_ratio": 0.95
            }
        }
    }

    monsoon_intensity: float = Field(..., description="Monsoon intensity level", example=4)
    topography_drainage: float = Field(..., example=6)
    river_management: float = Field(..., example=3)
    deforestation: float = Field(..., example=5)
    urbanization: float = Field(..., example=6)
    climate_change: float = Field(..., example=7)
    dams_quality: float = Field(..., example=8)
    siltation: float = Field(..., example=7)
    agricultural_practices: float = Field(..., example=8)
    encroachments: float = Field(..., example=4)
    ineffective_disaster_preparedness: float = Field(..., example=8)
    drainage_systems: float = Field(..., example=5)
    coastal_vulnerability: float = Field(..., example=7)
    landslides: float = Field(..., example=5)
    watersheds: float = Field(..., example=6)
    deteriorating_infrastructure: float = Field(..., example=3)
    population_score: float = Field(..., example=6)
    wetland_loss: float = Field(..., example=4)
    inadequate_planning: float = Field(..., example=4)
    political_factors: float = Field(..., example=5)
    aspect_ratio: float = Field(..., description="River basin aspect ratio", example=0.95)


class FloodProbabilityResult(BaseModel):
    flood_probability: float
    flood_risk_level: str
    risk_factors: Dict[str, str]


class FloodProbabilityPredictionResponse(BaseModel):
    success: bool
    data: FloodProbabilityResult
    message: str = "Flood probability prediction successful"
