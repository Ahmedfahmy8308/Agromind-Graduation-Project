# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import os
import joblib
import pandas as pd
import math
import logging
from typing import Dict

logger = logging.getLogger(__name__)


class DroughtRiskPredictionService:
    _model = None

    # =========================
    # LOAD MODEL
    # =========================
    @staticmethod
    def load_model():
        if DroughtRiskPredictionService._model is None:
            base_dir = os.path.dirname(__file__)
            model_path = os.path.join(base_dir, "weights", "drought_xgb_reliable.pkl")

            if not os.path.exists(model_path):
                raise FileNotFoundError(f"Model not found: {model_path}")

            DroughtRiskPredictionService._model = joblib.load(model_path)
            logger.info("XGBoost model loaded successfully")

        return DroughtRiskPredictionService._model

    # =========================
    # FEATURE ENGINEERING
    # =========================
    @staticmethod
    def build_features(data: Dict) -> pd.DataFrame:

        lat_rad = math.radians(data["latitude"])
        lon_rad = math.radians(data["longitude"])
        month_rad = 2 * math.pi * (data["month"] - 1) / 12

        features = {
            "RH2M": data["rh2m"],
            "T2M_MAX": data["t2m_max"],
            "T2M_MIN": data["t2m_min"],
            "WS2M": data["ws2m"],
            "T2M": data["t2m"],
            "ALLSKY_SFC_SW_DWN": data["allsky_sfc_sw_dwn"],
            "PRECTOTCORR": data["prectotcorr"],

            "lat_sin": math.sin(lat_rad),
            "lat_cos": math.cos(lat_rad),
            "lon_sin": math.sin(lon_rad),
            "lon_cos": math.cos(lon_rad),
            "month_sin": math.sin(month_rad),
            "month_cos": math.cos(month_rad),
        }

        return pd.DataFrame([features])

    # =========================
    # PREDICT
    # =========================
    @staticmethod
    def predict(data: Dict):

        try:
            model = DroughtRiskPredictionService.load_model()

            X = DroughtRiskPredictionService.build_features(data)

            prediction = model.predict(X)[0]
            probability = float(model.predict_proba(X)[0][1])

            if probability > 0.7:
                risk_level = "High Risk"
            elif probability > 0.4:
                risk_level = "Moderate Risk"
            else:
                risk_level = "Low Risk"

            return {
                "drought_risk": float(prediction),
                "drought_probability": probability,
                "risk_level": risk_level
            }

        except Exception as e:
            logger.error(f"Prediction error: {e}")
            raise
