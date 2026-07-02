# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter, HTTPException
import logging
from .service import FloodProbabilityPredictionService
from .schemas import FloodProbabilityPredictionResponse, FloodProbabilityInput

logger = logging.getLogger(__name__)

router = APIRouter(
    prefix="/api/weather/flood-probability-prediction",
    tags=["Weather - Flood Probability Prediction"]
)


@router.post("/predict", response_model=FloodProbabilityPredictionResponse)
async def predict_flood_probability(flood_params: FloodProbabilityInput):
    """
    Predict flood probability from environmental and geographic factors
    
    **Input Parameters (0-1 scale):**
    - monsoon_intensity: Monsoon intensity level
    - topography_drainage: Topography and drainage efficiency
    - river_management: Quality of river management
    - deforestation: Level of deforestation
    - urbanization: Degree of urbanization
    - climate_change: Climate change impact
    - dams_quality: Quality of dams
    - siltation: Amount of siltation in waterways
    - agricultural_practices: Impact of agricultural practices
    - encroachments: Level of encroachments on waterways
    - ineffective_disaster_preparedness: Disaster preparedness level
    - drainage_systems: Quality of drainage systems
    - coastal_vulnerability: Coastal vulnerability
    - landslides: Landslide risk
    - watersheds: Watershed condition
    - deteriorating_infrastructure: Infrastructure quality
    - population_score: Population vulnerability
    - wetland_loss: Wetland loss
    - inadequate_planning: Planning adequacy
    - political_factors: Political factors
    - aspect_ratio: Geographic aspect ratio
    
    **Returns:**
    - Flood probability (0-1), risk level, and contributing factors
    """
    try:
        # Convert input to dictionary
        params_dict = {
            "monsoon_intensity": flood_params.monsoon_intensity,
            "topography_drainage": flood_params.topography_drainage,
            "river_management": flood_params.river_management,
            "deforestation": flood_params.deforestation,
            "urbanization": flood_params.urbanization,
            "climate_change": flood_params.climate_change,
            "dams_quality": flood_params.dams_quality,
            "siltation": flood_params.siltation,
            "agricultural_practices": flood_params.agricultural_practices,
            "encroachments": flood_params.encroachments,
            "ineffective_disaster_preparedness": flood_params.ineffective_disaster_preparedness,
            "drainage_systems": flood_params.drainage_systems,
            "coastal_vulnerability": flood_params.coastal_vulnerability,
            "landslides": flood_params.landslides,
            "watersheds": flood_params.watersheds,
            "deteriorating_infrastructure": flood_params.deteriorating_infrastructure,
            "population_score": flood_params.population_score,
            "wetland_loss": flood_params.wetland_loss,
            "inadequate_planning": flood_params.inadequate_planning,
            "political_factors": flood_params.political_factors,
            "aspect_ratio": flood_params.aspect_ratio
        }
        
        # Perform prediction
        prediction = FloodProbabilityPredictionService.predict(params_dict)
        
        return FloodProbabilityPredictionResponse(
            success=True,
            data=prediction,
            message="Flood probability prediction successful"
        )
    except Exception as e:
        logger.error(f"Error in flood probability prediction: {str(e)}")
        raise HTTPException(
            status_code=500,
            detail=f"Error during prediction: {str(e)}"
        )
