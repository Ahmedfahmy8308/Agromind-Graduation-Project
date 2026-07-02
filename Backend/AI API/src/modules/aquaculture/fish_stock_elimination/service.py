# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import os
import logging
from ultralytics import YOLO

logger = logging.getLogger(__name__)

class FishStockEliminationService:
    _instance = None
    _model = None
    
    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
        return cls._instance
        
    @staticmethod
    def load_model():
        if FishStockEliminationService._model is None:
            try:
                weights_dir = os.path.dirname(__file__)
                model_path = os.path.join(weights_dir, "weights", "fish_model.pt")
                if os.path.exists(model_path):
                    FishStockEliminationService._model = YOLO(model_path)
                    logger.info("Fish Stock model loaded successfully.")
                else:
                    raise FileNotFoundError(f"Model file not found: {model_path}")
            except Exception as e:
                logger.error(f"Error loading model: {e}")
                raise
        return FishStockEliminationService._model

    @staticmethod
    def predict(img_path: str) -> dict:
        try:
            model = FishStockEliminationService.load_model()
            results = model.predict(img_path, conf=0.25)
            
            detections = []
            count = 0
            
            for result in results:
                boxes = result.boxes
                for box in boxes:
                    x1, y1, x2, y2 = box.xyxy[0].tolist()
                    conf = box.conf[0].item()
                    cls_id = int(box.cls[0].item())
                    # Assuming class 0 is fish
                    detections.append({
                        "bbox": [x1, y1, x2, y2],
                        "confidence": conf,
                        "class_id": cls_id,
                        "class_name": result.names[cls_id]
                    })
                    count += 1
            
            return {
                "count": count,
                "detections": detections
            }
        except Exception as e:
            logger.error(f"Error during prediction: {e}")
            raise
