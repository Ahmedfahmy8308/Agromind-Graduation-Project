# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import joblib
import numpy as np
from pathlib import Path
import warnings

# Suppress warnings about invalid feature names
warnings.filterwarnings("ignore", message="X does not have valid feature names, but LGBMClassifier was fitted with feature names")

WEIGHTS_DIR = Path(__file__).resolve().parent / "weights"

_model = None
_encoder = None


def _load():
    global _model, _encoder
    if _model is not None:
        return
    _model = joblib.load(WEIGHTS_DIR / "new_fertilizer_lgbm_model.joblib")
    _encoder = joblib.load(WEIGHTS_DIR / "target_encoder.joblib")


async def predict(soil_type: float, soil_ph: float, soil_moisture: float,
                  organic_carbon: float, nitrogen: float, phosphorus: float,
                  potassium: float, crop_type: float, crop_growth_stage: float) -> dict:
    _load()

    features = np.array([[soil_type, crop_type, crop_growth_stage,
                          soil_ph, soil_moisture, organic_carbon,
                          nitrogen, phosphorus, potassium]])

    prediction = _model.predict(features)
    fertilizer_name = _encoder.inverse_transform(prediction.astype(int))[0]

    probabilities = _model.predict_proba(features)[0]
    top_indices = np.argsort(probabilities)[::-1][:5]
    top_fertilizers = {
        _encoder.inverse_transform([i])[0]: round(float(probabilities[i]) * 100, 2)
        for i in top_indices
    }

    return {
        "recommended_fertilizer": fertilizer_name,
        "confidence": round(float(max(probabilities)) * 100, 2),
        "top_recommendations": top_fertilizers,
    }
