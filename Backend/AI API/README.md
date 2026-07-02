# Agromind AI API Backend

> **A Comprehensive, Production-Ready Artificial Intelligence Microservice for Smart Agriculture and Aquaculture.**

> [!TIP]
> **🚀 Production API URL**: [https://agromind.ufuq-tech.com/backend/ai/](https://agromind.ufuq-tech.com/backend/ai/)  
> **Production Swagger UI**: [https://agromind.ufuq-tech.com/backend/ai/docs](https://agromind.ufuq-tech.com/backend/ai/docs)  
> Managed via Docker Compose (`agromind-ai` container on port 5025) and reverse proxied under Nginx.

---

## 📑 Table of Contents

1. [Introduction](#1-introduction)
2. [Key Capabilities](#2-key-capabilities)
3. [Architecture & Technologies](#3-architecture--technologies)
4. [Folder Structure](#4-folder-structure)
5. [Prerequisites & Installation](#5-prerequisites--installation)
6. [Running the Application](#6-running-the-application)
7. [API Conventions & Response Structure](#7-api-conventions--response-structure)
8. [Module Details & Endpoints](#8-module-details--endpoints)
   - [Agriculture Modules](#81-agriculture-modules)
   - [Aquaculture Modules](#82-aquaculture-modules)
   - [Energy Modules](#83-energy-modules)
   - [Weather Modules](#84-weather-modules)
9. [Adding a New Model](#9-adding-a-new-model)
10. [Error Handling & Troubleshooting](#10-error-handling--troubleshooting)
11. [Performance Optimization](#11-performance-optimization)
12. [License & Copyright](#12-license--copyright)

---

## 1. Introduction

The **Agromind AI API** is a dedicated Python backend service designed to serve multiple machine learning and deep learning models. By exposing RESTful endpoints built on **FastAPI**, this backend handles complex predictive modeling, computer vision tasks, and data engineering without blocking the Core API or the Frontend.

It is decoupled from the main `.NET Backend` to allow horizontal scaling, GPU optimization, and specialized Python library management (e.g., PyTorch, LightGBM, scikit-learn).

---

## 2. Key Capabilities

- **High-Performance Inference**: Serves robust models capable of inference under 200ms per request.
- **Multimodal AI**: Supports both structured numerical data (Regression, Classification) and unstructured data (Computer Vision / Object Detection / Image Classification).
- **Domain-Specific Logic**: Divided explicitly into four domains: `Agriculture`, `Aquaculture`, `Energy`, and `Weather`.
- **Stateless & Scalable**: Entirely stateless architecture, perfectly suited for Docker containerization and Kubernetes orchestration.

---

## 3. Architecture & Technologies

### Tech Stack
- **Framework**: `FastAPI` (provides extremely fast performance, auto-generated Swagger UI, and async support).
- **Web Server**: `Uvicorn` (ASGI server).
- **AI / Data Libraries**:
  - `PyTorch` / `torchvision`: Deep learning architectures (ResNet, YOLO).
  - `Ultralytics`: YOLOv8 object detection.
  - `LightGBM` / `XGBoost`: Advanced gradient boosting models.
  - `scikit-learn`: Data preprocessing, scaling, and traditional ML.
  - `NumPy` / `Pandas`: Data wrangling.
- **Validation**: `Pydantic` (V2) for all schemas.

### Request Flow
1. Client (Frontend / Mobile / Core API) sends an HTTP Request (JSON or Multipart Form Data) to an endpoint.
2. `routes.py` receives the request, validates the input through `schemas.py`.
3. The request data is routed to `service.py`.
4. `service.py` performs feature engineering, loads the respective weight file, and runs predict.
5. The parsed response is converted back to a Pydantic model and returned to the client.

---

## 4. Folder Structure

```text
Backend/AI API/
├── requirements.txt            # All necessary Python dependencies
├── run.py                      # Uvicorn entry point
├── scripts/                    # Helper scripts for automated setup
└── src/
    ├── main.py                 # FastAPI application instance and router aggregation
    ├── core/                   # Core application configurations, global models, and configs
    ├── utils/                  # Shared utilities (image processing, data normalization)
    └── modules/                # AI Prediction Modules grouped by domain
        ├── agriculture/        # Crop, yield, fertilizer models
        ├── aquaculture/        # Fish/Shrimp disease, stock, water quality
        ├── energy/             # Solar, consumption models
        └── weather/            # Flood, rainfall, drought risk
```

---

## 5. Prerequisites & Installation

### System Requirements
- OS: Windows 10/11, Ubuntu 20.04+, macOS 12+
- Python: Version `3.10` to `3.12` (Strictly recommended to avoid dependency conflicts)
- RAM: Minimum 8GB (16GB recommended for heavy CV models)
- GPU: (Optional but recommended) NVIDIA GPU with CUDA 11.8+ for YOLO & Deep Learning models.

### Installation Steps

1. **Navigate to the Directory**:
   ```bash
   cd "Backend/AI API"
   ```

2. **Create a Virtual Environment**:
   ```bash
   python -m venv venv
   ```

3. **Activate the Environment**:
   - On Windows: `venv\Scripts\activate`
   - On macOS/Linux: `source venv/bin/activate`

4. **Install Dependencies**:
   ```bash
   pip install -U pip
   pip install -r requirements.txt
   ```

*(Note: PyTorch installation might require specific CUDA commands based on your hardware. Refer to pytorch.org.)*

---

## 6. Running the Application

### Development Mode

Run the application using Uvicorn with auto-reload enabled:

```bash
python run.py
# OR
uvicorn src.main:app --reload --host 0.0.0.0 --port 5005
```

### Production Mode

For production, run using Gunicorn with Uvicorn workers:

```bash
gunicorn src.main:app -w 4 -k uvicorn.workers.UvicornWorker --bind 0.0.0.0:5005
```

### Swagger Documentation
Once the server is running, navigate to:
- **Swagger UI**: `http://localhost:5005/docs`
- **ReDoc**: `http://localhost:5005/redoc`

---

## 7. API Conventions & Response Structure

**Base URL**: `/api/{domain}/{module}`

All APIs follow a strict standard payload response based on a generic success wrapper:

**Success Response (200 OK)**
```json
{
  "success": true,
  "data": {
    "prediction": 45.2,
    "confidence": 0.98,
    "...": "..."
  },
  "message": "Prediction successful"
}
```

**Error Response (4xx / 5xx)**
```json
{
  "success": false,
  "error": {
    "code": 400,
    "type": "Validation Error",
    "details": "Input 'temperature' must be between -10 and 50"
  }
}
```

---

## 8. Module Details & Endpoints

### 8.1 Agriculture Modules

#### 1. Crop Disease Detection
- **Endpoint**: `POST /api/agriculture/crop-disease-detection/predict`
- **Type**: Computer Vision (Deep Learning)
- **Input**: Image File (`.jpg`, `.png`)
- **Description**: Classifies images of plant leaves to identify over 30 different crop diseases (e.g., Apple Scab, Tomato Early Blight).

#### 2. Crop Recommendation
- **Endpoint**: `POST /api/agriculture/crop-recommendation/predict`
- **Type**: Tabular Classification
- **Input**: N, P, K levels, Nitrogen, Humidity, pH, Rainfall.
- **Description**: Recommends the optimal crop to plant based on soil and weather parameters.

#### 3. Crop Yield Prediction
- **Endpoint**: `POST /api/agriculture/crop-yield-prediction/predict`
- **Type**: Tabular Regression
- **Input**: Crop type, Season, State, Area, Fertilizer usage.
- **Description**: Predicts the expected yield (production per area) in given conditions.

#### 4. Fertilizer Optimization
- **Endpoint**: `POST /api/agriculture/fertilizer-optimization/predict`
- **Type**: Tabular Classification/Recommendation
- **Input**: Soil type, Crop type, Moisture, N-P-K levels.
- **Description**: Recommends the best synthetic or organic fertilizer based on current soil depletion.

#### 5. Fruit Ripeness Prediction
- **Endpoint**: `POST /api/agriculture/fruit-ripeness-prediction/predict`
- **Type**: Computer Vision
- **Input**: Image File
- **Description**: Detects whether a fruit (e.g., Banana, Apple) is unripe, ripe, or overripe/rotten.

#### 6. Fruit Type Prediction
- **Endpoint**: `POST /api/agriculture/fruit-type-prediction/predict`
- **Type**: Computer Vision
- **Input**: Image File
- **Description**: Classifies the species/type of fruit from an image.

#### 7. Irrigation Management
- **Endpoint**: `POST /api/agriculture/irrigation-management/predict`
- **Type**: Tabular Regression/Classification
- **Input**: Soil moisture, temperature, humidity, crop type.
- **Description**: Suggests exact irrigation volumes and statuses (e.g., Needs Watering vs Optimal).

---

### 8.2 Aquaculture Modules

#### 1. Fish Disease Detection
- **Endpoint**: `POST /api/aquaculture/fish-disease-detection/predict`
- **Type**: Computer Vision
- **Description**: Upload a fish image to detect common diseases (e.g., White Spot, Red Spot, Bacterial Infection).

#### 2. Fish Growth Prediction
- **Endpoint**: `POST /api/aquaculture/fish-growth-prediction/predict`
- **Type**: Tabular Regression
- **Input**: Length 1, Length 2, Length 3, Height, Width, Species.
- **Description**: Accurately predicts fish weight (grams) supporting 7 species.

#### 3. Fish Stock Elimination
- **Endpoint**: `POST /api/aquaculture/fish-stock-elimination/predict`
- **Type**: Object Detection (YOLO)
- **Description**: Counts the number of fishes in an image and provides bounding boxes.

#### 4. Fish Type Detection
- **Endpoint**: `POST /api/aquaculture/fish-type-prediction/predict`
- **Type**: Computer Vision
- **Description**: Image classification determining the species of the fish.

#### 5. Shrimp Disease Detection
- **Endpoint**: `POST /api/aquaculture/shrimp-disease-detection/predict`
- **Type**: Computer Vision
- **Description**: Detects diseases affecting shrimp (e.g., White Feces Disease).

#### 6. Shrimp Stock Elimination
- **Endpoint**: `POST /api/aquaculture/shrimp-stock-elimination/predict`
- **Type**: Object Detection (YOLOv8)
- **Description**: High-fidelity detection and counting of shrimp densities.

#### 7. Water Quality Prediction
- **Endpoint**: `POST /api/aquaculture/water-quality-prediction/predict`
- **Type**: Tabular Classification
- **Input**: pH, Temperature, Turbidity, Dissolved Oxygen, Ammonia.
- **Description**: Classifies water quality index (Safe, Warning, Hazardous).

---

### 8.3 Energy Modules

#### 1. Energy Consumption
- **Endpoint**: `POST /api/energy/energy-consumption/predict`
- **Type**: Time-Series / Regression
- **Input**: Historical usage, farm size, active machinery.
- **Description**: Predicts the short-to-medium-term power draw of the farm.

#### 2. Solar Power Forecast
- **Endpoint**: `POST /api/energy/solar-power-forecast/predict`
- **Type**: Regression
- **Input**: Irradiance, Temperature, Cloud Cover, Panel Capacity.
- **Description**: Forecasts kWh generation for solar farms.

---

### 8.4 Weather Modules

#### 1. Drought Risk Prediction
- **Endpoint**: `POST /api/weather/drought-risk-prediction/predict`
- **Type**: Classification
- **Input**: Rainfall history, soil moisture, evaporation rates.
- **Description**: Calculates the probability of a drought event.

#### 2. Flood Probability Prediction
- **Endpoint**: `POST /api/weather/flood-probability-prediction/predict`
- **Type**: Classification
- **Input**: River levels, heavy rainfall forecast, terrain type.
- **Description**: Assesses flood risk percentage.

#### 3. Rainfall Intensity Prediction
- **Endpoint**: `POST /api/weather/rainfall-intensity-prediction/predict`
- **Type**: Regression
- **Input**: Wind speed, cloud coverage, atmospheric pressure.
- **Description**: Predicts mm of rainfall expected in the coming period.

#### 4. Short Term Weather Prediction
- **Endpoint**: `POST /api/weather/short-term-weather-prediction/predict`
- **Type**: Tabular / Time-Series
- **Input**: Current Temp, Humidity, Wind.
- **Description**: Short-horizon weather forecasting tailored for farm operations.

---

## 9. Adding a New Model

To add a new AI model, adhere strictly to the following conventions:

1. **Create the Folder**: `src/modules/{domain}/{new-model-name}/`
2. **Add Weight Files**: Place `.pt`, `.pkl`, or `.h5` models in a `weights/` sub-directory.
3. **Schemas (`schemas.py`)**: Define Pydantic models for Input Parameters and Output formatting to provide automatic validation.
4. **Service (`service.py`)**: Load the model globally (outside function scope to prevent loading it on every request). Create a class with a `predict()` method containing scaling and inference logic.
5. **Routes (`routes.py`)**: Define the FastAPI `@router.post()` mapping to your schemas and service.
6. **Include Router**: Finally, register the new router in `src/main.py`.

Example of `main.py` registration:
```python
from src.modules.domain.new_model.routes import router as new_model_router
app.include_router(new_model_router)
```

---

## 10. Error Handling & Troubleshooting

### Common Errors:
- **`422 Unprocessable Entity`**: This means the request body doesn't match the Pydantic Schema. Check the swagger docs (`/docs`) for the exact expected types. The error detail will pinpoint the missing or invalid field.
- **`500 Internal Server Error (Missing File / KeyError)`**: Occurs if the ML inference fails (e.g., missing one-hot encoded columns, NaN values parsed unexpectedly). Check Python terminal logs.
- **`Out of Memory (OOM) Errors`**: High-resolution image uploads going to Deep Learning models might crash the server if RAM/VRAM is exhausted.

### Troubleshooting OS-Level Errors:
- **Missing DLLs / `libGL.so`**: On Windows or Linux, OpenCV (`cv2`) requires system multimedia libraries. If you get an import error for `cv2`, run:
  - Ubuntu: `sudo apt-get install ffmpeg libsm6 libxext6  -y`
  - Windows: Install Media Feature Pack.

---

## 11. Performance Optimization

1. **Model Quantization**: Where possible, models are converted to FP16 or quantized to ONNX/TensorRT for faster CPU inference.
2. **Global Model Caching**: Models are initialized into memory upon the *first* request or app startup, not repeatedly instantiated.
3. **Async File I/O**: Uploaded files (Multipart) are read using asynchronous `await image.read()` to free up the event loop for handling concurrent requests.
4. **Memory Cleanup**: Temporary files written during predictions are immediately removed using `os.unlink()` within a `finally:` block.

---

## 12. License & Copyright

**Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University**

Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb

This software is governed by the MIT License specified in the root `LICENSE` file of the repository.
