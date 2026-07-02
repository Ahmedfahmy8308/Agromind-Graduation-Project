# Fish Type Detection (EfficientNetB3)

## Overview
This module provides **image-based fish species classification** using a trained EfficientNetB3 deep learning model. It can identify 31 different freshwater fish species with 94.61% accuracy.

## Model Details
- **Architecture**: EfficientNetB3 (Transfer Learning)
- **Input Size**: 300×300 RGB images
- **Output**: Fish species classification (31 classes)
- **Accuracy**: 94.61%
- **Model Format**: TensorFlow/Keras (HDF5)
- **Model File**: `best_model.h5`

## Supported Fish Species (31 Classes)
1. Bangus
2. Big Head Carp
3. Black Spotted Barb
4. Catfish
5. Climbing Perch
6. Fourfinger Threadfin
7. Freshwater Eel
8. Glass Perchlet
9. Goby
10. Gold Fish
11. Gourami
12. Grass Carp
13. Green Spotted Puffer
14. Indian Carp
15. Indo-Pacific Tarpon
16. Jaguar Gapote
17. Janitor Fish
18. Knifefish
19. Long-Snouted Pipefish
20. Mosquito Fish
21. Mudfish
22. Mullet
23. Pangasius
24. Perch
25. Scat Fish
26. Silver Barb
27. Silver Carp
28. Silver Perch
29. Snakehead
30. Tenpounder
31. Tilapia

## API Endpoint

### POST `/api/aquaculture/fish-type-detection/predict`

**Request:**
- Upload a JPEG, PNG, or WebP image of a fish
- Recommended image size: **300×300 pixels**

**Response Example:**
```json
{
  "success": true,
  "data": {
    "predicted_fish": "Tilapia",
    "confidence": 0.9876,
    "top_predictions": {
      "Tilapia": 0.9876,
      "Catfish": 0.0089,
      "Perch": 0.0023,
      "Carp": 0.0008,
      "Gold Fish": 0.0004
    }
  },
  "message": "Fish type prediction successful"
}
```

## Files Structure
```
fish_type_detection/
├── __init__.py           # Module initialization
├── routes.py             # FastAPI routes
├── schemas.py            # Pydantic request/response models
├── service.py            # Business logic and model inference
├── weights/
│   ├── best_model.h5     # Trained model weights
│   └── class_names.txt   # Fish species labels (auto-reloaded)
└── README.md             # This file
```

## Installation Requirements
- TensorFlow >= 2.10
- Keras >= 2.11
- Pillow >= 9.0
- NumPy >= 1.21

## Usage Example

**Python/FastAPI:**
```python
from fastapi import FastAPI
from fish_type_detection import router

app = FastAPI()
app.include_router(router)

# Use curl or client library to POST image
```

**cURL:**
```bash
curl -X POST "http://localhost:5005/api/aquaculture/fish-type-detection/predict" \
  -H "accept: application/json" \
  -F "image=@fish_image.jpg"
```

## Notes
- **Auto-reload**: The class names file (`class_names.txt`) is automatically reloaded on modification without server restart
- **Fallback Behavior**: If a predicted class index exceeds available labels, the module defaults to `Class_x` format
- **Preprocessing**: Images are automatically resized to 300×300 and normalized
- **Error Handling**: Invalid file types and corrupt images are gracefully handled with descriptive errors
