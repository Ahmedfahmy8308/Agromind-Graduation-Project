# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import os
import numpy as np
import joblib
from typing import Dict, List
import logging
import warnings

logger = logging.getLogger(__name__)

# Suppress warnings about invalid feature names
warnings.filterwarnings("ignore", message="X does not have valid feature names, but StandardScaler was fitted with feature names")


class WaterQualityPredictionService:
    _instance = None
    _model = None
    _scaler = None
    _class_names = None
    _class_names_mtime = None
    
    QUALITY_CLASSES = {
        "Poor": 0,
        "Moderate": 1,
        "Good": 2
    }
    
    FEATURE_NAMES = [
        "Temperature", "Turbidity", "Dissolved_Oxygen", "BOD", "CO2",
        "pH", "Alkalinity", "Hardness", "Calcium", "Ammonia",
        "Nitrite", "Phosphorus", "H2S", "Plankton"
    ]
    
    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
        return cls._instance
    
    @staticmethod
    def load_class_names() -> list:
        """Load quality class names from text file"""
        weights_dir = os.path.dirname(__file__)
        class_names_path = os.path.join(weights_dir, "weights", "class_names.txt")
        
        if os.path.exists(class_names_path):
            current_mtime = os.path.getmtime(class_names_path)
            
            if WaterQualityPredictionService._class_names_mtime != current_mtime or WaterQualityPredictionService._class_names is None:
                try:
                    with open(class_names_path, 'r') as f:
                        WaterQualityPredictionService._class_names = [line.strip() for line in f.readlines() if line.strip()]
                    WaterQualityPredictionService._class_names_mtime = current_mtime
                    logger.info(f"Loaded {len(WaterQualityPredictionService._class_names)} quality classes")
                except Exception as e:
                    logger.error(f"Error loading class names: {e}")
                    WaterQualityPredictionService._class_names = list(WaterQualityPredictionService.QUALITY_CLASSES.keys())
        else:
            logger.warning(f"Class names file not found at {class_names_path}")
            WaterQualityPredictionService._class_names = list(WaterQualityPredictionService.QUALITY_CLASSES.keys())
        
        return WaterQualityPredictionService._class_names
    
    @staticmethod
    def load_model():
        """Load the LightGBM classification model"""
        if WaterQualityPredictionService._model is None:
            try:
                weights_dir = os.path.dirname(__file__)
                model_path = os.path.join(weights_dir, "weights", "model_final.pkl")
                
                if os.path.exists(model_path):
                    WaterQualityPredictionService._model = joblib.load(model_path)
                    logger.info("Water Quality Prediction model loaded successfully")
                else:
                    logger.error(f"Model file not found at {model_path}")
                    raise FileNotFoundError(f"Model file not found: {model_path}")
            except Exception as e:
                logger.error(f"Error loading model: {e}")
                raise
        
        return WaterQualityPredictionService._model
    
    @staticmethod
    def load_scaler():
        """Load the feature scaler"""
        if WaterQualityPredictionService._scaler is None:
            try:
                weights_dir = os.path.dirname(__file__)
                scaler_path = os.path.join(weights_dir, "weights", "scaler_final.pkl")
                
                if os.path.exists(scaler_path):
                    WaterQualityPredictionService._scaler = joblib.load(scaler_path)
                    logger.info("Scaler loaded successfully")
                else:
                    logger.warning(f"Scaler file not found at {scaler_path}, using raw features")
            except Exception as e:
                logger.error(f"Error loading scaler: {e}")
        
        return WaterQualityPredictionService._scaler
    
    @staticmethod
    def predict(water_params: Dict[str, float]) -> Dict:
        """Predict water quality from parameters"""
        try:
            model = WaterQualityPredictionService.load_model()
            scaler = WaterQualityPredictionService.load_scaler()
            class_names = WaterQualityPredictionService.load_class_names()
            
            # Prepare feature array
            features = [
                water_params.get("temperature", 0),
                water_params.get("turbidity", 0),
                water_params.get("dissolved_oxygen", 0),
                water_params.get("bod", 0),
                water_params.get("co2", 0),
                water_params.get("ph", 0),
                water_params.get("alkalinity", 0),
                water_params.get("hardness", 0),
                water_params.get("calcium", 0),
                water_params.get("ammonia", 0),
                water_params.get("nitrite", 0),
                water_params.get("phosphorus", 0),
                water_params.get("h2s", 0),
                water_params.get("plankton", 0)
            ]
            
            X = np.array([features])
            
            # Scale features if scaler is available
            if scaler is not None:
                X = scaler.transform(X)
            
            # Make prediction
            quality_level = int(model.predict(X)[0])
            
            # Get prediction probabilities
            probabilities = model.predict_proba(X)[0]
            
            # Get predicted quality label
            if quality_level < len(class_names):
                predicted_quality = class_names[quality_level]
            else:
                predicted_quality = f"Class_{quality_level}"
            
            # Confidence for predicted class
            confidence = float(probabilities[quality_level]) if quality_level < len(probabilities) else 0.0
            
            # Get probability for each class
            probabilities_dict = {
                (class_names[i] if i < len(class_names) else f"Class_{i}"): float(probabilities[i])
                for i in range(len(probabilities))
            }
            
            return {
                "predicted_quality": predicted_quality,
                "quality_level": quality_level,
                "confidence": confidence,
                "probabilities": probabilities_dict
            }
        except Exception as e:
            logger.error(f"Error during prediction: {e}")
            raise
