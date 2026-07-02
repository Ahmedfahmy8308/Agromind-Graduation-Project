/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../models/energy_consumption_model.dart';
import '../models/solar_power_forecast_model.dart';
import '../services/energy_consumption_service.dart';
import '../services/solar_power_forecast_service.dart';
import '../../../../core/network/api_client.dart';

/// Core-backed energy predictions (`/api/energy/*`).
class EnergyRepository {
  EnergyRepository({
    EnergyConsumptionService? consumption,
    SolarPowerForecastService? solar,
  })  : _consumption = consumption ?? EnergyConsumptionService(ApiClient()),
        _solar = solar ?? SolarPowerForecastService(ApiClient());

  final EnergyConsumptionService _consumption;
  final SolarPowerForecastService _solar;

  Future<EnergyConsumptionPredictResponse> predictEnergyConsumption(
    Object requestBody,
  ) =>
      _consumption.predict(requestBody);

  Future<SolarPowerForecastPredictResponse> predictSolarPower(
    Object requestBody,
  ) =>
      _solar.predict(requestBody);
}
