# Flood Probability Prediction (LightGBM)

## Overview
This module provides **flood risk assessment** using a LightGBM classification model trained on 21 environmental, geographic, and socioeconomic factors. It predicts flood probability with 81.6% R² accuracy.

## Model Details
- **Algorithm**: LightGBM (Gradient Boosting)
- **Task**: Regression/Probability Prediction
- **R² Score**: 0.816 (81.6% variance explained)
- **Input Features**: 21 (environmental, geographic, human factors)
- **Output**: Flood probability (0-1)
- **Model Format**: Joblib (.joblib)

## Input Features (21 Parameters, 0-1 scale)

1. **MonsoonIntensity** - Intensity of monsoon rains
2. **TopographyDrainage** - Topography and drainage capacity
3. **RiverManagement** - Quality of river management
4. **Deforestation** - Level of deforestation
5. **Urbanization** - Degree of urbanization
6. **ClimateChange** - Climate change impact
7. **DamsQuality** - Quality and maintenance of dams
8. **Siltation** - River siltation level
9. **AgriculturalPractices** - Impact of agricultural activities
10. **Encroachments** - Encroachment on waterways
11. **IneffectiveDisasterPreparedness** - Disaster preparedness level
12. **DrainageSystems** - Quality of drainage infrastructure
13. **CoastalVulnerability** - Vulnerability of coastal areas
14. **Landslides** - Landslide risk
15. **Watersheds** - Watershed condition
16. **DeterioratingInfrastructure** - Infrastructure quality
17. **PopulationScore** - Population vulnerability
18. **WetlandLoss** - Loss of wetlands
19. **InadequatePlanning** - Planning adequacy
20. **PoliticalFactors** - Political/governance factors
21. **AspectRatio** - Geographic aspect ratio

## API Endpoint

### POST `/api/weather/flood-probability-prediction/predict`

**Request Format:**
```json
{
  "monsoon_intensity": 0.7,
  "topography_drainage": 0.4,
  "river_management": 0.6,
  "deforestation": 0.5,
  "urbanization": 0.6,
  "climate_change": 0.65,
  "dams_quality": 0.4,
  "siltation": 0.55,
  "agricultural_practices": 0.5,
  "encroachments": 0.45,
  "ineffective_disaster_preparedness": 0.6,
  "drainage_systems": 0.35,
  "coastal_vulnerability": 0.5,
  "landslides": 0.3,
  "watersheds": 0.4,
  "deteriorating_infrastructure": 0.55,
  "population_score": 0.65,
  "wetland_loss": 0.4,
  "inadequate_planning": 0.5,
  "political_factors": 0.45,
  "aspect_ratio": 0.5
}
```

**Response Example:**
```json
{
  "success": true,
  "data": {
    "flood_probability": 0.72,
    "flood_risk_level": "High Risk",
    "risk_factors": {
      "monsoon": "High",
      "drainage": "Moderate",
      "infrastructure": "Degraded"
    }
  },
  "message": "Flood probability prediction successful"
}
```

## Flood Risk Levels

| Probability | Level | Action Required |
|------------|-------|-----------------|
| 0.0 - 0.3 | Low Risk | Continue normal monitoring |
| 0.3 - 0.5 | Moderate Risk | Enhance preparedness, issue alerts |
| 0.5 - 0.7 | High Risk | Activate flood protection measures |
| 0.7 - 1.0 | Very High Risk | Emergency response, evacuations |

## Files Structure
```
flood_probability_prediction/
├── routes.py               # FastAPI routes
├── schemas.py              # Pydantic request/response models
├── service.py              # Business logic
├── weights/
│   └── flood_probability_lgbm.joblib  # Trained LightGBM model
└── README.md               # This file
```

## Installation Requirements
- lightgbm >= 3.3
- joblib >= 1.0
- NumPy >= 1.21
- pandas >= 1.3

## Usage Example

**cURL:**
```bash
curl -X POST "http://localhost:5005/api/weather/flood-probability-prediction/predict" \
  -H "Content-Type: application/json" \
  -d '{
    "monsoon_intensity": 0.7,
    "topography_drainage": 0.4,
    "river_management": 0.6,
    "deforestation": 0.5,
    "urbanization": 0.6,
    "climate_change": 0.65,
    "dams_quality": 0.4,
    "siltation": 0.55,
    "agricultural_practices": 0.5,
    "encroachments": 0.45,
    "ineffective_disaster_preparedness": 0.6,
    "drainage_systems": 0.35,
    "coastal_vulnerability": 0.5,
    "landslides": 0.3,
    "watersheds": 0.4,
    "deteriorating_infrastructure": 0.55,
    "population_score": 0.65,
    "wetland_loss": 0.4,
    "inadequate_planning": 0.5,
    "political_factors": 0.45,
    "aspect_ratio": 0.5
  }'
```

## Flood Risk Management

Use predictions for:
- **Early Warning Systems**: Issue alerts when probability exceeds thresholds
- **Resource Planning**: Allocate emergency response resources effectively
- **Infrastructure Investment**: Identify vulnerable regions for improvement
- **Disaster Preparedness**: Coordinate evacuation and protection measures
- **Insurance Pricing**: Risk-based premium calculations

## Notes
- **Feature Normalization**: All input features should be in 0-1 range
- **Real-time Capability**: Model optimized for fast inference (< 50ms)
- **Multi-factor Analysis**: Considers environmental, social, and governance factors
- **Flexible Integration**: Works with IoT sensors and data collection systems
