# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, HTTPException
import logging
from .service import RainfallIntensityPredictionService
from .schemas import RainfallIntensityPredictionResponse, RainfallInput

logger = logging.getLogger(__name__)

router = APIRouter(
    prefix="/api/weather/rainfall-intensity-prediction",
    tags=["Weather - Rainfall Intensity Prediction"]
)


@router.post("/predict", response_model=RainfallIntensityPredictionResponse)
async def predict_rainfall_intensity(rainfall_data: RainfallInput):
    """
    Predict rainfall intensity from weather parameters
    
    **Input Parameters:**
    - year: Year of prediction
    - month: Month (1-12)
    - day: Day of month (1-31)
    - temperature: Temperature (°C)
    - relative_humidity: Relative humidity (%)
    - specific_humidity: Specific humidity (g/kg)
    
    **Returns:**
    - Predicted precipitation amount in mm with intensity classification and confidence interval
    """
    try:
        # Convert input to dictionary
        data_dict = {
            "year": rainfall_data.year,
            "month": rainfall_data.month,
            "day": rainfall_data.day,
            "temperature": rainfall_data.temperature,
            "relative_humidity": rainfall_data.relative_humidity,
            "specific_humidity": rainfall_data.specific_humidity
        }
        
        # Perform prediction
        prediction = RainfallIntensityPredictionService.predict(data_dict)
        
        return RainfallIntensityPredictionResponse(
            success=True,
            data=prediction,
            message="Rainfall intensity prediction successful"
        )
    except Exception as e:
        logger.error(f"Error in rainfall intensity prediction: {str(e)}")
        raise HTTPException(
            status_code=500,
            detail=f"Error during prediction: {str(e)}"
        )
