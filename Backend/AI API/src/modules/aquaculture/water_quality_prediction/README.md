# Water Quality Prediction (LightGBM)

## Overview
This module provides **water quality classification** for aquaculture systems using a LightGBM classification model trained on 14 water quality parameters. It classifies water conditions into three levels: Poor, Moderate, or Good.

## Model Details
- **Algorithm**: LightGBM (Gradient Boosting Machine)
- **Task**: Multi-class Classification
- **Accuracy**: 99.5%
- **Input Features**: 14 water quality parameters
- **Output Classes**: 3 (Poor, Moderate, Good)
- **Model Format**: Joblib pickle (.pkl)
- **Feature Scaling**: StandardScaler (scaler_final.pkl)

## Input Features (14 Parameters)

1. **Temperature** - Water temperature (°C)
2. **Turbidity** - Water clarity (NTU)
3. **Dissolved Oxygen (DO)** - Oxygen level (mg/L)
4. **BOD** - Biochemical Oxygen Demand (mg/L)
5. **CO2** - Carbon Dioxide level (mg/L)
6. **pH** - Acidity/alkalinity level
7. **Alkalinity** - Water alkalinity (mg/L CaCO3)
8. **Hardness** - Total hardness (mg/L)
9. **Calcium** - Calcium concentration (mg/L)
10. **Ammonia** - Ammonia level (mg/L)
11. **Nitrite** - Nitrite concentration (mg/L)
12. **Phosphorus** - Phosphorus level (mg/L)
13. **H2S** - Hydrogen Sulfide level (mg/L)
14. **Plankton** - Plankton count

## API Endpoint

### POST `/api/aquaculture/water-quality-prediction/predict`

**Request Format:**
```json
{
  "temperature": 28.5,
  "turbidity": 2.1,
  "dissolved_oxygen": 7.2,
  "bod": 1.8,
  "co2": 0.45,
  "ph": 7.4,
  "alkalinity": 120.0,
  "hardness": 85.0,
  "calcium": 45.0,
  "ammonia": 0.02,
  "nitrite": 0.01,
  "phosphorus": 0.5,
  "h2s": 0.0,
  "plankton": 15000
}
```

**Response Example:**
```json
{
  "success": true,
  "data": {
    "predicted_quality": "Good",
    "quality_level": 2,
    "confidence": 0.9876,
    "probabilities": {
      "Poor": 0.0089,
      "Moderate": 0.0035,
      "Good": 0.9876
    }
  },
  "message": "Water quality prediction successful"
}
```

## Quality Categories

### Good (Level 2)
- Optimal conditions for aquaculture
- All parameters within ideal ranges
- Suitable for all aquatic species
- Typical characteristics:
  - DO: 6-9 mg/L
  - pH: 6.5-8.0
  - Turbidity: < 5 NTU
  - Ammonia: < 0.1 mg/L
  - Nitrite: < 0.1 mg/L

### Moderate (Level 1)
- Acceptable but suboptimal conditions
- Some parameters outside ideal ranges
- May limit species compatibility
- Requires monitoring
- Typical characteristics:
  - DO: 4-6 mg/L or 9-12 mg/L
  - pH: 6.0-6.5 or 8.0-8.5
  - Turbidity: 5-10 NTU
  - Ammonia: 0.1-0.5 mg/L

### Poor (Level 0)
- Unsuitable for most aquaculture
- Multiple parameters out of range
- Requires immediate action
- Risk of fish/shrimp mortality
- Typical characteristics:
  - DO: < 4 mg/L or > 12 mg/L
  - pH: < 6.0 or > 8.5
  - Turbidity: > 10 NTU
  - Ammonia: > 0.5 mg/L
  - H2S: > 0.0 mg/L

## Files Structure
```
water_quality_prediction/
├── __init__.py              # Module initialization
├── routes.py                # FastAPI routes
├── schemas.py               # Pydantic request/response models
├── service.py               # Business logic and feature scaling
├── weights/
│   ├── model_final.pkl      # Trained LightGBM model
│   ├── scaler_final.pkl     # StandardScaler for feature normalization
│   └── class_names.txt      # Quality classes (auto-reloaded)
└── README.md                # This file
```

## Installation Requirements
- lightgbm >= 3.3
- scikit-learn >= 0.24
- joblib >= 1.0
- NumPy >= 1.21
- pandas >= 1.3

## Usage Example

**cURL:**
```bash
curl -X POST "http://localhost:5005/api/aquaculture/water-quality-prediction/predict" \
  -H "Content-Type: application/json" \
  -d '{
    "temperature": 28.5,
    "turbidity": 2.1,
    "dissolved_oxygen": 7.2,
    "bod": 1.8,
    "co2": 0.45,
    "ph": 7.4,
    "alkalinity": 120.0,
    "hardness": 85.0,
    "calcium": 45.0,
    "ammonia": 0.02,
    "nitrite": 0.01,
    "phosphorus": 0.5,
    "h2s": 0.0,
    "plankton": 15000
  }'
```

**Python:**
```python
import requests

data = {
    "temperature": 28.5,
    "turbidity": 2.1,
    "dissolved_oxygen": 7.2,
    "bod": 1.8,
    "co2": 0.45,
    "ph": 7.4,
    "alkalinity": 120.0,
    "hardness": 85.0,
    "calcium": 45.0,
    "ammonia": 0.02,
    "nitrite": 0.01,
    "phosphorus": 0.5,
    "h2s": 0.0,
    "plankton": 15000
}

response = requests.post(
    "http://localhost:5005/api/aquaculture/water-quality-prediction/predict",
    json=data
)
print(response.json())
```

## Model Performance
- **Accuracy**: 99.5%
- **Training Data**: Water Quality Dataset (WQD.csv)
- **Feature Count**: 14 parameters
- **Cross-validation**: k-fold validated

## Aquaculture Optimization
Use quality predictions to:
- Monitor system health continuously
- Trigger alerts for poor conditions
- Optimize feeding schedules
- Plan water treatments
- Prevent disease outbreaks

## Notes
- **Feature Scaling**: All features are automatically normalized using scaler_final.pkl
- **Unit Consistency**: Use consistent units for all measurements
- **Probability Distribution**: Provides confidence scores for all three categories
- **Real-time Monitoring**: Model optimized for fast inference (< 10ms)
- **Integration**: Easily integrates with IoT sensor systems for continuous monitoring
