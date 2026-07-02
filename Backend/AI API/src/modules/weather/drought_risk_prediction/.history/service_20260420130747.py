# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import os
import math
import joblib
import numpy as np
import pandas as pd
from typing import Dict
import logging

logger = logging.getLogger(__name__)


class DroughtRiskPredictionService:

    _model = None
    _features = None

    # =========================
    # LOAD MODEL
    # =========================
    @staticmethod
    def load():
        if DroughtRiskPredictionService._model is None:

            base = os.path.dirname(__file__)

            DroughtRiskPredictionService._model = joblib.load(
                os.path.join(base, "weights/drought_model.pkl")
            )

            DroughtRiskPredictionService._features = joblib.load(
                os.path.join(base, "weights/feature_columns.pkl")
            )

    # =========================
    # FEATURE ENGINEERING
    # =========================
    @staticmethod
    def build_features(data: Dict):

        lat = math.radians(data["latitude"])
        lon = math.radians(data["longitude"])
        month = 2 * math.pi * (data["month"] - 1) / 12

        features = {
            "RH2M": data["rh2m"],
            "T2M_MAX": data["t2m_max"],
            "T2M_MIN": data["t2m_min"],
            "T2M": data["t2m"],
            "WS2M": data["ws2m"],
            "ALLSKY_SFC_SW_DWN": data["allsky_sfc_sw_dwn"],
            "PRECTOTCORR": data["prectotcorr"],
            "spei": data["spei"],

            # engineered
            "temp_range": data["t2m_max"] - data["t2m_min"],
            "heat_stress": data["t2m"] * (100 - data["rh2m"]),
            "water_stress": data["prectotcorr"] / (data["t2m"] + 1),

            "lat_sin": math.sin(lat),
            "lat_cos": math.cos(lat),
            "lon_sin": math.sin(lon),
            "lon_cos": math.cos(lon),
            "month_sin": math.sin(month),
            "month_cos": math.cos(month),
        }

        X = pd.DataFrame([features])

        # align with training
        X = X.reindex(columns=DroughtRiskPredictionService._features, fill_value=0)

        return X

    # =========================
    # PREDICTION
    # =========================
    @staticmethod
    def predict(data: Dict):

        try:
            DroughtRiskPredictionService.load()

            X = DroughtRiskPredictionService.build_features(data)

            probs = DroughtRiskPredictionService._model.predict_proba(X)[0]

            # =========================
            # CLASSIFICATION
            # =========================
            class_id = int(np.argmax(probs))

            labels = {
                0: "Low Risk",
                1: "Moderate Risk",
                2: "High Risk"
            }

            drought_risk = labels[class_id]

            # =========================
            # CONTINUOUS DROUGHT SCORE
            # =========================
            drought_score = (
                probs[0] * 0.0 +
                probs[1] * 0.5 +
                probs[2] * 1.0
            )

            confidence = float(np.max(probs))

            return {
                "drought_risk": drought_risk,
                "drought_score": float(drought_score),
                "confidence": confidence
            }

        except Exception as e:
            logger.error(f"Prediction error: {e}")
            raise
