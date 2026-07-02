# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import joblib
import numpy as np
import pandas as pd
from pathlib import Path
import warnings
from sklearn.exceptions import InconsistentVersionWarning

# Suppress the specific warning about version mismatch
warnings.filterwarnings("ignore", category=InconsistentVersionWarning)

WEIGHTS_DIR = Path(__file__).resolve().parent / "weights"

_model = None
_encoders = None


def _load():
    global _model, _encoders
    if _model is not None:
        return
    _model = joblib.load(WEIGHTS_DIR / "crop_yield_model.pkl")
    _encoders = joblib.load(WEIGHTS_DIR / "crop_yield_encoders.pkl")


async def predict(area: str, item: str, year: int,
                  avg_rainfall: float, pesticides: float,
                  avg_temperature: float) -> dict:
    _load()

    area_encoded = _encoders["Area"].transform([area])[0] if area in _encoders["Area"].classes_ else -1
    item_encoded = _encoders["Item"].transform([item])[0] if item in _encoders["Item"].classes_ else -1

    # Define feature names expected by the model
    feature_names = [
        "Area", "Item", "Year", "avg_rain_x", "pesticides_tonnes",
        "avg_temp", "avg_rain_y", "pesticides_value", "avg_temp_temp"
    ]

    # Create a DataFrame with feature names
    features = np.array([[area_encoded, item_encoded, year,
                          avg_rainfall, pesticides, avg_temperature,
                          avg_rainfall, pesticides, avg_temperature]])
    features_df = pd.DataFrame(features, columns=feature_names)

    # Map input feature names to the model's expected feature names
    feature_name_mapping = {
        "avg_rain_x": "average_rain_fall_mm_per_year_x",
        "avg_rain_y": "average_rain_fall_mm_per_year_y",
        "pesticides_tonnes": "pesticides_tonnes",
        "pesticides_value": "pesticides_value",
        "avg_temp": "avg_temp",
        "avg_temp_temp": "avg_temp_temp",
        "Area": "Area",
        "Item": "Item",
        "Year": "Year"
    }

    # Rename columns to match the model's expected feature names
    features_df.rename(columns=feature_name_mapping, inplace=True)

    # Check if the model expects specific feature names
    if hasattr(_model, "feature_names_in_"):
        expected_features = _model.feature_names_in_
        if set(expected_features) != set(features_df.columns):
            raise ValueError(f"Model expects features: {expected_features}, but got {features_df.columns.tolist()}")

    # Reorder columns to match the model's expected order
    features_df = features_df[expected_features]

    predicted_yield = _model.predict(features_df)[0]

    return {
        "predicted_yield": round(float(predicted_yield), 2),
        "unit": "hg/ha",
        "area": area,
        "crop": item,
        "year": year,
    }


def get_supported_areas() -> list[str]:
    _load()
    return list(_encoders["Area"].classes_)


def get_supported_crops() -> list[str]:
    _load()
    return list(_encoders["Item"].classes_)
