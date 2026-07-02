# Shrimp Stock Elimination (YOLOv8 Medium)

## Overview
This module provides an AI-based **shrimp stock counting and elimination detection** service. By leveraging a custom-trained YOLOv8 Medium model, it analyzes pond images to accurately identify and count shrimp, assisting farm managers in evaluating stock density and detecting potential eliminations or die-offs.

## Model Details
- **Algorithm**: YOLOv8 Medium (You Only Look Once, v8)
- **Task**: Object Detection & Counting
- **Input**: Image files (JPEG, PNG, WEBP)
- **Output**: Total count of detected shrimp and their spatial bounding boxes
- **Model Format**: PyTorch Weights (.pt)
- **Weight File**: `sh_best_yolov8m.pt`

## Input Features
The API endpoint handles standard `multipart/form-data` uploads.
- **image** (File): The image to be evaluated. Supported formats include `.jpg`, `.jpeg`, `.png`, and `.webp`. Minimum recommended resolution is 640x640.

## API Endpoint

### POST `/api/aquaculture/shrimp-stock-elimination/predict`

**Request Format:**
- `Content-Type`: `multipart/form-data`
- `Body`: Form-data field named `image` containing the target image file.

**Response Example:**
```json
{
  "success": true,
  "data": {
    "count": 28,
    "detections": [
      {
        "bbox": [55, 30, 85, 90],
        "class": "shrimp",
        "confidence": 0.95
      },
      {
        "bbox": [215, 100, 240, 150],
        "class": "shrimp",
        "confidence": 0.91
      }
    ]
  },
  "message": "Shrimp stock evaluation successful"
}
```

## Files Structure
```
shrimp_stock_elimination/
├── __init__.py              # Module initialization
├── routes.py                # FastAPI endpoints and file validation
├── schemas.py               # Pydantic response models
├── service.py               # YOLO model invocation and data processing
├── weights/
│   └── sh_best_yolov8m.pt   # Fine-tuned YOLOv8m PyTorch weights
└── README.md                # This file
```

## Installation Requirements
- torch >= 2.0.0
- torchvision >= 0.15.2
- ultralytics >= 8.0.0
- FastAPI >= 0.68.0
- python-multipart >= 0.0.5

## Usage Example

**cURL:**
```bash
curl -X POST "http://localhost:5005/api/aquaculture/shrimp-stock-elimination/predict" \
  -H "accept: application/json" \
  -H "Content-Type: multipart/form-data" \
  -F "image=@/path/to/pond_sample.jpg"
```

**Python:**
```python
import requests

url = "http://localhost:5005/api/aquaculture/shrimp-stock-elimination/predict"
image_path = "sample_shrimp_stock.png"

with open(image_path, "rb") as f:
    files = {"image": (image_path, f, "image/png")}
    response = requests.post(url, files=files)

print(response.json())
```

## Performance & Notes
- **Water Turbidity**: High turbidity can impact shrimp detection. For best results, use shallow trays or clear sampling containers if pond water is highly opaque.
- **Model Architecture**: The `YOLOv8 Medium` variant provides an excellent balance between inference speed and detection accuracy for dense small objects like shrimp.
- **Security**: Uploaded images are buffered securely in temp storage and systematically cleaned up after processing to avoid memory leaks.