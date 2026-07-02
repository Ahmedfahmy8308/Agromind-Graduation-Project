# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import os
import numpy as np
import torch
import torch.nn as nn
import torchvision.transforms as transforms
import torchvision.models as models
from PIL import Image
from typing import Dict, Tuple
import logging

logger = logging.getLogger(__name__)


class ShrimpDiseaseDetectionService:
    _instance = None
    _model = None
    _class_names = None
    _class_names_mtime = None
    
    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
        return cls._instance
    
    @staticmethod
    def load_class_names() -> list:
        """Load class names from text file with auto-reload on file modification"""
        weights_dir = os.path.dirname(__file__)
        class_names_path = os.path.join(weights_dir, "weights", "class_names.txt")
        
        if os.path.exists(class_names_path):
            current_mtime = os.path.getmtime(class_names_path)
            
            if ShrimpDiseaseDetectionService._class_names_mtime != current_mtime or ShrimpDiseaseDetectionService._class_names is None:
                try:
                    with open(class_names_path, 'r') as f:
                        ShrimpDiseaseDetectionService._class_names = [line.strip() for line in f.readlines() if line.strip()]
                    ShrimpDiseaseDetectionService._class_names_mtime = current_mtime
                    logger.info(f"Loaded {len(ShrimpDiseaseDetectionService._class_names)} shrimp disease classes")
                except Exception as e:
                    logger.error(f"Error loading class names: {e}")
                    ShrimpDiseaseDetectionService._class_names = [f"Class_{i}" for i in range(4)]
        else:
            logger.warning(f"Class names file not found at {class_names_path}")
            ShrimpDiseaseDetectionService._class_names = [f"Class_{i}" for i in range(4)]
        
        return ShrimpDiseaseDetectionService._class_names
    
    @staticmethod
    def load_model():
        """Load the PyTorch model"""
        if ShrimpDiseaseDetectionService._model is None:
            try:
                weights_dir = os.path.dirname(__file__)
                model_path = os.path.join(weights_dir, "weights", "shrimp_disease_model.pth")
                
                if os.path.exists(model_path):
                    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
                    loaded_obj = torch.load(model_path, map_location=device)

                    # Some training scripts save the full model, others save only state_dict/checkpoint.
                    if isinstance(loaded_obj, nn.Module):
                        ShrimpDiseaseDetectionService._model = loaded_obj.to(device)
                    else:
                        class_names = ShrimpDiseaseDetectionService.load_class_names()
                        num_classes = max(len(class_names), 1)

                        model = models.efficientnet_b0(weights=None)
                        in_features = model.classifier[1].in_features
                        model.classifier[1] = nn.Linear(in_features, num_classes)

                        if isinstance(loaded_obj, dict) and "state_dict" in loaded_obj:
                            state_dict = loaded_obj["state_dict"]
                        elif isinstance(loaded_obj, dict) and "model_state_dict" in loaded_obj:
                            state_dict = loaded_obj["model_state_dict"]
                        else:
                            state_dict = loaded_obj

                        # Handle DataParallel checkpoints with `module.` prefix.
                        if isinstance(state_dict, dict):
                            state_dict = {
                                k.replace("module.", "", 1) if k.startswith("module.") else k: v
                                for k, v in state_dict.items()
                            }

                        model.load_state_dict(state_dict, strict=False)
                        ShrimpDiseaseDetectionService._model = model.to(device)

                    ShrimpDiseaseDetectionService._model.eval()
                    logger.info("Shrimp Disease Detection model loaded successfully")
                else:
                    logger.error(f"Model file not found at {model_path}")
                    raise FileNotFoundError(f"Model file not found: {model_path}")
            except Exception as e:
                logger.error(f"Error loading model: {e}")
                raise
        
        return ShrimpDiseaseDetectionService._model
    
    @staticmethod
    def preprocess_image(img_path: str, target_size: Tuple[int, int] = (224, 224)) -> torch.Tensor:
        """Preprocess image for model inference"""
        try:
            transform = transforms.Compose([
                transforms.Resize(target_size),
                transforms.ToTensor(),
                transforms.Normalize(mean=[0.485, 0.456, 0.406],
                                      std=[0.229, 0.224, 0.225])
            ])
            
            img = Image.open(img_path).convert('RGB')
            img_tensor = transform(img)
            img_tensor = img_tensor.unsqueeze(0)  # Add batch dimension
            
            return img_tensor
        except Exception as e:
            logger.error(f"Error preprocessing image: {e}")
            raise
    
    @staticmethod
    def predict(img_path: str) -> Dict:
        """Predict shrimp disease from image"""
        try:
            model = ShrimpDiseaseDetectionService.load_model()
            class_names = ShrimpDiseaseDetectionService.load_class_names()
            
            img_tensor = ShrimpDiseaseDetectionService.preprocess_image(img_path)
            device = next(model.parameters()).device
            img_tensor = img_tensor.to(device)
            
            with torch.no_grad():
                outputs = model(img_tensor)
                probabilities = torch.softmax(outputs, dim=1)[0]
            
            # Get top prediction
            top_idx = torch.argmax(probabilities).item()
            top_confidence = float(probabilities[top_idx])
            
            # Get predicted disease
            if top_idx < len(class_names):
                predicted_disease = class_names[top_idx]
            else:
                predicted_disease = f"Class_{top_idx}"
            
            # Get top 5 predictions (or available)
            top_k = min(len(class_names), 5)
            top_k_idx = torch.topk(probabilities, top_k)[1].cpu().numpy()
            top_predictions = {
                (class_names[idx] if idx < len(class_names) else f"Class_{idx}"): float(probabilities[idx])
                for idx in top_k_idx
            }
            
            return {
                "predicted_disease": predicted_disease,
                "confidence": top_confidence,
                "top_predictions": top_predictions
            }
        except Exception as e:
            logger.error(f"Error during prediction: {e}")
            raise
