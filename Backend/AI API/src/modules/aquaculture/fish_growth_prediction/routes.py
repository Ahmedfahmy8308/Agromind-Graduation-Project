# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, HTTPException
from typing import Annotated
import logging
from .service import FishGrowthPredictionService
from .schemas import FishGrowthPredictionResponse, FishMeasurements

logger = logging.getLogger(__name__)

router = APIRouter(
    prefix="/api/aquaculture/fish-growth-prediction",
    tags=["Aquaculture - Fish Growth Prediction"]
)


@router.post("/predict", response_model=FishGrowthPredictionResponse)
async def predict_fish_growth(measurements: FishMeasurements):
    """
    Predict fish weight from physical measurements
    
    **Input Parameters (in cm):**
    - length1: First length measurement (body length)
    - length2: Second length measurement (head to dorsal fin)
    - length3: Third length measurement (head to end of tail fin)
    - height: Maximum body height
    - width: Maximum body width
    
    **Returns:**
    - Predicted weight in grams with confidence interval
    """
    try:
        # Convert to dictionary
        measurement_dict = {
            "length1": measurements.length1,
            "length2": measurements.length2,
            "length3": measurements.length3,
            "height": measurements.height,
            "width": measurements.width,
            "species": measurements.species,
        }
        
        # Perform prediction
        prediction = FishGrowthPredictionService.predict(measurement_dict)
        
        return FishGrowthPredictionResponse(
            success=True,
            data=prediction,
            message="Fish growth prediction successful"
        )
                
    except Exception as e:
        logger.error(f"Error in fish growth prediction: {str(e)}")
        raise HTTPException(
            status_code=500,
            detail=f"Error during prediction: {str(e)}"
        )
