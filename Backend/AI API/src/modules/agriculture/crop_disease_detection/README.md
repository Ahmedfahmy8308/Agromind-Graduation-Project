# Crop Disease Detection — YOLOv8 Classification

## Overview

Detects diseases in crop leaves using a **YOLOv8 image classification** model. The model analyzes uploaded crop/leaf images and classifies them into one of **22 disease or healthy categories** across four crop types: Cashew, Cassava, Maize, and Tomato.

## Dataset

**Source:** [Crop Pest and Disease Detection — Kaggle](https://www.kaggle.com/datasets/nirmalsankalana/crop-pest-and-disease-detection)

## Model Details

| Property             | Value                                      |
| -------------------- | ------------------------------------------ |
| **Algorithm**        | YOLOv8s Classification (Ultralytics)       |
| **Framework**        | Ultralytics / PyTorch                      |
| **Image Size**       | 160×160                                    |
| **Batch Size**       | 8                                          |
| **Epochs**           | 30                                         |
| **Early Stopping**   | Patience = 8                               |
| **Data Augmentation**| Enabled                                    |
| **Top-1 Accuracy**   | ~89.85%                                    |
| **Top-5 Accuracy**   | ~99.92%                                    |
| **Fitness**          | 0.9488                                     |
| **Weight File**      | `Yolov8s-cls ACC_90.pt` (9.8 MB)          |

### Model Version 2 (Lighter Variant)

| Property             | Value                                      |
| -------------------- | ------------------------------------------ |
| **Algorithm**        | YOLOv8n Classification (nano)              |
| **Epochs**           | 15                                         |
| **Early Stopping**   | Patience = 5                               |
| **Top-1 Accuracy**   | ~86.69%                                    |
| **Top-5 Accuracy**   | ~99.92%                                    |
| **Fitness**          | 0.933                                      |
| **Weight File**      | `Yolov8n-cls ACC_87.pt` (2.9 MB)          |

> Both models are optimized for **Colab Free RAM** usage.

## Supported Classes (22)

| Crop     | Classes                                                                           |
| -------- | --------------------------------------------------------------------------------- |
| Cashew   | anthracnose, gumosis, healthy, leaf miner, red rust                               |
| Cassava  | bacterial blight, brown spot, green mite, healthy, mosaic                         |
| Maize    | fall armyworm, grasshopper, healthy, leaf beetle, leaf blight, leaf spot, streak virus |
| Tomato   | healthy, leaf blight, leaf curl, septoria leaf spot, verticillium wilt             |

## API Endpoint

### `POST /api/agriculture/crop-disease/`

Upload a crop leaf image for disease classification.

**Request:** `multipart/form-data`

| Field  | Type       | Description                     |
| ------ | ---------- | ------------------------------- |
| `file` | UploadFile | Image file (JPEG, PNG, or WebP) |

**Response:**

```json
{
  "predicted_class": "Maize leaf blight",
  "confidence": 95.42,
  "probabilities": {
    "Cashew anthracnose": 0.12,
    "Maize leaf blight": 95.42
  }
}
```

## Files

```
crop_disease_detection/
├── __init__.py
├── routes.py          # POST endpoint — image upload
├── schemas.py         # CropDiseaseResponse schema
├── service.py         # YOLOv8 model loading & prediction
├── weights/
│   ├── Yolov8s-cls ACC_90.pt    # Primary model (9.8 MB)
│   └── Yolov8n-cls ACC_87.pt    # Lighter variant (2.9 MB)
└── README.md
```

## How It Works

1. Client uploads a crop/leaf image via `POST` (JPEG, PNG, or WebP).
2. The image is opened with PIL and converted to RGB.
3. YOLOv8 runs classification inference at `imgsz=160`.
4. The top-1 predicted class, its confidence (%), and all class probabilities are returned.

## Preprocessing

- Image is converted to RGB via `PIL.Image`.
- Resized to **160×160** internally by YOLOv8 during inference.
- No manual normalization needed — handled by Ultralytics.

## Dependencies

- `ultralytics` — YOLOv8 framework
- `Pillow` — Image loading
