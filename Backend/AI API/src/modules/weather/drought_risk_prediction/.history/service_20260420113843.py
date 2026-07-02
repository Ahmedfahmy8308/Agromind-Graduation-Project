# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import os
import joblib
import pandas as pd
import math
from typing import Dict


class DroughtRiskPredictionService:

    _model = None
    _features = None

    @staticmethod
    def load():
        base = os.path.dirname(__file__)
        if DroughtRiskPredictionService._model is None:
            DroughtRiskPredictionService._model = joblib.load(
                os.path.join(base, "weights/drought_model.pkl")
            )
            DroughtRiskPredictionService._features = joblib.load(
                os.path.join(base, "weights/feature_columns.pkl")
            )

    @staticmethod
    def build_features(data: Dict):
        lat = math.radians(data["latitude"])
        lon = math.radians(data["longitude"])
        month = 2 * math.pi * (data["month"] - 1) / 12

        features = {
            "RH2M": data["rh2m"],
            "T2M_MAX": data["t2m_max"],
            "T2M_MIN": data["t2m_min"],
            "WS2M": data["ws2m"],
            "T2M": data["t2m"],
            "ALLSKY_SFC_SW_DWN": data["allsky_sfc_sw_dwn"],
            "PRECTOTCORR": data["prectotcorr"],

            "lat_sin": math.sin(lat),
            "lat_cos": math.cos(lat),
            "lon_sin": math.sin(lon),
            "lon_cos": math.cos(lon),
            "month_sin": math.sin(month),
            "month_cos": math.cos(month),
        }

        df = pd.DataFrame([features])

        # 🔥 CRITICAL: enforce schema
        df = df.reindex(columns=DroughtRiskPredictionService._features, fill_value=0)

        return df

    @staticmethod
    def predict(data: Dict):
        DroughtRiskPredictionService.load()

        X = DroughtRiskPredictionService.build_features(data)

        pred = DroughtRiskPredictionService._model.predict(X)[0]
        prob = float(DroughtRiskPredictionService._model.predict_proba(X)[0][1])

        level = "Low Risk"
        if prob > 0.7:
            level = "High Risk"
        elif prob > 0.4:
            level = "Moderate Risk"

        return {
            "drought_risk": float(pred),
            "drought_probability": prob,
            "risk_level": level
        }
