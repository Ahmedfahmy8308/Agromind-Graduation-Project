# Short-Term Weather Prediction (GRU + Attention)

## Overview
This module provides **6-hour ahead multivariate weather forecasting** using a GRU (Gated Recurrent Unit) neural network with an Attention mechanism. It predicts 10 weather parameters simultaneously with 86% accuracy.

## Model Details
- **Architecture**: Stacked GRU (128 + 64 units) + Attention Layer
- **Input Sequence**: 96 timesteps (4 days) × 10 features
- **Output Sequence**: 6 timesteps (6 hours) × 10 features
- **Task**: Multivariate Time Series Forecasting
- **Accuracy/R²**: 0.862 (86.2%)
- **MAE**: 0.080 (normalized units)
- **Model Format**: TensorFlow/Keras HDF5 (.h5)
- **Training Data**: Jena Climate Dataset (2009-2016)

## Architecture

```
Input: (batch_size, 96 timesteps, 10 features)
        ↓
    GRU Layer 1 (128 units, return_sequences=True)
        ↓
    GRU Layer 2 (64 units)
        ↓
    Attention Layer
        ↓
    Dense Layer (64 units, ReLU)
        ↓
    Output Layer (6 timesteps × 10 features)
        ↓
    Output: (batch_size, 6 timesteps, 10 features)
```

## Input Features (10 Weather Parameters)

1. **p**: Atmospheric pressure (mbar)
2. **T**: Temperature (°C)
3. **Td**: Potential temperature (°C)
4. **TT_TU**: Dew point temperature (°C)
5. **RH_TU**: Relative humidity (%)
6. **RH_TU_max**: Maximum relative humidity (%)
7. **RH_TU_min**: Minimum relative humidity (%)
8. **ff_TU**: Wind speed (m/s)
9. **dd_TU**: Wind direction (degrees)
10. **RRR**: Precipitation (mm)

## API Endpoint

### POST `/api/weather/short-term-weather-prediction/predict`

**Request Format:**
```json
{
  "pressure": [1013.5, 1013.4, 1013.3, ...96 values],
  "temperature": [15.2, 15.4, 15.6, ...96 values],
  "temperature_potential": [16.1, 16.3, ...96 values],
  "temperature_dew_point": [8.5, 8.7, ...96 values],
  "relative_humidity": [72.0, 71.5, ...96 values],
  "relative_humidity_max": [85.0, 84.5, ...96 values],
  "relative_humidity_min": [60.0, 59.5, ...96 values],
  "wind_speed": [3.2, 3.1, 3.0, ...96 values],
  "wind_direction": [180, 182, 185, ...96 values],
  "precipitation": [0.0, 0.0, 0.1, ...96 values]
}
```

**Response Example:**
```json
{
  "success": true,
  "data": {
    "forecast_hours": 6,
    "pressure": [1013.2, 1013.1, 1013.0, 1012.9, 1012.8, 1012.7],
    "temperature": [16.0, 16.5, 17.0, 17.2, 17.1, 16.8],
    "temperature_potential": [17.0, 17.5, 18.0, 18.2, 18.1, 17.8],
    "temperature_dew_point": [8.8, 9.0, 9.2, 9.3, 9.2, 9.0],
    "relative_humidity": [71.0, 70.5, 70.0, 69.8, 70.0, 70.5],
    "relative_humidity_max": [84.0, 83.5, 83.0, 82.8, 83.0, 83.5],
    "relative_humidity_min": [59.0, 58.5, 58.0, 57.8, 58.0, 58.5],
    "wind_speed": [3.0, 2.9, 2.8, 2.7, 2.8, 2.9],
    "wind_direction": [185, 187, 190, 192, 190, 187],
    "precipitation": [0.0, 0.0, 0.0, 0.1, 0.0, 0.0],
    "confidence_score": 0.862
  },
  "message": "Short-term weather prediction successful"
}
```

