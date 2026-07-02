# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from ultralytics import YOLO
from PIL import Image
from io import BytesIO
from pathlib import Path

WEIGHTS_PATH = Path(__file__).resolve().parent / "weights" / "Yolov8s-cls ACC_90.pt"

_model: YOLO | None = None


def _get_model() -> YOLO:
    global _model
    if _model is not None:
        return _model
    _model = YOLO(str(WEIGHTS_PATH))
    return _model


async def predict(image_bytes: bytes) -> dict:
    model = _get_model()
    image = Image.open(BytesIO(image_bytes)).convert("RGB")

    results = model.predict(image, imgsz=160, verbose=False)
    result = results[0]

    probs = result.probs
    top1_idx = probs.top1
    top1_conf = probs.top1conf.item()
    class_names = result.names

    all_probs = probs.data.tolist()
    probabilities = {
        class_names[i]: round(p * 100, 2)
        for i, p in enumerate(all_probs)
    }

    return {
        "predicted_class": class_names[top1_idx],
        "confidence": round(top1_conf * 100, 2),
        "probabilities": probabilities,
    }
