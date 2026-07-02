# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, HTTPException
import logging
from .service import WaterQualityPredictionService
from .schemas import WaterQualityPredictionResponse, WaterQualityInput

logger = logging.getLogger(__name__)

router = APIRouter(
    prefix="/api/aquaculture/water-quality-prediction",
    tags=["Aquaculture - Water Quality Prediction"]
)


@router.post("/predict", response_model=WaterQualityPredictionResponse)
async def predict_water_quality(quality_params: WaterQualityInput):
    """
    Predict water quality level from aquaculture parameters
    
    **Input Parameters:**
    - temperature: Water temperature (°C)
    - turbidity: Water turbidity (NTU)
    - dissolved_oxygen: Dissolved oxygen level (mg/L)
    - bod: Biochemical oxygen demand (mg/L)
    - co2: Carbon dioxide level (mg/L)
    - ph: pH level
    - alkalinity: Water alkalinity (mg/L CaCO3)
    - hardness: Water hardness (mg/L)
    - calcium: Calcium level (mg/L)
    - ammonia: Ammonia level (mg/L)
    - nitrite: Nitrite level (mg/L)
    - phosphorus: Phosphorus level (mg/L)
    - h2s: Hydrogen sulfide level (mg/L)
    - plankton: Plankton count
    
    **Returns:**
    - Water quality class (Poor/Moderate/Good) with prediction probabilities
    """
    try:
        # Convert to dictionary
        params_dict = {
            "temperature": quality_params.temperature,
            "turbidity": quality_params.turbidity,
            "dissolved_oxygen": quality_params.dissolved_oxygen,
            "bod": quality_params.bod,
            "co2": quality_params.co2,
            "ph": quality_params.ph,
            "alkalinity": quality_params.alkalinity,
            "hardness": quality_params.hardness,
            "calcium": quality_params.calcium,
            "ammonia": quality_params.ammonia,
            "nitrite": quality_params.nitrite,
            "phosphorus": quality_params.phosphorus,
            "h2s": quality_params.h2s,
            "plankton": quality_params.plankton
        }
        
        # Perform prediction
        prediction = WaterQualityPredictionService.predict(params_dict)
        
        return WaterQualityPredictionResponse(
            success=True,
            data=prediction,
            message="Water quality prediction successful"
        )
                
    except Exception as e:
        logger.error(f"Error in water quality prediction: {str(e)}")
        raise HTTPException(
            status_code=500,
            detail=f"Error during prediction: {str(e)}"
        )
