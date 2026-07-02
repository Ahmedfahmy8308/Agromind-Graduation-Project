# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, HTTPException
import logging

from .service import ShortTermWeatherPredictionService
from .schemas import WeatherPredictionResponse, WeatherTimeseriesInput

logger = logging.getLogger(__name__)

router = APIRouter(
    prefix="/api/weather/short-term-weather-prediction",
    tags=["Weather - Short-Term Weather Prediction"]
)


@router.post("/predict", response_model=WeatherPredictionResponse)
async def predict_short_term_weather(weather_input: WeatherTimeseriesInput):
    try:
        weather_dict = weather_input.model_dump()

        prediction = ShortTermWeatherPredictionService.predict(weather_dict)

        return WeatherPredictionResponse(
            success=True,
            data=prediction,
            message="Short-term weather prediction successful"
        )

    except Exception as e:
        logger.error(f"API error: {e}")

        raise HTTPException(
            status_code=500,
            detail=f"Error during prediction: {str(e)}"
        )
