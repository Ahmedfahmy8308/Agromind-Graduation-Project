# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import os
import numpy as np
from tensorflow.keras.models import load_model
from tensorflow.keras.preprocessing import image
from tensorflow.keras.applications.efficientnet import preprocess_input
from typing import Dict, Tuple
import logging

logger = logging.getLogger(__name__)


class FishTypeDetectionService:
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
            
            if FishTypeDetectionService._class_names_mtime != current_mtime or FishTypeDetectionService._class_names is None:
                try:
                    with open(class_names_path, 'r') as f:
                        FishTypeDetectionService._class_names = [line.strip() for line in f.readlines() if line.strip()]
                    FishTypeDetectionService._class_names_mtime = current_mtime
                    logger.info(f"Loaded {len(FishTypeDetectionService._class_names)} fish types")
                except Exception as e:
                    logger.error(f"Error loading class names: {e}")
                    FishTypeDetectionService._class_names = [f"Class_{i}" for i in range(31)]
        else:
            logger.warning(f"Class names file not found at {class_names_path}")
            FishTypeDetectionService._class_names = [f"Class_{i}" for i in range(31)]
        
        return FishTypeDetectionService._class_names
    
    @staticmethod
    def load_model():
        """Load the TensorFlow model"""
        if FishTypeDetectionService._model is None:
            try:
                weights_dir = os.path.dirname(__file__)
                model_path = os.path.join(weights_dir, "weights", "best_model.h5")
                
                if os.path.exists(model_path):
                    FishTypeDetectionService._model = load_model(model_path)
                    logger.info("Fish Type Detection model loaded successfully")
                else:
                    logger.error(f"Model file not found at {model_path}")
                    raise FileNotFoundError(f"Model file not found: {model_path}")
            except Exception as e:
                logger.error(f"Error loading model: {e}")
                raise
        
        return FishTypeDetectionService._model
    
    @staticmethod
    def preprocess_image(img_path: str, target_size: Tuple[int, int] = (300, 300)) -> np.ndarray:
        """Preprocess image for model inference"""
        try:
            img = image.load_img(img_path, target_size=target_size)
            img_array = image.img_to_array(img)
            img_array = np.expand_dims(img_array, axis=0)
            img_array = preprocess_input(img_array)
            return img_array
        except Exception as e:
            logger.error(f"Error preprocessing image: {e}")
            raise
    
    @staticmethod
    def predict(img_path: str) -> Dict:
        """Predict fish type from image"""
        try:
            model = FishTypeDetectionService.load_model()
            class_names = FishTypeDetectionService.load_class_names()
            
            img_array = FishTypeDetectionService.preprocess_image(img_path)
            
            predictions = model.predict(img_array, verbose=0)[0]
            
            # Get top prediction
            top_idx = np.argmax(predictions)
            top_confidence = float(predictions[top_idx])
            
            # Get predicted class name
            if top_idx < len(class_names):
                predicted_fish = class_names[top_idx]
            else:
                predicted_fish = f"Class_{top_idx}"
            
            # Get top 5 predictions
            top_5_idx = np.argsort(predictions)[-5:][::-1]
            top_predictions = {
                (class_names[idx] if idx < len(class_names) else f"Class_{idx}"): float(predictions[idx])
                for idx in top_5_idx
            }
            
            return {
                "predicted_fish": predicted_fish,
                "confidence": top_confidence,
                "top_predictions": top_predictions
            }
        except Exception as e:
            logger.error(f"Error during prediction: {e}")
            raise
