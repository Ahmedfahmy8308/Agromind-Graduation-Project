# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import joblib
import numpy as np
from pathlib import Path
import pandas as pd

WEIGHTS_DIR = Path(__file__).resolve().parent / "weights"

# Features the user provides (8)
FEATURE_NAMES: list[str] = [
    "DC_POWER", "IRRADIATION", "AMBIENT_TEMPERATURE", "MODULE_TEMPERATURE",
    "hour", "day", "month", "weekday",
]

# Full 11-feature order expected by the scaler / model
_MODEL_FEATURES = [
    "DC_POWER", "AC_POWER", "DAILY_YIELD", "TOTAL_YIELD",
    "AMBIENT_TEMPERATURE", "MODULE_TEMPERATURE", "IRRADIATION",
    "hour", "day", "month", "weekday",
]

_model = None
_scaler_X = None
_scaler_y = None


def _load():
    global _model, _scaler_X, _scaler_y
    if _model is not None:
        return
    import tensorflow as tf
    from tensorflow.keras.models import load_model

    class PatchedAttention(tf.keras.layers.Attention):
        def __init__(self, **kwargs):
            if "score_mode" in kwargs:
                if callable(kwargs["score_mode"]):
                    kwargs["score_mode"] = "dot"
                elif not isinstance(kwargs["score_mode"], str):
                    kwargs["score_mode"] = "dot"
            super().__init__(**kwargs)

    _model = load_model(
        str(WEIGHTS_DIR / "solar_gru_attention_model.h5"),
        custom_objects={"Attention": PatchedAttention},
        compile=False
    )
    _scaler_X = joblib.load(WEIGHTS_DIR / "scaler_X.save")
    _scaler_y = joblib.load(WEIGHTS_DIR / "scaler_y.save")


async def predict(sequence: list[list[float]]) -> dict:
    """Predict DC power output from 24 timesteps of solar data.

    The user supplies 8 features per row:
        DC_POWER, IRRADIATION, AMBIENT_TEMPERATURE, MODULE_TEMPERATURE,
        hour, day, month, weekday

    The service inserts AC_POWER=0, DAILY_YIELD=0, TOTAL_YIELD=0 and
    reorders to the 11-feature layout the model was trained on.
    """
    _load()
    user_arr = np.array(sequence, dtype=np.float32)  # (24, 8)

    # Map user columns → model columns, filling missing ones with 0
    full = np.zeros((user_arr.shape[0], len(_MODEL_FEATURES)), dtype=np.float32)
    user_to_idx = {name: i for i, name in enumerate(FEATURE_NAMES)}
    for model_idx, col in enumerate(_MODEL_FEATURES):
        if col in user_to_idx:
            full[:, model_idx] = user_arr[:, user_to_idx[col]]
        # else stays 0 (AC_POWER, DAILY_YIELD, TOTAL_YIELD)

    # Convert to DataFrame with column names to match scaler's expectations
    full_df = pd.DataFrame(full, columns=_MODEL_FEATURES)

    # Scale the data
    scaled = _scaler_X.transform(full_df)
    X = scaled.reshape(1, 24, len(_MODEL_FEATURES))
    pred = _model.predict(X, verbose=0)
    dc_power = _scaler_y.inverse_transform(pred.reshape(-1, 1))
    return {
        "predicted_dc_power_kw": round(float(dc_power[0, 0]) / 1000, 4),
    }
