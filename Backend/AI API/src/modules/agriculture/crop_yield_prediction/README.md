# Crop Yield Prediction — LightGBM

## Overview

Predicts **crop yield** (in hg/ha) based on the country/region, crop type, year, climate data, and pesticide usage. Uses a **LightGBM regressor** trained on the FAO Crop Yield Prediction Dataset from Kaggle.

## Dataset

**Source:** [Crop Yield Prediction Dataset — Kaggle](https://www.kaggle.com/datasets/patelris/crop-yield-prediction-dataset)

## Model Details

| Property             | Value                                          |
| -------------------- | ---------------------------------------------- |
| **Algorithm**        | LightGBM Regressor                             |
| **Framework**        | LightGBM / scikit-learn                        |
| **Accuracy**         | 97.3%                                          |
| **Input**            | 6 features (area, item, year, rainfall, pesticides, temperature) |
| **Output**           | Predicted yield (hg/ha)                        |
| **Weight Files**     | `crop_yield_model.pkl` (1.4 MB), `crop_yield_encoders.pkl` |

## Input Features

| Feature                        | Description                        | Type    |
| ------------------------------ | ---------------------------------- | ------- |
| `area`                         | Country or region name             | string (label-encoded) |
| `item`                         | Crop type name                     | string (label-encoded) |
| `year`                         | Year of prediction                 | int     |
| `avg_rainfall`                 | Average rainfall per year          | mm      |
| `pesticides`                   | Pesticides usage                   | tonnes  |
| `avg_temperature`              | Average temperature                | °C      |

## API Endpoints

### `POST /api/agriculture/crop-yield/`

Predict crop yield for a given region, crop, and conditions.

**Request Body (JSON):**

```json
{
  "area": "India",
  "item": "Rice, paddy",
  "year": 2025,
  "avg_rainfall": 1200.0,
  "pesticides": 45000.0,
  "avg_temperature": 25.5
}
```

**Response:**

```json
{
  "predicted_yield": 35280.45,
  "unit": "hg/ha",
  "area": "India",
  "crop": "Rice, paddy",
  "year": 2025
}
```

### `GET /api/agriculture/crop-yield/areas`

Returns the list of supported country/region names.

### `GET /api/agriculture/crop-yield/crops`

Returns the list of supported crop types.

## Files

```
crop_yield_prediction/
├── __init__.py
├── routes.py          # POST prediction + GET areas/crops
├── schemas.py         # Request & Response schemas
├── service.py         # LightGBM model loading & inference
├── weights/
│   ├── crop_yield_model.pkl       # Trained LightGBM model (1.4 MB)
│   └── crop_yield_encoders.pkl    # Label encoders for Area & Item
└── README.md
```

## How It Works

1. Client sends country, crop, year, and environmental data in a JSON body.
2. Categorical features (`area`, `item`) are label-encoded using saved encoders. Unknown values are encoded as `-1`.
3. A feature array is constructed: `[area_encoded, item_encoded, year, rainfall, pesticides, temperature]`.
4. LightGBM predicts the yield in **hg/ha** (hectograms per hectare).
5. The predicted yield along with metadata is returned.

## Notes

- The `crop_yield_encoders.pkl` file contains label encoders for `Area` and `Item` categorical columns.
- Without this file, the model cannot handle string inputs.
- The model was saved using **joblib/pickle** for fast loading without retraining.

## Dependencies

- `lightgbm` — LightGBM model
- `joblib` — Model deserialization
- `numpy` — Array operations
- `pandas` — Data handling
