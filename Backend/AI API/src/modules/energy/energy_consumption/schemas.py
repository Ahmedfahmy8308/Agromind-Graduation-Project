# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field


_ENERGY_EXAMPLE_SEQUENCE = [
    [34055.70, 16128.88, 20240.96],
    [28635.25, 20713.68, 14593.93],
    [42685.28, 25628.05, 24654.19],
    [26502.30, 17725.08, 12184.62],
    [36607.15, 22254.89, 22147.94],
    [23799.07, 16010.13, 18894.73],
    [34125.28, 20029.99, 16985.08],
    [26165.78, 15572.61, 12202.80],
    [32104.62, 26222.73, 10866.51],
    [28349.81, 24055.23, 13345.50],
    [34055.70, 16128.88, 20240.96],
    [28635.25, 20713.68, 14593.93],
    [42685.28, 25628.05, 24654.19],
    [26502.30, 17725.08, 12184.62],
    [36607.15, 22254.89, 22147.94],
    [23799.07, 16010.13, 18894.73],
    [34125.28, 20029.99, 16985.08],
    [26165.78, 15572.61, 12202.80],
    [32104.62, 26222.73, 10866.51],
    [28349.81, 24055.23, 13345.50],
    [34055.70, 16128.88, 20240.96],
    [28635.25, 20713.68, 14593.93],
    [42685.28, 25628.05, 24654.19],
    [26502.30, 17725.08, 12184.62],
]


class EnergyConsumptionRequest(BaseModel):
    model_config = {
        "json_schema_extra": {
            "example": {
                "sequence": _ENERGY_EXAMPLE_SEQUENCE,
                "hours_ahead": 6,
            }
        }
    }

    sequence: list[list[float]] = Field(
        ...,
        min_length=24,
        max_length=24,
        description=(
            "24 rows of historical readings. Each row has 3 features: "
            "PowerConsumption_Zone1, PowerConsumption_Zone2, PowerConsumption_Zone3"
        ),
    )
    hours_ahead: int = Field(1, ge=1, le=48, description="Number of hours to forecast")


class HourlyPrediction(BaseModel):
    hour: int
    predicted_consumption_kw: float


class EnergyConsumptionResponse(BaseModel):
    forecast_hours: int
    predictions: list[HourlyPrediction]
