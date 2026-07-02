# Fish Stock Elimination (Object Detection)

## Overview
This module provides an AI-based **fish stock counting and elimination detection** service using a computer vision object detection model. It analyzes aquaculture images to identify, count, and track fish stock, calculating essential metrics for optimal farm management.

## Model Details
- **Algorithm**: YOLO-based Object Detection (Deep Learning)
- **Task**: Object Detection & Counting
- **Input**: Image files (JPEG, PNG, WEBP)
- **Output**: Total count of detected fish and bounding box details for each detection
- **Model Format**: PyTorch Weights (.pt)

## Input Features
The API expects a standard `multipart/form-data` file upload containing a single image.
- **image** (File): The image to be analyzed. Supported formats are `.jpg`, `.jpeg`, `.png`, and `.webp`.

## API Endpoint

### POST `/api/aquaculture/fish-stock-elimination/predict`

**Request Format:**
- `Content-Type`: `multipart/form-data`
- `Body`: Form field named `image` containing the target image file.

**Response Example:**
```json
{
  "success": true,
  "data": {
    "count": 14,
    "detections": [
      {
        "bbox": [120, 45, 180, 95],
        "class": "fish",
        "confidence": 0.94
      },
      {
        "bbox": [15, 200, 110, 250],
        "class": "fish",
        "confidence": 0.88
      }
    ]
  },
  "message": "Fish stock elimination detection successful"
}
```

## Files Structure
```
fish_stock_elimination/
├── __init__.py              # Module initialization
├── routes.py                # FastAPI routes for image upload
├── schemas.py               # Pydantic request/response models
├── service.py               # Business logic, image preprocessing, and inference
├── weights/
│   └── fish_model.pt        # Trained PyTorch detection model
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
curl -X POST "http://localhost:5005/api/aquaculture/fish-stock-elimination/predict" \
  -H "accept: application/json" \
  -H "Content-Type: multipart/form-data" \
  -F "image=@/path/to/your/fish_pond_image.jpg"
```

**Python:**
```python
import requests

url = "http://localhost:5005/api/aquaculture/fish-stock-elimination/predict"
image_path = "sample_fish_stock.jpg"

with open(image_path, "rb") as f:
    files = {"image": (image_path, f, "image/jpeg")}
    response = requests.post(url, files=files)

print(response.json())
```

## Performance & Notes
- **Image Requirements**: Clear water conditions and adequate lighting improve detection accuracy significantly.
- **Temporary Files**: Uploaded images are securely stored in a OS-level temporary directory and immediately unlinked after the prediction completes.
- **Counting Mode**: The `count` parameter reliably reflects the instantaneous visual count in the provided frame. Multiple frames or video sampling might be required for an accurate total pond estimate.