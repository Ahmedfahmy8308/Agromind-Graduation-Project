# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import os
import math
import joblib
import pandas as pd
from typing import Dict
import logging

logger = logging.getLogger(__name__)


class DroughtRiskPredictionService:

    _model = None
    _features = None
    _threshold = None

    # =========================
    # LOAD ARTIFACTS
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

            DroughtRiskPredictionService._threshold = joblib.load(
                os.path.join(base, "weights/threshold.pkl")
            )

    # =========================
    # FEATURE ENGINEERING (MATCH TRAINING EXACTLY)
    # =========================
    @staticmethod
    def build_features(data: Dict):

        lat = data["latitude"]
        lon = data["longitude"]
        month = data["month"]

        lat_rad = math.radians(lat)
        lon_rad = math.radians(lon)
        month_rad = 2 * math.pi * (month - 1) / 12

        features = {
            # BASE FEATURES
            "RH2M": data["rh2m"],
            "T2M_MAX": data["t2m_max"],
            "T2M_MIN": data["t2m_min"],
            "WS2M": data["ws2m"],
            "T2M": data["t2m"],
            "ALLSKY_SFC_SW_DWN": data["allsky_sfc_sw_dwn"],
            "PRECTOTCORR": data["prectotcorr"],
            "spei": data["spei"],

            # ENGINEERED FEATURES (CRITICAL)
            "temp_range": data["t2m_max"] - data["t2m_min"],
            "humidity_temp": data["rh2m"] * data["t2m"],
            "rain_energy": data["prectotcorr"] * data["allsky_sfc_sw_dwn"],

            # GEO FEATURES
            "lat_sin": math.sin(lat_rad),
            "lat_cos": math.cos(lat_rad),
            "lon_sin": math.sin(lon_rad),
            "lon_cos": math.cos(lon_rad),
            "month_sin": math.sin(month_rad),
            "month_cos": math.cos(month_rad),
        }

        df = pd.DataFrame([features])

        # FORCE EXACT FEATURE ORDER FROM TRAINING
        df = df.reindex(columns=DroughtRiskPredictionService._features, fill_value=0)

        return df

    # =========================
    # PREDICT
    # =========================
    @staticmethod
    def predict(data: Dict):

        try:
            DroughtRiskPredictionService.load()

            X = DroughtRiskPredictionService.build_features(data)

            prob = float(
                DroughtRiskPredictionService._model.predict_proba(X)[0][1]
            )

            threshold = DroughtRiskPredictionService._threshold
            pred = int(prob > threshold)

            if prob > 0.75:
                level = "High Risk"
            elif prob > 0.4:
                level = "Moderate Risk"
            else:
                level = "Low Risk"

            return {
                "drought_risk": pred,
                "drought_probability": prob,
                "risimport os
import math
import joblib
import pandas as pd
from typing import Dict
import logging

logger = logging.getLogger(__name__)


class DroughtRiskPredictionService:

    _model = None
    _features = None
    _threshold = None

    # =========================
    # LOAD ARTIFACTS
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

        lat = data["latitude"]
        lon = data["longitude"]
        month = data["month"]

        lat_rad = math.radians(lat)
        lon_rad = math.radians(lon)
        month_rad = 2 * math.pi * (month - 1) / 12

        features = {
            "RH2M": data["rh2m"],
            "T2M_MAX": data["t2m_max"],
            "T2M_MIN": data["t2m_min"],
            "WS2M": data["ws2m"],
            "T2M": data["t2m"],
            "ALLSKY_SFC_SW_DWN": data["allsky_sfc_sw_dwn"],
            "PRECTOTCORR": data["prectotcorr"],
            "spei": data["spei"],

            "temp_range": data["t2m_max"] - data["t2m_min"],
            "humidity_temp": data["rh2m"] * data["t2m"],
            "rain_energy": data["prectotcorr"] * data["allsky_sfc_sw_dwn"],

            "lat_sin": math.sin(lat_rad),
            "lat_cos": math.cos(lat_rad),
            "lon_sin": math.sin(lon_rad),
            "lon_cos": math.cos(lon_rad),
            "month_sin": math.sin(month_rad),
            "month_cos": math.cos(month_rad),
        }

        df = pd.DataFrame([features])

        df = df.reindex(columns=DroughtRiskPredictionService._features, fill_value=0)

        return df

    # =========================
    # PREDICT (FIXED LOGIC)
    # =========================
    @staticmethod
    def predict(data: Dict):

        try:
            DroughtRiskPredictionService.load()

            X = DroughtRiskPredictionService.build_features(data)

            prob = float(
                DroughtRiskPredictionService._model.predict_proba(X)[0][1]
            )

            # =========================
            # 🔥 MULTI-LEVEL CLASSIFICATION
            # =========================
            if prob < 0.35:
                risk_level = "Low Risk"
                drought_risk = "LOW"
            elif prob < 0.70:
                risk_level = "Moderate Risk"
                drought_risk = "MODERATE"
            else:
                risk_level = "High Risk"
                drought_risk = "HIGH"

            return {
                "drought_risk": drought_risk,
                "drought_probability": prob,
                "risk_level": risk_level
            }

        except Exception as e:
            logger.error(f"Prediction error: {e}")
            raise
k_level": level
            }

        except Exception as e:
            logger.error(f"Prediction error: {e}")
            raise
