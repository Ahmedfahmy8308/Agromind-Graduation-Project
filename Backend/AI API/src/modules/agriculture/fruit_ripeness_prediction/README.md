# Fruit Ripeness Prediction (EfficientNet-B3)

This module provides fruit ripeness classification using a trained EfficientNet-B3 model.

## Model Details

- **Architecture:** EfficientNet-B3 (Transfer Learning from ImageNet)
- **Accuracy:** 98.89%
- **Input:** RGB image resized to 300×300 pixels
- **Output:** Ripeness classification with confidence scores

## Classes

| Class  | Description                    |
|--------|--------------------------------|
| Ripe   | Fruit is ready for consumption |
| Rotten | Fruit is spoiled/overripe      |
| Unripe | Fruit is not yet mature        |

## API Endpoint

```
POST /api/agriculture/fruit-ripeness/
```

### Request

- **Content-Type:** multipart/form-data
- **Body:** Image file (JPEG, PNG, or WebP)

### Response

```json
{
  "predicted_ripeness": "Ripe",
  "confidence": 98.5,
  "probabilities": {
    "Ripe": 98.5,
    "Rotten": 0.8,
    "Unripe": 0.7
  }
}
```

## Weights

Place the trained model weights at:
```
weights/efficientnet_b3_ripeness.pth
```
