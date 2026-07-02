# Crop Recommendation — Random Forest

## Overview

Recommends the most suitable crop to grow based on **soil nutrient levels** and **environmental conditions**. Uses a **Random Forest classifier** trained on a Kaggle agricultural dataset covering 22 crop types.

## Dataset

**Source:** [Crop Recommendation Dataset — Kaggle](https://www.kaggle.com/datasets/arkabhowmik/crop-recommendation)

## Model Details

| Property                   | Value                                                              |
| -------------------------- | ------------------------------------------------------------------ |
| **Algorithm**              | Random Forest Classifier                                           |
| **Framework**              | scikit-learn                                                       |
| **Accuracy**               | 96.47%                                                             |
| **Cross-Validation**       | [0.9977, 0.9931, 0.9954, 0.9954, 0.9909] — avg 99.45%             |
| **Input**                  | 4 numeric features (temperature, humidity, pH, rainfall)           |
| **Output**                 | Recommended crop, confidence, top-5 recommendations                |
| **Weight Files**           | `crop_recommendation_rf_model.joblib` (182.5 MB), `label_encoder.joblib` |

## Input Features

| Feature       | Description                      | Unit    |
| ------------- | -------------------------------- | ------- |
| `temperature` | Ambient temperature              | °C      |
| `humidity`    | Relative humidity                | %       |
| `ph`          | Soil pH value                    | 0–14    |
| `rainfall`    | Annual rainfall                  | mm      |

## API Endpoint

### `POST /api/agriculture/crop-recommendation/`

Recommend the best crop based on soil and environmental conditions.

**Request Body (JSON):**

```json
{
  "temperature": 25,
  "humidity": 80,
  "ph": 6.5,
  "rainfall": 200
}
```

**Response:**

```json
{
  "recommended_crop": "Rice",
  "confidence": 99.5,
  "top_recommendations": {
    "Rice": 99.5,
    "Jute": 0.3,
    "Coffee": 0.1,
    "Coconut": 0.05,
    "Papaya": 0.03
  }
}
```

## Files

```
crop_recommendation/
├── __init__.py
├── routes.py          # POST endpoint — JSON body
├── schemas.py         # Request & Response schemas
├── service.py         # RF model loading & inference
├── weights/
│   ├── crop_recommendation_rf_model.joblib   # Trained RF model (182.5 MB)
│   └── label_encoder.joblib                  # Label encoder for crop names
└── README.md
```

## How It Works

1. Client sends 7 soil/environmental features in a JSON body.
2. Features are assembled into a NumPy array: `[N, P, K, temperature, humidity, pH, rainfall]`.
3. Random Forest predicts the crop class and computes `predict_proba`.
4. The label encoder converts the numeric prediction back to a **human-readable crop name**.
5. The top-1 crop, its confidence, and the top-5 recommendations are returned.

## Notes

- Both `crop_recommendation_rf_model.joblib` and `label_encoder.joblib` must be present for predictions.
- The model works best with data similar to the training dataset.
- Ensure input values are in the correct order and units.

## Dependencies

- `scikit-learn` — Random Forest model & label encoder
- `joblib` — Model deserialization
- `numpy` — Array operations
