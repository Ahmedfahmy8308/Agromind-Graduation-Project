# Rainfall Intensity Prediction (XGBoost)

## Overview
This module provides **rainfall intensity forecasting** using an XGBoost regression model with advanced feature engineering. It achieves 93% R² accuracy in predicting precipitation amounts.

## Model Details
- **Algorithm**: XGBoost Regression
- **R² Score**: 0.93 (93% variance explained)
- **MAE**: 47.46 mm
- **RMSE**: 89.67 mm
- **Input Features**: 6 basic + engineered lag/rolling features
- **Output**: Precipitation amount (mm)
- **Model Format**: Joblib pickle (.pkl)

## Input Features

### Basic Weather Parameters
- **Year**: Year of prediction
- **Month**: Month (1-12)
- **Day**: Day of month (1-31)
- **Temperature**: Air temperature (°C)
- **Relative Humidity**: Relative humidity (%)
- **Specific Humidity**: Specific humidity (g/kg)

### Engineered Features (Automatic)
- Lag features (1h, 6h, 24h precipitation)
- Rolling averages (3h, 6h, 12h, 24h)
- Temporal cyclical features (hour, day of week, month)

## API Endpoint

### POST `/api/weather/rainfall-intensity-prediction/predict`

**Request Format:**
```json
{
  "year": 2024,
  "month": 6,
  "day": 15,
  "temperature": 28.5,
  "relative_humidity": 72.0,
  "specific_humidity": 15.5
}
```

**Response Example:**
```json
{
  "success": true,
  "data": {
    "predicted_precipitation": 35.8,
    "precipitation_unit": "mm",
    "intensity_level": "Moderate Rainfall",
    "confidence_interval": {
      "lower": 30.43,
      "upper": 41.17
    }
  },
  "message": "Rainfall intensity prediction successful"
}
```

## Rainfall Intensity Classification

| Precipitation | Level | Description |
|--------------|-------|-------------|
| 0 - 5 mm | No/Trace Rainfall | Negligible precipitation |
| 5 - 25 mm | Light Rainfall | Drizzle to light rain |
| 25 - 50 mm | Moderate Rainfall | Moderate intensity rain |
| > 50 mm | Heavy Rainfall | Heavy downpour, flooding risk |

## Files Structure
```
rainfall_intensity_prediction/
├── routes.py               # FastAPI routes
├── schemas.py              # Pydantic request/response models
├── service.py              # Business logic and feature engineering
├── weights/
│   ├── rainfall_model.pkl      # Trained XGBoost model
│   ├── scaler.pkl             # StandardScaler for features
│   └── feature_names.pkl       # Feature order specification
└── README.md                # This file
```

## Installation Requirements
- xgboost >= 1.5
- scikit-learn >= 0.24
- joblib >= 1.0
- NumPy >= 1.21
- pandas >= 1.3

## Usage Example

**cURL:**
```bash
curl -X POST "http://localhost:5005/api/weather/rainfall-intensity-prediction/predict" \
  -H "Content-Type: application/json" \
  -d '{
    "year": 2024,
    "month": 6,
    "day": 15,
    "temperature": 28.5,
    "relative_humidity": 72.0,
    "specific_humidity": 15.5
  }'
```

**Python:**
```python
import requests

data = {
    "year": 2024,
    "month": 6,
    "day": 15,
    "temperature": 28.5,
    "relative_humidity": 72.0,
    "specific_humidity": 15.5
}

response = requests.post(
    "http://localhost:5005/api/weather/rainfall-intensity-prediction/predict",
    json=data
)
print(response.json())
```

## Model Performance

- **R² Score**: 0.93 (Excellent)
- **Mean Absolute Error**: 47.46 mm
- **Root Mean Squared Error**: 89.67 mm
- **Training Data**: Kaggle Rainfall Time-series Dataset

## Applications

- **Agricultural Planning**: Optimize irrigation and crop planning
- **Flood Prevention**: Anticipate heavy rainfall events
- **Water Resource Management**: Plan water collection and storage
- **Traffic Management**: Adjust road conditions and safety measures
- **Event Planning**: Schedule outdoor activities appropriately

## Notes
- **Feature Engineering**: Automatic lag and rolling average calculations
- **Temporal Knowledge**: Incorporates seasonal and temporal patterns
- **Confidence Intervals**: ±15% confidence range around predictions
- **Real-time Ready**: Fast inference suitable for operational systems
- **Dataset**: Trained on Jena Climate Dataset with global weather patterns
