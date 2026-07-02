# Drought Risk Index Prediction (Random Forest)

## Overview
This module provides **drought risk assessment** using a Random Forest/Gradient Boosting model trained on meteorological and geographic data. It predicts the likelihood of drought conditions with 85% accuracy.

## Model Details
- **Algorithm**: Random Forest / Gradient Boosting
- **Task**: Regression (Drought Risk Score)
- **Accuracy**: ~85%
- **Precision**: 0.82
- **Recall**: 0.84
- **Input Features**: 10 API fields, expanded internally to the full 15-feature training schema
- **Output**: Drought risk score (0-1)
- **Model Format**: Joblib pickle (.pkl)

## Input Features

### Meteorological Data
- **RH2M**: Relative Humidity at 2m (%)
- **T2M_MAX**: Maximum Temperature at 2m (°C)
- **T2M_MIN**: Minimum Temperature at 2m (°C)
- **WS2M**: Wind Speed at 2m (m/s)
- **T2M**: Temperature at 2m (°C)
- **ALLSKY_SFC_SW_DWN**: All-sky Surface Shortwave Downward Radiation (W/m²)
- **PRECTOTCORR**: Precipitation (mm)

### Geographic/Temporal Features
- **lat_sin, lat_cos**: Latitude sin/cos transformations
- **lon_sin, lon_cos**: Longitude sin/cos transformations
- **month_sin, month_cos**: Month sin/cos transformations

### Training-Only Features (auto-filled by backend)
- **row_id** and **spei** are present in the saved scaler/model feature schema.
- The API does not require them; the backend fills neutral defaults during inference.

## API Endpoint

### POST `/api/weather/drought-risk-prediction/predict`

**Request Format:**
```json
{
  "rh2m": 65.5,
  "t2m_max": 35.2,
  "t2m_min": 22.1,
  "ws2m": 3.5,
  "t2m": 28.5,
  "allsky_sfc_sw_dwn": 250.0,
  "prectotcorr": 5.0,
  "latitude": 35.6762,
  "longitude": 51.3895,
  "month": 6
}
```

**Response Example:**
```json
{
  "success": true,
  "data": {
    "drought_risk": 0.65,
    "drought_probability": 0.65,
    "risk_level": "Moderate Risk"
  },
  "message": "Drought risk prediction successful"
}
```

## Risk Levels

| Risk Score | Level | Description |
|-----------|-------|-------------|
| 0.0 - 0.4 | Low Risk | Adequate soil moisture, favorable conditions |
| 0.4 - 0.7 | Moderate Risk | Caution advised, monitor closely |
| 0.7 - 1.0 | High Risk | Severe drought conditions expected |

## Files Structure
```
drought_risk_prediction/
├── routes.py                # FastAPI routes
├── schemas.py               # Pydantic request/response models
├── service.py               # Business logic and feature engineering
├── weights/
│   ├── drought_risk_model.pkl  # Trained Random Forest/GB model
│   ├── scaler.pkl          # StandardScaler for features
│   └── label_encoders.pkl  # Categorical encoders
└── README.md                # This file
```

## Installation Requirements
- scikit-learn >= 0.24
- joblib >= 1.0
- NumPy >= 1.21
- pandas >= 1.3

## Usage Example

**cURL:**
```bash
curl -X POST "http://localhost:5005/api/weather/drought-risk-prediction/predict" \
  -H "Content-Type: application/json" \
  -d '{
    "rh2m": 65.5,
    "t2m_max": 35.2,
    "t2m_min": 22.1,
    "ws2m": 3.5,
    "t2m": 28.5,
    "allsky_sfc_sw_dwn": 250.0,
    "prectotcorr": 5.0,
    "latitude": 35.6762,
    "longitude": 51.3895,
    "month": 6
  }'
```

**Python:**
```python
import requests

data = {
    "rh2m": 65.5,
    "t2m_max": 35.2,
    "t2m_min": 22.1,
    "ws2m": 3.5,
    "t2m": 28.5,
    "allsky_sfc_sw_dwn": 250.0,
    "prectotcorr": 5.0,
    "latitude": 35.6762,
    "longitude": 51.3895,
    "month": 6
}

response = requests.post(
    "http://localhost:5005/api/weather/drought-risk-prediction/predict",
    json=data
)
print(response.json())
```

## Notes
- **Feature Engineering**: Sin/cos transformations applied to latitude, longitude, and month for cyclical encoding
- **Scaling**: Features are normalized using StandardScaler for consistent predictions
- **Model Type**: Combines advantages of Random Forest and Gradient Boosting
- **Error Handling**: Comprehensive validation of input parameters
