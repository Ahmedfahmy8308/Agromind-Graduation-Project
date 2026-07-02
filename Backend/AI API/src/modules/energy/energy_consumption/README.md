# Farm Energy Consumption Prediction — GRU

## Overview

Forecasts **total farm energy consumption** using a **GRU (Gated Recurrent Unit)** neural network. The model takes 24 hours of historical power consumption and environmental data and predicts energy consumption for the next 1–48 hours recursively.

## Dataset

Historical power consumption data with zone-level breakdowns and environmental features (temperature, humidity, wind speed, solar radiation flows).

## Model Details

| Property             | Value                                          |
| -------------------- | ---------------------------------------------- |
| **Algorithm**        | GRU (Gated Recurrent Unit)                     |
| **Framework**        | TensorFlow / Keras                             |
| **Accuracy**         | ~99.8%                                         |
| **Input Shape**      | `(batch_size, 24, 8)` — 24 timesteps × 8 features |
| **Output Shape**     | `(batch_size, 1)` per forward pass             |
| **Weight File**      | `power_cosumptiom_gru.h5` (0.2 MB)            |
| **Scaler**           | `power_scaler.pkl` (MinMaxScaler)              |

### Architecture

- **GRU Layer** — captures temporal patterns in past consumption
- **Dropout Layer** — reduces overfitting
- **Dense Layer** — outputs predicted consumption for the next timestep

## Input Features (8)

| Feature                    | Type       | Description                              | Mandatory |
| -------------------------- | ---------- | ---------------------------------------- | --------- |
| `PowerConsumption_Zone1`   | float (kW) | Power consumption in zone 1              | ✅        |
| `PowerConsumption_Zone2`   | float (kW) | Power consumption in zone 2              | ✅        |
| `PowerConsumption_Zone3`   | float (kW) | Power consumption in zone 3              | ✅        |
| `Temperature`              | float (°C) | Ambient temperature                      | ⚠️ Optional |
| `Humidity`                 | float (%)  | Ambient humidity                         | ⚠️ Optional |
| `WindSpeed`                | float (m/s)| Wind speed                               | ⚠️ Optional |
| `GeneralDiffuseFlows`      | float      | General diffuse solar radiation          | ⚠️ Optional |
| `DiffuseFlows`             | float      | Diffuse solar radiation                  | ⚠️ Optional |

> The model expects **24 consecutive time steps** (last 24 measurements). Optional features can be filled with zeros if missing.

## API Endpoints

### `POST /api/energy/energy-consumption/`

Forecast energy consumption from 24 hours of historical data.

**Request Body (JSON):**

```json
{
  "sequence": [
    [34000, 26000, 22000, 6.1, 73.0, 0.08, 480, 560],
    [33800, 25900, 21800, 6.0, 74.0, 0.09, 470, 550],
    "... (24 rows total)"
  ],
  "hours_ahead": 6
}
```

**Response:**

```json
{
  "forecast_hours": 6,
  "predictions": [
    { "hour": 1, "predicted_consumption_kw": 34125.5678 },
    { "hour": 2, "predicted_consumption_kw": 34089.1234 }
  ]
}
```

### `GET /api/energy/energy-consumption/features`

Returns feature names and required sequence length (24).

## Files

```
energy_consumption/
├── __init__.py
├── routes.py          # POST forecast + GET features
├── schemas.py         # Request & Response schemas
├── service.py         # GRU model loading & recursive prediction
├── weights/
│   ├── power_cosumptiom_gru.h5    # Trained GRU model (0.2 MB)
│   └── power_scaler.pkl           # Feature scaler
└── README.md
```

## How It Works

1. Client sends 24 rows × 8 features (raw values) and `hours_ahead` (1–48).
2. Input is scaled using the saved `MinMaxScaler`.
3. Reshaped to `(1, 24, 8)` for the GRU model.
4. **Recursive forecasting**: For each future hour:
   - Model predicts the next value.
   - Prediction is inverse-transformed to get real kW.
   - The prediction is appended to the input sequence (sliding window) for the next step.
5. All hourly forecasts are returned.

## Dependencies

- `tensorflow` — Keras GRU model
- `joblib` — Scaler deserialization
- `numpy` — Array operations
