# Shrimp Disease Detection (PyTorch)

## Overview
This module provides **image-based shrimp disease detection** using a PyTorch deep learning model. It classifies shrimp health conditions into 4 categories: healthy or infected with specific viral/bacterial pathogens.

## Model Details
- **Architecture**: EfficientNet-B0 (PyTorch)
- **Input Size**: 224×224 RGB images
- **Output**: Health/disease classification (4 classes)
- **Model Format**: PyTorch (.pth)
- **Model File**: `shrimp_disease_model.pth`

## Disease/Health Categories (4 Classes)
1. **BG** - Bacterial gill disease
2. **Healthy** - No disease detected
3. **WSSV** - White Spot Syndrome Virus
4. **WSSV_BG** - Coinfection (WSSV + Bacterial gill disease)

## API Endpoint

### POST `/api/aquaculture/shrimp-disease-detection/predict`

**Request:**
- Upload a JPEG, PNG, or WebP image of a shrimp
- Recommended image size: **224×224 pixels**

**Response Example:**
```json
{
  "success": true,
  "data": {
    "predicted_disease": "Healthy",
    "confidence": 0.9734,
    "top_predictions": {
      "Healthy": 0.9734,
      "BG": 0.0189,
      "WSSV": 0.0053,
      "WSSV_BG": 0.0024
    }
  },
  "message": "Shrimp disease detection successful"
}
```

## Files Structure
```
shrimp_disease_detection/
├── __init__.py              # Module initialization
├── routes.py                # FastAPI routes
├── schemas.py               # Pydantic request/response models
├── service.py               # Business logic and model inference
├── weights/
│   ├── shrimp_disease_model.pth  # Trained model weights
│   └── class_names.txt      # Disease classes (auto-reloaded)
└── README.md                # This file
```

## Installation Requirements
- PyTorch >= 1.9
- torchvision >= 0.10
- Pillow >= 9.0
- NumPy >= 1.21

## Disease Overview

### Healthy Status
- Normal appearance and behavior
- No visible lesions or abnormalities

### Bacterial Gill Disease (BG)
- Caused by secondary bacterial infection
- Affects gill tissue and breathing efficiency
- Indicates immunosuppression

### White Spot Syndrome Virus (WSSV)
- Non-occluded, DNA virus
- Highly contagious; causes high mortality
- Visible white spots/pustules on exoskeleton

### Coinfection (WSSV + BG)
- Presence of both WSSV and bacterial gill disease
- More severe symptoms
- Higher mortality rate
- Indicates advanced disease state

## Usage Example

**cURL:**
```bash
curl -X POST "http://localhost:5005/api/aquaculture/shrimp-disease-detection/predict" \
  -H "accept: application/json" \
  -F "image=@shrimp_image.jpg"
```

## Image Preprocessing
- Automatic resizing to 224×224
- ImageNet normalization applied
- GPU acceleration available

## Notes
- **Auto-reload**: Class names are automatically reloaded on file changes
- **Confidence Scores**: All predictions include detailed probability distribution
- **GPU Support**: Model automatically uses GPU if available
- **Disease Classification**: Enables early detection for aquaculture management
- **Multiple Conditions**: Can detect single or mixed infections
