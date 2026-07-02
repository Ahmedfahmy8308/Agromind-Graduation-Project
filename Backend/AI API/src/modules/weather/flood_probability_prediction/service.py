# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import os
import numpy as np
import joblib
from typing import Dict
import logging

logger = logging.getLogger(__name__)


class FloodProbabilityPredictionService:
    _instance = None
    _model = None
    
    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
        return cls._instance
    
    FEATURE_NAMES = [
        "MonsoonIntensity", "TopographyDrainage", "RiverManagement",
        "Deforestation", "Urbanization", "ClimateChange", "DamsQuality",
        "Siltation", "AgriculturalPractices", "Encroachments",
        "IneffectiveDisasterPreparedness", "DrainageSystems",
        "CoastalVulnerability", "Landslides", "Watersheds",
        "DeterioratingInfrastructure", "PopulationScore", "WetlandLoss",
        "InadequatePlanning", "PoliticalFactors", "AspectRatio"
    ]
    
    @staticmethod
    def load_model():
        """Load the LightGBM model"""
        if FloodProbabilityPredictionService._model is None:
            try:
                weights_dir = os.path.dirname(__file__)
                model_path = os.path.join(weights_dir, "weights", "flood_probability_lgbm.joblib")
                
                if os.path.exists(model_path):
                    FloodProbabilityPredictionService._model = joblib.load(model_path)
                    logger.info("Flood Probability model loaded successfully")
                else:
                    logger.error(f"Model file not found at {model_path}")
                    raise FileNotFoundError(f"Model file not found: {model_path}")
            except Exception as e:
                logger.error(f"Error loading model: {e}")
                raise
        
        return FloodProbabilityPredictionService._model
    
    @staticmethod
    def predict(flood_params: Dict[str, float]) -> Dict:
        """Predict flood probability from environmental parameters"""
        try:
            model = FloodProbabilityPredictionService.load_model()
            
            # Prepare feature array in correct order
            features = [
                flood_params.get("monsoon_intensity", 0),
                flood_params.get("topography_drainage", 0),
                flood_params.get("river_management", 0),
                flood_params.get("deforestation", 0),
                flood_params.get("urbanization", 0),
                flood_params.get("climate_change", 0),
                flood_params.get("dams_quality", 0),
                flood_params.get("siltation", 0),
                flood_params.get("agricultural_practices", 0),
                flood_params.get("encroachments", 0),
                flood_params.get("ineffective_disaster_preparedness", 0),
                flood_params.get("drainage_systems", 0),
                flood_params.get("coastal_vulnerability", 0),
                flood_params.get("landslides", 0),
                flood_params.get("watersheds", 0),
                flood_params.get("deteriorating_infrastructure", 0),
                flood_params.get("population_score", 0),
                flood_params.get("wetland_loss", 0),
                flood_params.get("inadequate_planning", 0),
                flood_params.get("political_factors", 0),
                flood_params.get("aspect_ratio", 0)
            ]
            
            # Convert to DataFrame with feature names to match model expectations
            import pandas as pd
            X = pd.DataFrame([features], columns=FloodProbabilityPredictionService.FEATURE_NAMES)
            
            # Make prediction
            flood_probability = float(model.predict(X)[0])
            
            # Ensure probability is in [0, 1] range
            flood_probability = max(0, min(1, flood_probability))
            
            # Determine risk level
            if flood_probability > 0.7:
                risk_level = "Very High Risk"
                risk_factors = {
                    "monsoon": "Critical",
                    "drainage": "Poor",
                    "infrastructure": "Deteriorated"
                }
            elif flood_probability > 0.5:
                risk_level = "High Risk"
                risk_factors = {
                    "monsoon": "High",
                    "drainage": "Moderate",
                    "infrastructure": "Degraded"
                }
            elif flood_probability > 0.3:
                risk_level = "Moderate Risk"
                risk_factors = {
                    "monsoon": "Moderate",
                    "drainage": "Fair",
                    "infrastructure": "Adequate"
                }
            else:
                risk_level = "Low Risk"
                risk_factors = {
                    "monsoon": "Low",
                    "drainage": "Good",
                    "infrastructure": "Well-maintained"
                }
            
            return {
                "flood_probability": flood_probability,
                "flood_risk_level": risk_level,
                "risk_factors": risk_factors
            }
        except Exception as e:
            logger.error(f"Error during prediction: {e}")
            raise
