# Fish Disease Detection (EfficientNet-B0)

## Overview
This module provides **image-based fish disease detection and health classification** using a PyTorch-based EfficientNet-B0 model. It can identify 7 different disease and health conditions in fish with high accuracy.

## Model Details
- **Architecture**: EfficientNet-B0 (PyTorch)
- **Input Size**: 224×224 RGB images
- **Output**: Disease/health classification (7 classes)
- **Model Format**: PyTorch (.pth)
- **Model File**: `Fish_disease_model.pth`

## Detected Conditions (7 Classes)
1. Bacterial diseases - Aeromoniasis
2. Bacterial gill disease
3. Bacterial Red disease
4. Fungal diseases Saprolegniasis
5. Healthy Fish
6. Parasitic diseases
7. Viral diseases White tail disease

## API Endpoint

### POST `/api/aquaculture/fish-disease-detection/predict`

**Request:**
- Upload a JPEG, PNG, or WebP image of a fish
- Recommended image size: **224×224 pixels**

**Response Example:**
```json
{
  "success": true,
  "data": {
    "predicted_disease": "Healthy Fish",
    "confidence": 0.9542,
    "top_predictions": {
      "Healthy Fish": 0.9542,
      "Parasitic diseases": 0.0312,
      "Bacterial Red disease": 0.0089,
      "Fungal diseases Saprolegniasis": 0.0045,
      "Viral diseases White tail disease": 0.0012
    }
  },
  "message": "Fish disease detection successful"
}
```

## Files Structure
```
fish_disease_detection/
├── __init__.py                # Module initialization
├── routes.py                  # FastAPI routes
├── schemas.py                 # Pydantic request/response models
├── service.py                 # Business logic and model inference
├── weights/
│   ├── Fish_disease_model.pth # Trained model weights
│   └── class_names.txt        # Disease classes (auto-reloaded)
└── README.md                  # This file
```

## Installation Requirements
- PyTorch >= 1.9
- torchvision >= 0.10
- Pillow >= 9.0
- NumPy >= 1.21

## Usage Example

**cURL:**
```bash
curl -X POST "http://localhost:5005/api/aquaculture/fish-disease-detection/predict" \
  -H "accept: application/json" \
  -F "image=@fish_image.jpg"
```

## Disease Categories

### Bacterial Diseases
- **Aeromoniasis**: Caused by *Aeromonas* bacteria, affects internal organs
- **Bacterial gill disease**: Impacts gill tissue and respiration
- **Bacterial Red disease**: Causes reddish discoloration on skin/fins

### Fungal Diseases
- **Saprolegniasis**: Water mold infection, typically secondary to injuries

### Parasitic Diseases
- Various parasitic infestations affecting fish health

### Viral Diseases
- **White tail disease**: Viral infection causing tail discoloration

### Healthy Status
- Normal, disease-free fish

## Notes
- **Auto-reload**: The class names file is automatically reloaded on modification
- **Confidence Scores**: All predictions include confidence percentages and top-5 alternatives
- **GPU Support**: The model automatically uses GPU if available (CUDA)
- **Image Preprocessing**: Images are normalized using ImageNet statistics
- **Error Handling**: Comprehensive validation of uploaded image formats
