# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import joblib
import numpy as np
from pathlib import Path
import pandas as pd

WEIGHTS_DIR = Path(__file__).resolve().parent / "weights"

FEATURE_NAMES: list[str] = [
    "PowerConsumption_Zone1", "PowerConsumption_Zone2", "PowerConsumption_Zone3",
]

_model = None
_scaler = None


def _load():
    global _model, _scaler
    if _model is not None:
        return
    from tensorflow.keras.models import load_model
    _model = load_model(str(WEIGHTS_DIR / "power_cosumptiom_gru.h5"), compile=False)
    _scaler = joblib.load(WEIGHTS_DIR / "power_scaler.pkl")


async def predict(sequence: list[list[float]], hours_ahead: int = 1) -> dict:
    """Predict total energy consumption from 24 hours of historical data.

    The model was trained on a single feature: PowerConsumption_Total
    (sum of Zone1 + Zone2 + Zone3). The API accepts the 3 zone values
    per row, sums them, scales, and feeds to the GRU.

    Args:
        sequence: 24 rows × 3 features (Zone1, Zone2, Zone3)
        hours_ahead: Number of hours to forecast (recursive)
    """
    _load()
    arr = np.array(sequence)
    totals = arr.sum(axis=1).reshape(-1, 1)

    # Convert to DataFrame with column names to match scaler's expectations
    totals_df = pd.DataFrame(totals, columns=["PowerConsumption_Total"])

    # Scale the data
    scaled = _scaler.transform(totals_df)
    current_seq = scaled.reshape(1, 24, 1)

    predictions = []
    for h in range(hours_ahead):
        pred = _model.predict(current_seq, verbose=0)
        pred_val = float(pred[0][0])

        # Inverse transform and take the absolute value of the result
        original_val = abs(_scaler.inverse_transform([[pred_val]])[0, 0])
        predictions.append({
            "hour": h + 1,
            "predicted_consumption_kw": round(original_val/1000, 4),
        })

        new_step = np.array([[[pred_val]]])
        current_seq = np.concatenate([current_seq[:, 1:, :], new_step], axis=1)

    return {
        "forecast_hours": hours_ahead,
        "predictions": predictions,
    }
