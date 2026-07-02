# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel
from typing import Dict


class DiseasePredictionResult(BaseModel):
    predicted_disease: str
    confidence: float
    top_predictions: Dict[str, float]


class FishDiseaseDetectionResponse(BaseModel):
    success: bool
    data: DiseasePredictionResult
    message: str = "Fish disease detection successful"
