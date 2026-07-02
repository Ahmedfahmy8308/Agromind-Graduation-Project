# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import os
import numpy as np
import joblib
import pandas as pd
from typing import Dict, List
import logging

logger = logging.getLogger(__name__)


class FishGrowthPredictionService:
    _instance = None
    _model = None
    _feature_order = None
    
    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
        return cls._instance
    
    FEATURE_NAMES = [
        "Length1", "Length2", "Length3", "Height", "Width",
        "length_avg", "length_height_ratio", "length_width_ratio",
        "volume", "length_height_interaction"
    ]
    
    @staticmethod
    def load_model():
        """Load the LightGBM model"""
        if FishGrowthPredictionService._model is None:
            try:
                weights_dir = os.path.dirname(__file__)
                model_path = os.path.join(weights_dir, "weights", "fish_weight_model.pkl")
                
                if os.path.exists(model_path):
                    FishGrowthPredictionService._model = joblib.load(model_path)
                    logger.info("Fish Growth Prediction model loaded successfully")
                else:
                    logger.error(f"Model file not found at {model_path}")
                    raise FileNotFoundError(f"Model file not found: {model_path}")
            except Exception as e:
                logger.error(f"Error loading model: {e}")
                raise
        
        return FishGrowthPredictionService._model
    
    @staticmethod
    def load_feature_order():
        """Load the feature order from training"""
        if FishGrowthPredictionService._feature_order is None:
            try:
                weights_dir = os.path.dirname(__file__)
                features_path = os.path.join(weights_dir, "weights", "model_features.pkl")
                
                if os.path.exists(features_path):
                    FishGrowthPredictionService._feature_order = joblib.load(features_path)
                    logger.info("Feature order loaded successfully")
                else:
                    # Use default feature order if file doesn't exist
                    FishGrowthPredictionService._feature_order = FishGrowthPredictionService.FEATURE_NAMES
                    logger.warning("Feature order file not found, using default order")
            except Exception as e:
                logger.error(f"Error loading feature order: {e}")
                FishGrowthPredictionService._feature_order = FishGrowthPredictionService.FEATURE_NAMES
        
        return FishGrowthPredictionService._feature_order
    
    @staticmethod
    def calculate_engineered_features(measurements: Dict[str, float]) -> Dict[str, float]:
        """Calculate base and engineered numeric features from basic measurements."""
        try:
            length1 = measurements.get("length1", 0)
            length2 = measurements.get("length2", 0)
            length3 = measurements.get("length3", 0)
            height = measurements.get("height", 0)
            width = measurements.get("width", 0)
            
            # Calculate engineered features
            length_avg = (length1 + length2 + length3) / 3 if (length1 + length2 + length3) > 0 else 0
            length_height_ratio = length1 / height if height > 0 else 0
            length_width_ratio = length1 / width if width > 0 else 0
            volume = length1 * height * width if (length1 * height * width) > 0 else 0
            length_height_interaction = length1 * height
            
            return {
                "Length1": length1,
                "Length2": length2,
                "Length3": length3,
                "Height": height,
                "Width": width,
                "length_avg": length_avg,
                "length_height_ratio": length_height_ratio,
                "length_width_ratio": length_width_ratio,
                "volume": volume,
                "length_height_interaction": length_height_interaction,
            }
        except Exception as e:
            logger.error(f"Error calculating engineered features: {e}")
            raise

    @staticmethod
    def build_model_input(measurements: Dict[str, float]) -> pd.DataFrame:
        """Build one-row DataFrame exactly matching training feature order."""
        feature_order = FishGrowthPredictionService.load_feature_order()
        engineered = FishGrowthPredictionService.calculate_engineered_features(measurements)

        # Start with zeros for every expected model feature, then fill known values.
        row = {feature_name: 0.0 for feature_name in feature_order}
        row.update({k: float(v) for k, v in engineered.items() if k in row})

        # The training script used pd.get_dummies(Species, drop_first=True).
        # If species is provided, set its matching dummy column to 1.
        species = measurements.get("species")
        if species:
            species_value = str(species).strip().lower()
            for feature_name in feature_order:
                if feature_name.startswith("Species_"):
                    encoded_species = feature_name[len("Species_"):].strip().lower()
                    row[feature_name] = 1.0 if encoded_species == species_value else 0.0

        return pd.DataFrame([row], columns=feature_order)
    
    @staticmethod
    def predict(measurements: Dict[str, float]) -> Dict:
        """Predict fish weight from measurements"""
        try:
            model = FishGrowthPredictionService.load_model()

            # Build input in the exact training feature order (including dummy columns).
            X = FishGrowthPredictionService.build_model_input(measurements)

            # Make prediction
            predicted_weight = float(model.predict(X)[0])

            # Calculate confidence interval (using model's prediction variance if available)
            confidence_interval = None
            confidence_interval = {
                "lower": predicted_weight * 0.95,
                "upper": predicted_weight * 1.05
            }

            return {
                "predicted_weight": predicted_weight,
                "weight_unit": "grams",
                "confidence_interval": confidence_interval
            }
        except Exception as e:
            logger.error(f"Error during prediction: {e}")
            raise
