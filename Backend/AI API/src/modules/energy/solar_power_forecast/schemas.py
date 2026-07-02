# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic import BaseModel, Field


_SOLAR_EXAMPLE_SEQUENCE = [
    [120, 0, 15, 16, 0, 10, 3, 1],
    [130, 0, 15, 16, 1, 10, 3, 1],
    [140, 0, 14, 15, 2, 10, 3, 1],
    [150, 0, 14, 15, 3, 10, 3, 1],
    [160, 10, 15, 17, 4, 10, 3, 1],
    [170, 50, 18, 20, 5, 10, 3, 1],
    [180, 150, 22, 25, 6, 10, 3, 1],
    [200, 300, 25, 28, 7, 10, 3, 1],
    [220, 500, 28, 32, 8, 10, 3, 1],
    [250, 600, 30, 35, 9, 10, 3, 1],
    [270, 700, 32, 37, 10, 10, 3, 1],
    [300, 800, 33, 38, 11, 10, 3, 1],
    [320, 750, 32, 37, 12, 10, 3, 1],
    [310, 600, 30, 35, 13, 10, 3, 1],
    [290, 400, 28, 32, 14, 10, 3, 1],
    [270, 200, 25, 28, 15, 10, 3, 1],
    [250, 100, 22, 25, 16, 10, 3, 1],
    [230, 50, 20, 22, 17, 10, 3, 1],
    [200, 10, 18, 20, 18, 10, 3, 1],
    [180, 0, 17, 18, 19, 10, 3, 1],
    [160, 0, 16, 17, 20, 10, 3, 1],
    [140, 0, 15, 16, 21, 10, 3, 1],
    [130, 0, 15, 16, 22, 10, 3, 1],
    [120, 0, 14, 15, 23, 10, 3, 1],
]


class SolarPowerRequest(BaseModel):
    model_config = {
        "json_schema_extra": {
            "example": {
                "sequence": _SOLAR_EXAMPLE_SEQUENCE,
            }
        }
    }

    sequence: list[list[float]] = Field(
        ...,
        min_length=24,
        max_length=24,
        description=(
            "24 rows of solar data. Each row has 8 features: "
            "DC_POWER, IRRADIATION, AMBIENT_TEMPERATURE, MODULE_TEMPERATURE, "
            "hour, day, month, weekday"
        ),
    )


class SolarPowerResponse(BaseModel):
    predicted_dc_power_kw: float
