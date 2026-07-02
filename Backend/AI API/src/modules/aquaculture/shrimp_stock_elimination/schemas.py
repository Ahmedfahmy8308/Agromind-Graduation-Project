# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel
from typing import Dict, Any, List

class ShrimpStockEliminationData(BaseModel):
    count: int
    detections: List[Dict[str, Any]]

class ShrimpStockEliminationResponse(BaseModel):
    success: bool
    data: ShrimpStockEliminationData
    message: str
