# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import numpy as np
from PIL import Image
from io import BytesIO
from pathlib import Path
import json

WEIGHTS_DIR = Path(__file__).resolve().parent / "weights"
CLASS_NAMES_TXT_PATH = WEIGHTS_DIR / "class_names.txt"
CLASS_NAMES_JSON_PATH = WEIGHTS_DIR / "class_names.json"

NUM_CLASSES = 253
IMG_SIZE = 128

_model = None
_class_names = None
_class_names_path = None
_class_names_mtime = None


def _build_model():
    """Build the EfficientNetB0 model architecture matching the training."""
    import tensorflow as tf
    from tensorflow.keras import layers, models
    from tensorflow.keras.applications import EfficientNetB0
    from tensorflow.keras.applications.efficientnet import preprocess_input

    data_augmentation = tf.keras.Sequential([
        layers.RandomFlip("horizontal"),
        layers.RandomRotation(0.2),
        layers.RandomZoom(0.2),
    ])

    inputs = layers.Input(shape=(IMG_SIZE, IMG_SIZE, 3))
    x = data_augmentation(inputs)
    x = preprocess_input(x)

    base_model = EfficientNetB0(
        include_top=False,
        weights="imagenet",
        input_tensor=x,
        pooling="avg"
    )
    base_model.trainable = False

    x = layers.BatchNormalization()(base_model.output)
    outputs = layers.Dense(NUM_CLASSES, activation="softmax")(x)

    return models.Model(inputs, outputs)


def _load_model():
    global _model
    if _model is not None:
        return _model
    
    _model = _build_model()
    weights_path = WEIGHTS_DIR / "stage_weights.h5"
    _model.load_weights(str(weights_path))
    return _model


def _load_class_names() -> list[str]:
    global _class_names, _class_names_path, _class_names_mtime

    class_names_path = CLASS_NAMES_TXT_PATH if CLASS_NAMES_TXT_PATH.exists() else CLASS_NAMES_JSON_PATH
    if not class_names_path.exists():
        _class_names = []
        _class_names_path = None
        _class_names_mtime = None
        return _class_names

    current_mtime = class_names_path.stat().st_mtime
    if (
        _class_names is not None
        and _class_names_path == class_names_path
        and _class_names_mtime == current_mtime
    ):
        return _class_names

    content = class_names_path.read_text(encoding="utf-8").strip()
    if not content:
        _class_names = []
        _class_names_path = class_names_path
        _class_names_mtime = current_mtime
        return _class_names

    if class_names_path.suffix.lower() == ".json":
        try:
            data = json.loads(content)
            if isinstance(data, list):
                _class_names = [str(item).strip() for item in data if str(item).strip()]
                _class_names_path = class_names_path
                _class_names_mtime = current_mtime
                return _class_names
        except json.JSONDecodeError:
            pass

    _class_names = [line.strip() for line in content.splitlines() if line.strip()]
    _class_names_path = class_names_path
    _class_names_mtime = current_mtime
    return _class_names


def _label_for_index(class_idx: int, class_names: list[str]) -> str:
    if 0 <= class_idx < len(class_names):
        return class_names[class_idx]
    return f"Class_{class_idx}"


def _preprocess_image(image_bytes: bytes) -> np.ndarray:
    image = Image.open(BytesIO(image_bytes)).convert("RGB")
    image = image.resize((IMG_SIZE, IMG_SIZE))
    img_array = np.array(image, dtype=np.float32)
    img_array = np.expand_dims(img_array, axis=0)
    return img_array


async def predict(image_bytes: bytes) -> dict:
    model = _load_model()
    class_names = _load_class_names()
    
    input_tensor = _preprocess_image(image_bytes)
    
    predictions = model.predict(input_tensor, verbose=0)[0]
    
    top_idx = int(np.argmax(predictions))
    top_conf = float(predictions[top_idx])
    
    top_5_indices = np.argsort(predictions)[::-1][:5]
    top_5_fruits = {
        _label_for_index(int(i), class_names): round(float(predictions[i]) * 100, 2)
        for i in top_5_indices
    }
    
    return {
        "predicted_fruit": _label_for_index(top_idx, class_names),
        "confidence": round(top_conf * 100, 2),
        "top_predictions": top_5_fruits,
    }