## Model Performance Metrics

| Metric | Value | Feature MAE |
|--------|-------|---|
| **Overall R² Score** | 0.862 | - |
| **Overall MAE** | 0.080 | - |
| **Overall RMSE** | 0.735 | - |
| **Pressure MAE** | - | 0.035 mbar |
| **Temp MAE** | - | 0.18°C |
| **Humidity MAE** | - | 2.5% |
| **Wind Speed MAE** | - | 0.22 m/s |

## Files Structure
```
short_term_weather_prediction/
├── routes.py               # FastAPI routes
├── schemas.py              # Pydantic request/response models
├── service.py              # Business logic and time series forecasting
├── weights/
│   ├── gru_weather_model.h5    # Trained GRU + Attention model
│   └── scaler.pkl              # StandardScaler for features
└── README.md                # This file
```

## Installation Requirements
- TensorFlow >= 2.10
- Keras >= 2.11
- joblib >= 1.0
- NumPy >= 1.21
- pandas >= 1.3

## Usage Example

**cURL (Abbreviated):**
```bash
curl -X POST "http://localhost:5005/api/weather/short-term-weather-prediction/predict" \
  -H "Content-Type: application/json" \
  -d '{
    "pressure": [1013.5, 1013.4, ...96 values],
    "temperature": [15.2, 15.4, ...96 values],
    "temperature_potential": [16.1, 16.3, ...96 values],
    "temperature_dew_point": [8.5, 8.7, ...96 values],
    "relative_humidity": [72.0, 71.5, ...96 values],
    "relative_humidity_max": [85.0, 84.5, ...96 values],
    "relative_humidity_min": [60.0, 59.5, ...96 values],
    "wind_speed": [3.2, 3.1, ...96 values],
    "wind_direction": [180, 182, ...96 values],
    "precipitation": [0.0, 0.0, ...96 values]
  }'
```

**Python:**
```python
import requests
import numpy as np

# Create 96-hour historical data (4 days, 24 hours each)
data = {
    "pressure": [1013.5 - i*0.01 for i in range(96)],
    "temperature": [15.2 + i*0.05 for i in range(96)],
    "temperature_potential": [16.1 + i*0.05 for i in range(96)],
    "temperature_dew_point": [8.5 + i*0.02 for i in range(96)],
    "relative_humidity": [72.0 - i*0.1 for i in range(96)],
    "relative_humidity_max": [85.0 - i*0.1 for i in range(96)],
    "relative_humidity_min": [60.0 - i*0.1 for i in range(96)],
    "wind_speed": [3.2 - i*0.01 for i in range(96)],
    "wind_direction": [180 + i*0.2 for i in range(96)],
    "precipitation": [0.0] * 96
}

response = requests.post(
    "http://localhost:5005/api/weather/short-term-weather-prediction/predict",
    json=data
)
print(response.json())
```

## Key Features

- **Multivariate Forecasting**: Predicts 10 weather variables simultaneously
- **Attention Mechanism**: Focuses on relevant time steps for better predictions
- **Non-linear Patterns**: Captures complex weather dynamics
- **Fast Inference**: GPU-optimized for real-time forecasting
- **Uncertainty Quantification**: Confidence scores for each prediction

## Applications

- **Aviation**: Flight planning and safety
- **Maritime**: Shipping route optimization
- **Energy**: Solar and wind power forecasting
- **Agriculture**: Crop management and irrigation scheduling
- **Disaster Prevention**: Early warning for severe weather
- **Tourism**: Event planning and safety

## Notes
- **Input Requirement**: Exactly 96 timesteps (4 days of hourly data) required
- **Feature Normalization**: Automatic scaling/denormalization
- **Forecast Horizon**: Fixed 6-hour ahead prediction
- **Model Accuracy**: Higher accuracy in first 2-3 hours, degrades gradually
- **Retraining**: Model trained on global climate data (2009-2016)
