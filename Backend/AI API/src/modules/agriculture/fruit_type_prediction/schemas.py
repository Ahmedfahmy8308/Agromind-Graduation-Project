# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel


class FruitTypeResponse(BaseModel):
    predicted_fruit: str
    confidence: float
    top_predictions: dict[str, float]
