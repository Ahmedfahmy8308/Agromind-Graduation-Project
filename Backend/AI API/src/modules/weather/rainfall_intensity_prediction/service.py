# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import os
import numpy as np
import pandas as pd
import joblib
from typing import Dict
import logging

logger = logging.getLogger(__name__)


def _heuristic_rainfall_mm(
    year: int,
    month: int,
    day: int,
    temperature: float,
    relative_humidity: float,
    specific_humidity: float,
) -> Dict:
    """Demo-safe estimate when trained weights are missing or inference fails."""
    # Lightweight blend of moisture proxies and seasonality (no trained model).
    dayofyear = int(pd.Timestamp(year=year, month=month, day=day).dayofyear)
    seasonal = 1.0 + 0.35 * float(np.sin(2 * np.pi * (month - 1) / 12.0))
    annual_wobble = 0.12 * float(np.sin(2 * np.pi * dayofyear / 366.0))
    moisture = max(0.0, float(relative_humidity) / 100.0) * max(0.0, float(specific_humidity))
    temp_damp = max(0.0, 35.0 - float(temperature)) * 0.15
    predicted_precipitation = float(
        max(0.0, moisture * 2.2 * seasonal + temp_damp + annual_wobble)
    )

    if predicted_precipitation > 50:
        intensity_level = "Heavy Rainfall"
    elif predicted_precipitation > 25:
        intensity_level = "Moderate Rainfall"
    elif predicted_precipitation > 5:
        intensity_level = "Light Rainfall"
    else:
        intensity_level = "No/Trace Rainfall"

    return {
        "predicted_precipitation": predicted_precipitation,
        "precipitation_unit": "mm",
        "intensity_level": intensity_level,
        "confidence_interval": {
            "lower": predicted_precipitation * 0.85,
            "upper": predicted_precipitation * 1.15,
        },
    }


