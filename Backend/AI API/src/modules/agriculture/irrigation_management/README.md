# Irrigation Management (XGBoost)

This module provides irrigation method recommendations using a trained XGBoost model.

## Model Details

- **Algorithm:** XGBoost Classifier
- **Accuracy:** ~98%
- **Input:** Soil nutrients, climate conditions, and crop type
- **Output:** Recommended irrigation method (Drip, Sprinkler, or Flood)

## Input Features

| Feature     | Description                    |
|-------------|--------------------------------|
| nitrogen    | Nitrogen (N) level in soil     |
| phosphorus  | Phosphorus (P) level in soil   |
| potassium   | Potassium (K) level in soil    |
| temperature | Temperature in Celsius         |
| humidity    | Relative humidity (%)          |
| ph          | Soil pH value                  |
| rainfall    | Rainfall in millimeters        |
| crop        | Crop type (e.g., rice, wheat)  |

## Irrigation Methods

| Method     | Best For                          |
|------------|-----------------------------------|
| Drip       | Water-efficient, row crops        |
| Sprinkler  | Uniform coverage, varied terrain  |
| Flood      | Rice paddies, level fields        |

## API Endpoints

### Recommend Irrigation Method

```
POST /api/agriculture/irrigation/
```

#### Request

```json
{
  "nitrogen": 90,
  "phosphorus": 42,
  "potassium": 43,
  "temperature": 20.87,
  "humidity": 82.0,
  "ph": 6.5,
  "rainfall": 202.93,
  "crop": "rice"
}
```

#### Response

```json
{
  "recommended_irrigation": "Flood",
  "confidence": 95.2,
  "all_recommendations": {
    "Flood": 95.2,
    "Drip": 3.5,
    "Sprinkler": 1.3
  }
}
```

### List Supported Crops

```
GET /api/agriculture/irrigation/crops
```

#### Response

```json
{
  "crops": ["rice", "wheat", "maize", "cotton", ...]
}
```

## Weights

Place the following files in the `weights/` directory:
- `irrigation_model.pkl` - Trained XGBoost model
- `crop_encoder.pkl` - Label encoder for crop names
- `irrigation_target_encoder.pkl` - Label encoder for irrigation methods
