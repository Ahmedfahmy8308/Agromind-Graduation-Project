# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import torch
import torch.nn as nn
from torchvision import models, transforms
from PIL import Image
from io import BytesIO
from pathlib import Path

WEIGHTS_PATH = Path(__file__).resolve().parent / "weights" / "efficientnet_b3_ripeness.pth"

CLASS_NAMES = ["Overripe", "Ripe", "Unripe"]

_model: nn.Module | None = None
_device: torch.device | None = None


def _get_model() -> tuple[nn.Module, torch.device]:
    global _model, _device
    if _model is not None:
        return _model, _device

    _device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

    _model = models.efficientnet_b3(weights=None)
    _model.classifier[1] = nn.Linear(_model.classifier[1].in_features, len(CLASS_NAMES))
    _model.load_state_dict(torch.load(str(WEIGHTS_PATH), map_location=_device))
    _model.to(_device)
    _model.eval()

    return _model, _device


def _get_transforms():
    return transforms.Compose([
        transforms.Resize((300, 300)),
        transforms.ToTensor(),
        transforms.Normalize(
            mean=[0.485, 0.456, 0.406],
            std=[0.229, 0.224, 0.225]
        ),
    ])


async def predict(image_bytes: bytes) -> dict:
    model, device = _get_model()
    transform = _get_transforms()

    image = Image.open(BytesIO(image_bytes)).convert("RGB")
    input_tensor = transform(image).unsqueeze(0).to(device)

    with torch.no_grad():
        outputs = model(input_tensor)
        probabilities = torch.softmax(outputs, dim=1)[0]

    probs_list = probabilities.cpu().numpy().tolist()
    top_idx = int(probabilities.argmax().item())
    top_conf = probs_list[top_idx]

    all_probabilities = {
        CLASS_NAMES[i]: round(p * 100, 2)
        for i, p in enumerate(probs_list)
    }

    return {
        "predicted_ripeness": CLASS_NAMES[top_idx],
        "confidence": round(top_conf * 100, 2),
        "probabilities": all_probabilities,
    }
