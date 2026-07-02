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
            model_path = os.path.join(base_dir, "weights", "weights/drought_xgb_reliable.pkl")

            if not os.path.exists(model_path):
                raise FileNotFoundError(f"Model not found: {model_path}")

            DroughtRiskPredictionService._model = joblib.load(model_path)

        return DroughtRiskPredictionService._model

    # =========================
    # FEATURE ENGINEERING
    # =========================
    @staticmethod
    def build_features(data: Dict) -> pd.DataFrame:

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

            "lat_sin": math.sin(lat),
            "lat_cos": math.cos(lat),
            "lon_sin": math.sin(lon),
            "lon_cos": math.cos(lon),
            "month_sin": math.sin(month),
            "month_cos": math.cos(month),

            # 🔥 FIXED MISSING FEATURES
            "spei": 0.0,
            "row_id": 0.0
        }

        X = pd.DataFrame([features])

        # 🔥 CRITICAL FIX: align with training features safely
        model = DroughtRiskPredictionService.load_model()
        expected_cols = model.named_steps["preprocessor"].feature_names_in_

        X = X.reindex(columns=expected_cols, fill_value=0)

        return X

    # =========================
    # PREDICTION
    # =========================
    @staticmethod
    def predict(data: Dict):

        model = DroughtRiskPredictionService.load_model()

        X = DroughtRiskPredictionService.build_features(data)

        pred = model.predict(X)[0]

        prob = 0.0
        if hasattr(model, "predict_proba"):
            prob = float(model.predict_proba(X)[0][1])

        if prob > 0.7:
            level = "High Risk"
        elif prob > 0.4:
            level = "Moderate Risk"
        else:
            level = "Low Risk"

        return {
            "drought_risk": float(pred),
            "drought_probability": prob,
            "risk_level": level
        }
