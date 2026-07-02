# Fish Growth Prediction (LightGBM)

## Overview
This module provides **fish weight prediction** using a machine learning regression model trained on physical fish measurements. It predicts fish weight from 5 basic dimensions, engineered numeric features, and species one-hot columns from training.

## Model Details
- **Algorithm**: LightGBM (Gradient Boosting Machine)
- **Task**: Regression (Continuous Value Prediction)
- **R² Score**: 0.982 (98.2% variance explained)
- **Input**: 5 basic measurements + optional species, transformed to the full training feature schema
- **Output**: Predicted fish weight in grams
- **Model Format**: Joblib pickle (.pkl)

## Input Features

### Basic Measurements (required, cm)
1. **Length1**: Total body length
2. **Length2**: Head to dorsal fin length
3. **Length3**: Head to end of tail fin length
4. **Height**: Maximum body height/depth
5. **Width**: Maximum body width

### Optional Field
6. **species**: Fish species name used to populate one-hot encoded `Species_*` model columns (for example: `Bream`, `Roach`, `Pike`)

### Engineered Features (automatically calculated)
1. **length_avg**: Average of the three length measurements
2. **length_height_ratio**: Length1 / Height ratio
3. **length_width_ratio**: Length1 / Width ratio
4. **volume**: Estimated body volume (Length1 × Height × Width)
5. **length_height_interaction**: Length1 × Height (interaction term)

### Model Feature Count
- The trained model expects **17 columns** (10 numeric + 7 one-hot species columns).
- Missing species is supported; species dummy columns default to 0, which maps to the training baseline category.

## API Endpoint

### POST `/api/aquaculture/fish-growth-prediction/predict`

**Request Format:**
```json
{
  "length1": 25.5,
  "length2": 24.3,
  "length3": 26.1,
  "height": 10.2,
  "width": 8.5,
  "species": "Bream"
}
```

**Response Example:**
```json
{
  "success": true,
  "data": {
    "predicted_weight": 256.7,
    "weight_unit": "grams",
    "confidence_interval": {
      "lower": 243.865,
      "upper": 269.535
    }
  },
  "message": "Fish growth prediction successful"
}
```

## Files Structure
```
fish_growth_prediction/
├── __init__.py              # Module initialization
├── routes.py                # FastAPI routes
├── schemas.py               # Pydantic request/response models
├── service.py               # Business logic and feature engineering
├── weights/
│   ├── fish_weight_model.pkl    # Trained LightGBM model
│   ├── model_features.pkl       # Feature order specification
│   └── (optional) class_names.txt
└── README.md                # This file
```

## Installation Requirements
- lightgbm >= 3.3
- joblib >= 1.0
- NumPy >= 1.21
- pandas >= 1.3

## Usage Example

**cURL:**
```bash
curl -X POST "http://localhost:5005/api/aquaculture/fish-growth-prediction/predict" \
  -H "Content-Type: application/json" \
  -d '{
    "length1": 25.5,
    "length2": 24.3,
    "length3": 26.1,
    "height": 10.2,
    "width": 8.5
  }'
```

**Python:**
```python
import requests

data = {
    "length1": 25.5,
    "length2": 24.3,
    "length3": 26.1,
    "height": 10.2,
  "width": 8.5,
  "species": "Bream"
}

response = requests.post(
    "http://localhost:5005/api/aquaculture/fish-growth-prediction/predict",
    json=data
)
print(response.json())
```

## Model Performance
- **R² Score**: 0.982 (Excellent fit)
- **Training Data**: Kaggle Fish Weight Prediction Dataset
- **Feature Count**: 17 (10 numeric + species one-hot columns)
- **Prediction Confidence**: Typically ±5% confidence interval

## Typical Weight Ranges (Examples)
- **Small fish** (Length1: 15-20cm): 50-150g
- **Medium fish** (Length1: 20-30cm): 150-400g
- **Large fish** (Length1: 30-40cm): 400-1000g

## Notes
- **Feature Engineering**: Numeric features are automatically calculated from input measurements and then aligned to the saved training feature order
- **Unit Consistency**: All measurements should be in centimeters (cm)
- **Confidence Interval**: Provides ±5% range around prediction
- **Model Validation**: R²=0.982 indicates highly reliable predictions
- **Error Handling**: Invalid input values are validated before processing