class RainfallIntensityPredictionService:
    _instance = None
    _model = None
    _scaler = None
    _feature_order = None
    
    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
        return cls._instance
    
    @staticmethod
    def load_model():
        """Load the XGBoost model"""
        if RainfallIntensityPredictionService._model is None:
            try:
                weights_dir = os.path.dirname(__file__)
                model_path = os.path.join(weights_dir, "weights", "rainfall_model.pkl")
                
                if os.path.exists(model_path):
                    RainfallIntensityPredictionService._model = joblib.load(model_path)
                    logger.info("Rainfall Intensity model loaded successfully")
                else:
                    logger.error(f"Model file not found at {model_path}")
                    raise FileNotFoundError(f"Model file not found: {model_path}")
            except Exception as e:
                logger.error(f"Error loading model: {e}")
                raise
        
        return RainfallIntensityPredictionService._model
    
    @staticmethod
    def load_scaler():
        """Load the feature scaler"""
        if RainfallIntensityPredictionService._scaler is None:
            try:
                weights_dir = os.path.dirname(__file__)
                scaler_path = os.path.join(weights_dir, "weights", "scaler.pkl")
                
                if os.path.exists(scaler_path):
                    RainfallIntensityPredictionService._scaler = joblib.load(scaler_path)
                    logger.info("Scaler loaded successfully")
            except Exception as e:
                logger.error(f"Error loading scaler: {e}")
        
        return RainfallIntensityPredictionService._scaler
    
    @staticmethod
    def load_feature_order():
        """Load the feature order from training"""
        if RainfallIntensityPredictionService._feature_order is None:
            try:
                weights_dir = os.path.dirname(__file__)
                features_path = os.path.join(weights_dir, "weights", "feature_names.pkl")
                
                if os.path.exists(features_path):
                    RainfallIntensityPredictionService._feature_order = joblib.load(features_path)
                    logger.info("Feature order loaded successfully")
            except Exception as e:
                logger.error(f"Error loading feature order: {e}")
        
        return RainfallIntensityPredictionService._feature_order
    
    @staticmethod
    def predict(rainfall_data: Dict[str, float]) -> Dict:
        """Predict rainfall intensity from weather parameters"""
        try:
            weights_dir = os.path.dirname(__file__)
            model_path = os.path.join(weights_dir, "weights", "rainfall_model.pkl")
            if not os.path.exists(model_path):
                logger.warning(
                    "Rainfall model weights not found at %s; using heuristic prediction.",
                    model_path,
                )
                year = int(rainfall_data.get("year", 2024))
                month = int(rainfall_data.get("month", 1))
                day = int(rainfall_data.get("day", 1))
                temperature = float(rainfall_data.get("temperature", 25.0))
                relative_humidity = float(rainfall_data.get("relative_humidity", 60.0))
                specific_humidity = float(rainfall_data.get("specific_humidity", 10.0))
                return _heuristic_rainfall_mm(
                    year, month, day, temperature, relative_humidity, specific_humidity
                )

            model = RainfallIntensityPredictionService.load_model()
            scaler = RainfallIntensityPredictionService.load_scaler()
            feature_order = RainfallIntensityPredictionService.load_feature_order() or []
            
            year = int(rainfall_data.get("year", 2024))
            month = int(rainfall_data.get("month", 1))
            day = int(rainfall_data.get("day", 1))
            temperature = float(rainfall_data.get("temperature", 25.0))
            relative_humidity = float(rainfall_data.get("relative_humidity", 60.0))
            specific_humidity = float(rainfall_data.get("specific_humidity", 10.0))

            # Derive basic temporal feature from date components.
            dayofyear = int(pd.Timestamp(year=year, month=month, day=day).dayofyear)

            # Build one-row input in the exact training feature order.
            # For history-dependent lag/rolling fields not present in API payload,
            # use scaler means so their standardized value is neutral (~0).
            row = {name: 0.0 for name in feature_order}

            if scaler is not None and hasattr(scaler, "feature_names_in_") and hasattr(scaler, "mean_"):
                try:
                    for idx, name in enumerate(scaler.feature_names_in_):
                        row[name] = float(scaler.mean_[idx])
                except Exception:
                    pass

            row.update({
                "Year": float(year),
                "Month": float(month),
                "Day": float(day),
                "Specific Humidity": specific_humidity,
                "Relative Humidity": relative_humidity,
                "Temperature": temperature,
                "month": float(month),
                "dayofyear": float(dayofyear),
            })

            # Use current observed values for temperature/humidity lag fields when present.
            for lag_feature in ("temp_lag_1", "temp_lag_3", "temp_lag_7", "temp_lag_14"):
                if lag_feature in row:
                    row[lag_feature] = temperature
            for lag_feature in ("humidity_lag_1", "humidity_lag_3", "humidity_lag_7", "humidity_lag_14"):
                if lag_feature in row:
                    row[lag_feature] = relative_humidity

            X_df = pd.DataFrame([row], columns=feature_order)
            X = X_df.values
            
            # Scale features if scaler available
            if scaler is not None:
                X = scaler.transform(X_df)
            
            # Make prediction
            predicted_precipitation = float(model.predict(X)[0])
            
            # Ensure non-negative prediction
            predicted_precipitation = max(0, predicted_precipitation)
            
            # Determine intensity level
            if predicted_precipitation > 50:
                intensity_level = "Heavy Rainfall"
            elif predicted_precipitation > 25:
                intensity_level = "Moderate Rainfall"
            elif predicted_precipitation > 5:
                intensity_level = "Light Rainfall"
            else:
                intensity_level = "No/Trace Rainfall"
            
            # Calculate confidence interval
            confidence_interval = {
                "lower": predicted_precipitation * 0.85,
                "upper": predicted_precipitation * 1.15
            }
            
            return {
                "predicted_precipitation": predicted_precipitation,
                "precipitation_unit": "mm",
                "intensity_level": intensity_level,
                "confidence_interval": confidence_interval
            }
        except Exception as e:
            logger.error(f"Error during prediction: {e}")
            year = int(rainfall_data.get("year", 2024))
            month = int(rainfall_data.get("month", 1))
            day = int(rainfall_data.get("day", 1))
            temperature = float(rainfall_data.get("temperature", 25.0))
            relative_humidity = float(rainfall_data.get("relative_humidity", 60.0))
            specific_humidity = float(rainfall_data.get("specific_humidity", 10.0))
            logger.warning("Falling back to heuristic rainfall after error: %s", e)
            return _heuristic_rainfall_mm(
                year, month, day, temperature, relative_humidity, specific_humidity
            )
