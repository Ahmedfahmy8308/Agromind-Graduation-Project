# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import os
import joblib
import pandas as pd
import math
from typing import Dict
import logging

logger = logging.getLogger(__name__)


class DroughtRiskPredictionService:
    """
    Singleton service for drought prediction using sklearn pipeline
    """

    _model = None

    # =========================
    # LOAD MODEL
    # =========================
    @staticmethod
    def load_model():
        if DroughtRiskPredictionService._model is None:
            try:
                base_dir = os.path.dirname(__file__)
                model_path = os.path.join(base_dir, "weights", "drought_best_pipeline.pkl")

                if not os.path.exists(model_path):
                    raise FileNotFoundError(f"Model not found: {model_path}")

                DroughtRiskPredictionService._model = joblib.load(model_path)
                logger.info("Model loaded successfully")

            except Exception as e:
                logger.error(f"Model loading error: {e}")
                raise

        return DroughtRiskPredictionService._model

    # =========================
    # FEATURE ENGINEERING
    # =========================
    @staticmethod
    def build_features(data: Dict[str, float]) -> pd.DataFrame:
        lat = data.get("latitude", 0)
        lon = data.get("longitude", 0)
        month = data.get("month", 1)

        lat_r = math.radians(lat)
        lon_r = math.radians(lon)
        month_r = 2 * math.pi * (month - 1) / 12

        features = {
            "RH2M": data.get("rh2m", 0.0),
            "T2M_MAX": data.get("t2m_max", 0.0),
            "T2M_MIN": data.get("t2m_min", 0.0),
            "WS2M": data.get("ws2m", 0.0),
            "T2M": data.get("t2m", 0.0),
            "ALLSKY_SFC_SW_DWN": data.get("allsky_sfc_sw_dwn", 0.0),
            "PRECTOTCORR": data.get("prectotcorr", 0.0),

            "lat_sin": math.sin(lat_r),
            "lat_cos": math.cos(lat_r),
            "lon_sin": math.sin(lon_r),
            "lon_cos": math.cos(lon_r),
            "month_sin": math.sin(month_r),
            "month_cos": math.cos(month_r),
        }

        return pd.DataFrame([features])

    # =========================
    # PREDICT
    # =========================
    @staticmethod
    def predict(data: Dict[str, float]) -> Dict:
        try:
            model = DroughtRiskPredictionService.load_model()

            X = DroughtRiskPredictionService.build_features(data)

            # align columns safely
            expected = model.named_steps["preprocessor"].feature_names_in_
            X = X.reindex(columns=expected, fill_value=0)

            pred = model.predict(X)[0]

            prob = 0.0
            if hasattr(model, "predict_proba"):
                prob = float(model.predict_proba(X)[0][1])

            # risk level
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

        except Exception as e:
            logger.error(f"Prediction error: {e}")
            raise
