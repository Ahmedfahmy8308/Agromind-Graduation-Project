# Fertilizer Optimization — LightGBM

## Overview

Recommends the **optimal fertilizer** based on soil properties, nutrient levels, crop type, and growth stage. Uses a **LightGBM classifier** trained on a Kaggle fertilizer recommendation dataset.

## Dataset

**Source:** [Fertilizer Recommendation Dataset — Kaggle](https://www.kaggle.com/datasets/miadul/fertilizer-recommendation-dataset)

## Model Details

| Property             | Value                                                          |
| -------------------- | -------------------------------------------------------------- |
| **Algorithm**        | LightGBM Classifier                                           |
| **Framework**        | LightGBM / scikit-learn                                        |
| **Accuracy**         | 88.4%                                                          |
| **Input**            | 9 numeric features (soil & crop parameters)                    |
| **Output**           | Recommended fertilizer, confidence, top-5 recommendations      |
| **Weight Files**     | `new_fertilizer_lgbm_model.joblib` (11.2 MB), `target_encoder.joblib` |

## Input Features

| Feature              | Description                     | Type    |
| -------------------- | ------------------------------- | ------- |
| `soil_type`          | Soil type (encoded)             | float   |
| `soil_ph`            | Soil pH value                   | float   |
| `soil_moisture`      | Soil moisture level             | float   |
| `organic_carbon`     | Organic carbon content          | float   |
| `nitrogen`           | Nitrogen level in soil          | float   |
| `phosphorus`         | Phosphorus level in soil        | float   |
| `potassium`          | Potassium level in soil         | float   |
| `crop_type`          | Crop type (encoded)             | float   |
| `crop_growth_stage`  | Growth stage (encoded)          | float   |

**Output:** Predicted fertilizer label (e.g., Zinc Sulphate, Urea, DAP, Compost, etc.)

## API Endpoint

### `POST /api/agriculture/fertilizer/`

Recommend the best fertilizer for given soil and crop conditions.

**Request Body (JSON):**

```json
{
  "soil_type": 2.0,
  "soil_ph": 6.5,
  "soil_moisture": 40.0,
  "organic_carbon": 1.2,
  "nitrogen": 35.0,
  "phosphorus": 28.0,
  "potassium": 20.0,
  "crop_type": 3.0,
  "crop_growth_stage": 1.0
}
```

**Response:**

```json
{
  "recommended_fertilizer": "NPK 20-20-20",
  "confidence": 87.35,
  "top_recommendations": {
    "NPK 20-20-20": 87.35,
    "Urea": 6.12,
    "DAP": 3.45,
    "MOP": 1.98,
    "SSP": 1.10
  }
}
```

## Files

```
fertilizer_optimization/
├── __init__.py
├── routes.py          # POST endpoint — JSON body
├── schemas.py         # Request & Response schemas
├── service.py         # LightGBM model loading & inference
├── weights/
│   ├── new_fertilizer_lgbm_model.joblib   # Trained LightGBM model (11.2 MB)
│   └── target_encoder.joblib              # Label encoder for fertilizer names
└── README.md
```

## How It Works

1. Client sends 9 soil and crop features in a JSON body.
2. Features are assembled into a NumPy array in order: `[soil_type, soil_ph, soil_moisture, organic_carbon, nitrogen, phosphorus, potassium, crop_type, crop_growth_stage]`.
3. LightGBM predicts the fertilizer class and computes `predict_proba`.
4. The `target_encoder` converts numeric predictions back into **human-readable fertilizer names**.
5. The top-1 fertilizer, its confidence, and top-5 recommendations are returned.

## Notes

- The `target_encoder.joblib` converts fertilizer names to/from numeric labels.
- The model was saved using **joblib** for fast loading without retraining.

## Dependencies

- `lightgbm` — LightGBM model
- `joblib` — Model deserialization
- `numpy` — Array operations
