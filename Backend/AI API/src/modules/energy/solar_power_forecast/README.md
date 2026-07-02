# Solar Power Generation Forecast — GRU with Attention

## Overview

Predicts **DC power output** of a solar plant using a **GRU with Attention mechanism**. The model takes 24 timesteps of solar irradiation, temperature, and cyclical time features to forecast power generation.

## Dataset

Solar power generation and weather sensor data from a real solar plant, including irradiation, ambient/module temperatures, and power output readings.

## Model Details

| Property             | Value                                            |
| -------------------- | ------------------------------------------------ |
| **Algorithm**        | GRU with Attention Mechanism                     |
| **Framework**        | TensorFlow / Keras                               |
| **Accuracy**         | ~89%                                             |
| **Input Shape**      | `(batch_size, 24, 7)` — 24 timesteps × 7 features |
| **Output Shape**     | `(batch_size, 1)` — DC power in kW               |
| **Weight File**      | `solar_gru_attention_model.h5` (0.3 MB)          |
| **Scalers**          | `scaler_X.save` (feature scaler), `scaler_y.save` (target scaler) |

### Architecture

- **GRU Layer** — captures temporal patterns in past DC power and weather features
- **Attention Layer** — focuses on the most relevant time steps in the sequence
- **Fully Connected Layer** — outputs the predicted DC power for 1 hour ahead

## Input Features (7)

| Feature               | Type          | Description                         | Mandatory  |
| --------------------- | ------------- | ----------------------------------- | ---------- |
| `IRRADIATION`         | float (W/m²)  | Solar irradiation level             | ✅         |
| `AMBIENT_TEMPERATURE` | float (°C)    | Ambient temperature at the plant    | ✅         |
| `MODULE_TEMPERATURE`  | float (°C)    | Solar panel module temperature      | ✅         |
| `hour_sin`            | float         | Sine-encoded hour of day            | ✅         |
| `hour_cos`            | float         | Cosine-encoded hour of day          | ✅         |
| `month_sin`           | float         | Sine-encoded month of year          | ✅         |
| `month_cos`           | float         | Cosine-encoded month of year        | ✅         |

> The model expects **24 consecutive time steps** of historical data for accurate prediction.

### Cyclical Time Encoding

Time features are encoded as sine/cosine pairs to preserve cyclical relationships:
- **Hour**: `hour_sin = sin(2π × hour / 24)`, `hour_cos = cos(2π × hour / 24)`
- **Month**: `month_sin = sin(2π × month / 12)`, `month_cos = cos(2π × month / 12)`

## API Endpoints

### `POST /api/energy/solar-power/`

Predict solar DC power output from 24 timesteps of data.

**Request Body (JSON):**

```json
{
  "sequence": [
    [0.28, 29.5, 48.2, 0.866, 0.5, 0.5, 0.866],
    [0.35, 30.1, 50.0, 0.707, 0.707, 0.5, 0.866],
    "... (24 rows total)"
  ]
}
```

**Response:**

```json
{
  "predicted_dc_power_kw": 3456.7891
}
```

### `GET /api/energy/solar-power/features`

Returns feature names and required sequence length (24).

## Files

```
solar_power_forecast/
├── __init__.py
├── routes.py          # POST forecast + GET features
├── schemas.py         # Request & Response schemas
├── service.py         # GRU+Attention model loading & prediction
├── weights/
│   ├── solar_gru_attention_model.h5    # Trained GRU+Attention model (0.3 MB)
│   ├── scaler_X.save                  # Feature scaler (input normalization)
│   └── scaler_y.save                  # Target scaler (output denormalization)
└── README.md
```

## How It Works

1. Client sends 24 rows × 7 features (raw values) in a JSON body.
2. Features are scaled using the saved `scaler_X`.
3. Reshaped to `(1, 24, 7)` for the GRU model.
4. GRU with Attention mechanism produces a prediction.
5. Output is inverse-transformed using `scaler_y` to get the DC power in kW.
6. The predicted value is returned.

## Dependencies

- `tensorflow` — Keras GRU model with attention
- `joblib` — Scaler deserialization
- `numpy` — Array operations
