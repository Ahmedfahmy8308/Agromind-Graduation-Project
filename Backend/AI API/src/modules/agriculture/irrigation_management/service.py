# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import joblib
import numpy as np
from pathlib import Path

WEIGHTS_DIR = Path(__file__).resolve().parent / "weights"

_model = None
_crop_encoder = None
_target_encoder = None


def _load():
    global _model, _crop_encoder, _target_encoder
    if _model is not None:
        return
    _model = joblib.load(WEIGHTS_DIR / "irrigation_model.pkl")
    _crop_encoder = joblib.load(WEIGHTS_DIR / "crop_encoder.pkl")
    _target_encoder = joblib.load(WEIGHTS_DIR / "irrigation_target_encoder.pkl")


async def predict(nitrogen: float, phosphorus: float, potassium: float,
                  temperature: float, humidity: float, ph: float,
                  rainfall: float, crop: str) -> dict:
    _load()

    crop_encoded = _crop_encoder.transform([crop])[0]

    features = np.array([[nitrogen, phosphorus, potassium, temperature,
                          humidity, ph, rainfall, crop_encoded]])

    prediction = _model.predict(features)
    irrigation_method = _target_encoder.inverse_transform(prediction.astype(int))[0]

    probabilities = _model.predict_proba(features)[0]
    top_indices = np.argsort(probabilities)[::-1]
    recommendations = {
        _target_encoder.inverse_transform([i])[0]: round(float(probabilities[i]) * 100, 2)
        for i in top_indices
    }

    return {
        "recommended_irrigation": irrigation_method,
        "confidence": round(float(max(probabilities)) * 100, 2),
        "all_recommendations": recommendations,
    }


def get_supported_crops() -> list[str]:
    _load()
    return list(_crop_encoder.classes_)
