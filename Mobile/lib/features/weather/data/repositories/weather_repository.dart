/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../models/drought_risk_prediction_model.dart';
import '../models/flood_probability_prediction_model.dart';
import '../models/rainfall_intensity_prediction_model.dart';
import '../models/short_term_weather_prediction_model.dart';
import '../services/drought_risk_prediction_service.dart';
import '../services/flood_probability_prediction_service.dart';
import '../services/rainfall_intensity_prediction_service.dart';
import '../services/short_term_weather_prediction_service.dart';
import '../../../../core/network/api_client.dart';

/// Core ML endpoints under `/api/weather/*`.
class WeatherRepository {
  WeatherRepository({
    DroughtRiskPredictionService? drought,
    FloodProbabilityPredictionService? flood,
    RainfallIntensityPredictionService? rainfall,
    ShortTermWeatherPredictionService? shortTerm,
  })  : _drought = drought ?? DroughtRiskPredictionService(ApiClient()),
        _flood = flood ?? FloodProbabilityPredictionService(ApiClient()),
        _rainfall = rainfall ?? RainfallIntensityPredictionService(ApiClient()),
        _shortTerm = shortTerm ?? ShortTermWeatherPredictionService(ApiClient());

  final DroughtRiskPredictionService _drought;
  final FloodProbabilityPredictionService _flood;
  final RainfallIntensityPredictionService _rainfall;
  final ShortTermWeatherPredictionService _shortTerm;

  Future<DroughtRiskPredictionPredictResponse> predictDrought(
    DroughtRiskPredictionRequest request,
  ) =>
      _drought.predict(request);

  Future<FloodProbabilityPredictionPredictResponse> predictFlood(
    FloodProbabilityPredictionRequest request,
  ) =>
      _flood.predict(request);

  Future<RainfallIntensityPredictionPredictResponse> predictRainfallIntensity(
    RainfallIntensityPredictionRequest request,
  ) =>
      _rainfall.predict(request);

  Future<ShortTermWeatherPredictionPredictResponse> predictShortTermWeather(
    Map<String, dynamic> request,
  ) =>
      _shortTerm.predict(request);
}
