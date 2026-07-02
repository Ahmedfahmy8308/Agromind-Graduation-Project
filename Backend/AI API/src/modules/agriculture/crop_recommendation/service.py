# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import joblib
import numpy as np
from pathlib import Path
import pandas as pd
import warnings

WEIGHTS_DIR = Path(__file__).resolve().parent / "weights"

# Suppress warnings about invalid feature names
warnings.filterwarnings("ignore", message="X does not have valid feature names, but RandomForestClassifier was fitted with feature names")

_model = None
_encoder = None


def _load():
    global _model, _encoder
    if _model is not None:
        return
    _model = joblib.load(WEIGHTS_DIR / "crop_recommendation_rf_model.joblib")
    _encoder = joblib.load(WEIGHTS_DIR / "label_encoder.joblib")


async def predict(temperature: float, humidity: float,
                  ph: float, rainfall: float) -> dict:
    _load()

    # Ensure input features are valid
    if not all(isinstance(x, (int, float)) for x in [temperature, humidity, ph, rainfall]):
        raise ValueError("All input features (temperature, humidity, pH, rainfall) must be numeric.")

    # Define feature names expected by the model
    expected_features = ['Temperature', 'Humidity', 'pH', 'Rainfall']

    # Create a DataFrame with the input features
    sample = np.array([[temperature, humidity, ph, rainfall]])
    sample_df = pd.DataFrame(sample, columns=['temperature', 'humidity', 'ph', 'rainfall'])

    # Map input feature names to the model's expected feature names
    feature_name_mapping = {
        'temperature': 'Temperature',
        'humidity': 'Humidity',
        'ph': 'pH',
        'rainfall': 'Rainfall'
    }

    # Rename columns to match the model's expected feature names
    sample_df.rename(columns=feature_name_mapping, inplace=True)

    # Validate that the input features match the model's expected features
    if set(expected_features) != set(sample_df.columns):
        raise ValueError(f"Model expects features: {expected_features}, but got {sample_df.columns.tolist()}")

    # Reorder columns to match the model's expected order
    sample_df = sample_df[expected_features]

    prediction = _model.predict(sample_df)[0]

    # Convert the numeric prediction back to a human-readable crop name using the label encoder
    try:
        recommended_crop = str(_encoder.inverse_transform([prediction])[0])
    except Exception:
        recommended_crop = str(prediction)

    # Mock confidence and top recommendations for now
    confidence = 100.0  # Replace with actual confidence calculation if available
    top_recommendations = {recommended_crop: confidence}

    return {
        "recommended_crop": recommended_crop,
        "confidence": confidence,
        "top_recommendations": top_recommendations
    }
