# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import os
import numpy as np
import tensorflow as tf
import logging
from typing import Dict, List

logger = logging.getLogger(__name__)


class ShortTermWeatherPredictionService:
    _model = None
    _scaler = None

    SEQ_LEN = 96
    HORIZON = 6

    FEATURES = [
        "pressure",
        "temperature",
        "temperature_dew_point",
        "relative_humidity",
        "wind_speed",
        "wind_direction"
    ]

    # =========================
    # BUILD MODEL (IMPORTANT)
    # =========================
    @staticmethod
    def _build_model():
        inputs = tf.keras.Input(shape=(96, 6))

        x = tf.keras.layers.Bidirectional(
            tf.keras.layers.GRU(64, return_sequences=True)
        )(inputs)

        x = tf.keras.layers.LayerNormalization()(x)
        x = tf.keras.layers.Dropout(0.2)(x)

        x = tf.keras.layers.GRU(32)(x)

        x = tf.keras.layers.Dense(64, activation="relu")(x)
        x = tf.keras.layers.Dropout(0.2)(x)

        x = tf.keras.layers.Dense(6 * 6)(x)

        outputs = tf.keras.layers.Reshape((6, 6))(x)

        return tf.keras.Model(inputs, outputs)

    # =========================
    # LOAD MODEL
    # =========================
    @staticmethod
    def load_model():
        if ShortTermWeatherPredictionService._model is None:
            try:
                path = os.path.join(
                    os.path.dirname(__file__),
                    "weights",
                    "weather_model.weights.h5"
                )

                model = ShortTermWeatherPredictionService._build_model()
                model.load_weights(path)

                ShortTermWeatherPredictionService._model = model
                logger.info("✅ Model loaded")

            except Exception as e:
                logger.error(f"❌ Model load error: {e}")
                ShortTermWeatherPredictionService._model = None

        return ShortTermWeatherPredictionService._model

    # =========================
    # LOAD SCALER
    # =========================
    @staticmethod
    def load_scaler():
        if ShortTermWeatherPredictionService._scaler is None:
            try:
                import joblib

                path = os.path.join(
                    os.path.dirname(__file__),
                    "weights",
                    "weather_scaler.pkl"
                )

                ShortTermWeatherPredictionService._scaler = joblib.load(path)
                logger.info("✅ Scaler loaded")

            except Exception as e:
                logger.warning(f"⚠️ Scaler load failed: {e}")
                ShortTermWeatherPredictionService._scaler = None

        return ShortTermWeatherPredictionService._scaler

    # =========================
    # FALLBACK
    # =========================
    @staticmethod
    def _fallback(data):
        def last(v):
            return float(v[-1]) if v else 0.0

        return {
            "forecast_hours": 6,
            "pressure": [last(data.get("pressure", []))] * 6,
            "temperature": [last(data.get("temperature", []))] * 6,
            "temperature_dew_point": [last(data.get("temperature_dew_point", []))] * 6,
            "relative_humidity": [last(data.get("relative_humidity", []))] * 6,
            "wind_speed": [last(data.get("wind_speed", []))] * 6,
            "wind_direction": [last(data.get("wind_direction", []))] * 6,
            "confidence_score": 0.5
        }

    # =========================
    # PREP INPUT
    # =========================
    @staticmethod
    def _prepare_input(data):
        seq_len = ShortTermWeatherPredictionService.SEQ_LEN
        X = []

        for f in ShortTermWeatherPredictionService.FEATURES:
            values = data.get(f, [])

            if not values:
                values = [0.0] * seq_len

            if len(values) < seq_len:
                values += [values[-1]] * (seq_len - len(values))
            else:
                values = values[:seq_len]

            X.append(values)

        return np.array(X, dtype=np.float32).T

    # =========================
    # PREDICT
    # =========================
    @staticmethod
    def predict(data: Dict[str, List[float]]) -> Dict:
        try:
            model = ShortTermWeatherPredictionService.load_model()
            scaler = ShortTermWeatherPredictionService.load_scaler()

            if model is None:
                return ShortTermWeatherPredictionService._fallback(data)

            X = ShortTermWeatherPredictionService._prepare_input(data)

            if scaler:
                try:
                    X = scaler.transform(X)
                except Exception as e:
                    logger.warning(f"Scaling failed: {e}")

            X = np.expand_dims(X, axis=0)

            forecast = model.predict(X, verbose=0)[0]

            if scaler:
                try:
                    forecast = scaler.inverse_transform(forecast)
                except:
                    pass

            return {
                "forecast_hours": 6,
                "pressure": forecast[:, 0].tolist(),
                "temperature": forecast[:, 1].tolist(),
                "temperature_dew_point": forecast[:, 2].tolist(),
                "relative_humidity": forecast[:, 3].tolist(),
                "wind_speed": forecast[:, 4].tolist(),
                "wind_direction": forecast[:, 5].tolist(),
                "confidence_score": 0.86
            }

        except Exception as e:
            logger.error(f"Prediction error: {e}")
            return ShortTermWeatherPredictionService._fallback(data)
