# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field
from typing import List


# =========================
# INPUT
# =========================
class WeatherTimeseriesInput(BaseModel):
    """
    Input for last 96 hours.
    Backend will auto-pad if fewer values provided.
    """

    pressure: List[float] = Field(default_factory=list)
    temperature: List[float] = Field(default_factory=list)
    temperature_dew_point: List[float] = Field(default_factory=list)
    relative_humidity: List[float] = Field(default_factory=list)
    wind_speed: List[float] = Field(default_factory=list)
    wind_direction: List[float] = Field(default_factory=list)


# =========================
# OUTPUT
# =========================
class WeatherForecastResult(BaseModel):
    forecast_hours: int = 6

    pressure: List[float]
    temperature: List[float]
    temperature_dew_point: List[float]
    relative_humidity: List[float]
    wind_speed: List[float]
    wind_direction: List[float]

    confidence_score: float


# =========================
# RESPONSE
# =========================
class WeatherPredictionResponse(BaseModel):
    success: bool
    data: WeatherForecastResult
    message: str = "Short-term weather prediction successful"
