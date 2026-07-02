# Fruit Type Prediction (EfficientNet-B0)

This module provides fruit type classification using a trained Keras model based on EfficientNet-B0.

## Model Details

- **Architecture:** EfficientNet-B0 (Transfer Learning)
- **Accuracy:** ~98.6%
- **Input:** RGB image resized to 128×128 pixels
- **Output:** Fruit type classification with confidence scores
- **Dataset:** Fruits-360 (253 fruit classes)

## Supported Fruit Classes

The model can classify 253 different fruit types including:
- Apples (multiple varieties)
- Bananas
- Cherries
- Grapes
- Citrus fruits
- Tropical fruits
- And many more...

> **Note:** If `weights/class_names.txt` (or `weights/class_names.json`) exists,
> the API returns the real fruit class names from that file.
> If no mapping file is provided, the API falls back to `Class_N`.

## API Endpoint

```
POST /api/agriculture/fruit-type/
```

### Request

- **Content-Type:** multipart/form-data
- **Body:** Image file (JPEG, PNG, or WebP)

### Response

```json
{
  "predicted_fruit": "Apple Red 1",
  "confidence": 84.5,
  "top_predictions": {
    "Apple Red 1": 84.5,
    "Apple Red 2": 15.4,
    "Pear": 0.03,
    "Orange": 0.01,
    "Banana": 0.01
  }
}
```

## Class Name Mapping File

Create `weights/class_names.txt` with one class name per line, in the exact same
order used during training (class index 0 on line 1, index 1 on line 2, and so on).

Example:

```txt
Apple Braeburn
Apple Crimson Snow
Apple Golden 1
...
```

## Weights

Place the trained model weights at:
```
weights/stage_weights.h5
```
