/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/network/api_client.dart';
import 'features/agriculture/presentation/viewmodels/crop_recommendation_view_model.dart';
import 'features/agriculture/presentation/viewmodels/disease_detection_view_model.dart';
import 'features/energy/presentation/viewmodels/farm_energy_consumption_view_model.dart';
import 'features/energy/presentation/viewmodels/energy_monitoring_view_model.dart';

import 'features/auth/data/services/auth_service.dart';
import 'features/auth/data/models/auth_models.dart';
import 'features/users/data/services/user_service.dart';
import 'features/users/data/models/admin_models.dart';
import 'features/users/data/services/admin_service.dart';
import 'features/chatbot/data/services/llm_service.dart';
import 'features/agriculture/data/services/crop_disease_detection_service.dart';
import 'features/agriculture/data/services/crop_recommendation_service.dart';
import 'features/agriculture/data/services/crop_yield_prediction_service.dart';
import 'features/agriculture/data/services/fertilizer_optimization_service.dart';
import 'features/agriculture/data/services/fruit_ripeness_prediction_service.dart';
import 'features/agriculture/data/services/fruit_type_prediction_service.dart';
import 'features/agriculture/data/services/irrigation_management_service.dart';
import 'features/agriculture/data/repositories/agriculture_repository.dart';
import 'features/aquaculture/data/services/fish_disease_detection_service.dart';
import 'features/aquaculture/data/services/fish_stock_elimination_service.dart';
import 'features/aquaculture/data/services/shrimp_stock_elimination_service.dart';
import 'features/aquaculture/data/services/fish_growth_prediction_service.dart';
import 'features/aquaculture/data/services/fish_type_detection_service.dart';
import 'features/aquaculture/data/services/shrimp_disease_detection_service.dart';
import 'features/aquaculture/data/services/water_quality_prediction_service.dart';
import 'features/weather/data/services/drought_risk_prediction_service.dart';
import 'features/weather/data/services/flood_probability_prediction_service.dart';
import 'features/weather/data/services/rainfall_intensity_prediction_service.dart';
import 'features/weather/data/services/short_term_weather_prediction_service.dart';
import 'features/energy/data/services/energy_consumption_service.dart';
import 'features/energy/data/services/solar_power_forecast_service.dart';
import 'features/weather/data/repositories/weather_repository.dart';
import 'features/energy/data/repositories/energy_repository.dart';

import 'features/agriculture/presentation/viewmodels/fertilizer_optimization_view_model.dart';
import 'features/agriculture/presentation/viewmodels/fruit_ripeness_prediction_view_model.dart';
import 'features/agriculture/presentation/viewmodels/fruit_type_prediction_view_model.dart';
import 'features/agriculture/presentation/viewmodels/irrigation_management_view_model.dart';
import 'features/aquaculture/presentation/viewmodels/fish_disease_detection_view_model.dart';
import 'features/aquaculture/presentation/viewmodels/fish_stock_elimination_view_model.dart';
import 'features/aquaculture/presentation/viewmodels/shrimp_stock_elimination_view_model.dart';
import 'features/aquaculture/presentation/viewmodels/fish_growth_prediction_view_model.dart';
import 'features/aquaculture/presentation/viewmodels/fish_type_detection_view_model.dart';
import 'features/aquaculture/presentation/viewmodels/shrimp_disease_detection_view_model.dart';
import 'features/aquaculture/presentation/viewmodels/water_quality_prediction_view_model.dart';
import 'features/weather/presentation/viewmodels/drought_risk_prediction_view_model.dart';
import 'features/weather/presentation/viewmodels/flood_probability_prediction_view_model.dart';
import 'features/weather/presentation/viewmodels/rainfall_intensity_prediction_view_model.dart';
import 'features/weather/presentation/viewmodels/short_term_weather_prediction_view_model.dart';
import 'features/energy/presentation/viewmodels/energy_consumption_view_model.dart';
import 'features/energy/presentation/viewmodels/solar_power_forecast_view_model.dart';

// Core Services — single [ApiClient] for cookies + auth session
final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());

// --- New AI & Feature Providers ---
final userServiceProvider = Provider<UserService>(
  (ref) => UserService(ref.watch(apiClientProvider)),
);
final llmCoreServiceProvider = Provider<LLMService>(
  (ref) => LLMService(ref.watch(apiClientProvider)),
);
final cropDiseaseDetectionServiceProvider =
    Provider<CropDiseaseDetectionService>(
      (ref) => CropDiseaseDetectionService(ref.watch(apiClientProvider)),
    );
final cropRecommendationServiceProvider = Provider<CropRecommendationService>(
  (ref) => CropRecommendationService(ref.watch(apiClientProvider)),
);
final cropYieldPredictionServiceProvider = Provider<CropYieldPredictionService>(
  (ref) => CropYieldPredictionService(ref.watch(apiClientProvider)),
);
final fertilizerOptimizationServiceProvider =
    Provider<FertilizerOptimizationService>(
      (ref) => FertilizerOptimizationService(ref.watch(apiClientProvider)),
    );
final fruitRipenessPredictionServiceProvider =
    Provider<FruitRipenessPredictionService>(
      (ref) => FruitRipenessPredictionService(ref.watch(apiClientProvider)),
    );
final fruitTypePredictionServiceProvider = Provider<FruitTypePredictionService>(
  (ref) => FruitTypePredictionService(ref.watch(apiClientProvider)),
);
final irrigationManagementServiceProvider =
    Provider<IrrigationManagementService>(
      (ref) => IrrigationManagementService(ref.watch(apiClientProvider)),
    );
final fishDiseaseDetectionServiceProvider =
    Provider<FishDiseaseDetectionService>(
      (ref) => FishDiseaseDetectionService(ref.watch(apiClientProvider)),
    );
final fishStockEliminationServiceProvider =
    Provider<FishStockEliminationService>(
      (ref) => FishStockEliminationService(ref.watch(apiClientProvider)),
    );
final shrimpStockEliminationServiceProvider =
    Provider<ShrimpStockEliminationService>(
      (ref) => ShrimpStockEliminationService(ref.watch(apiClientProvider)),
    );
final fishGrowthPredictionServiceProvider =
    Provider<FishGrowthPredictionService>(
      (ref) => FishGrowthPredictionService(ref.watch(apiClientProvider)),
    );
final fishTypeDetectionServiceProvider = Provider<FishTypeDetectionService>(
  (ref) => FishTypeDetectionService(ref.watch(apiClientProvider)),
);
final shrimpDiseaseDetectionServiceProvider =
    Provider<ShrimpDiseaseDetectionService>(
      (ref) => ShrimpDiseaseDetectionService(ref.watch(apiClientProvider)),
    );
final waterQualityPredictionServiceProvider =
    Provider<WaterQualityPredictionService>(
      (ref) => WaterQualityPredictionService(ref.watch(apiClientProvider)),
    );
final droughtRiskPredictionServiceProvider =
    Provider<DroughtRiskPredictionService>(
      (ref) => DroughtRiskPredictionService(ref.watch(apiClientProvider)),
    );
final floodProbabilityPredictionServiceProvider =
    Provider<FloodProbabilityPredictionService>(
      (ref) => FloodProbabilityPredictionService(ref.watch(apiClientProvider)),
    );
final rainfallIntensityPredictionServiceProvider =
    Provider<RainfallIntensityPredictionService>(
      (ref) => RainfallIntensityPredictionService(ref.watch(apiClientProvider)),
    );
final shortTermWeatherPredictionServiceProvider =
    Provider<ShortTermWeatherPredictionService>(
      (ref) => ShortTermWeatherPredictionService(ref.watch(apiClientProvider)),
    );
final energyConsumptionServiceProvider = Provider<EnergyConsumptionService>(
  (ref) => EnergyConsumptionService(ref.watch(apiClientProvider)),
);
final solarPowerForecastServiceProvider = Provider<SolarPowerForecastService>(
  (ref) => SolarPowerForecastService(ref.watch(apiClientProvider)),
);

final agricultureRepositoryProvider = Provider<AgricultureRepository>(
  (ref) => AgricultureRepository(
    cropDisease: ref.watch(cropDiseaseDetectionServiceProvider),
    cropRecommendation: ref.watch(cropRecommendationServiceProvider),
    cropYield: ref.watch(cropYieldPredictionServiceProvider),
    energyConsumption: ref.watch(energyConsumptionServiceProvider),
  ),
);

final weatherRepositoryProvider = Provider<WeatherRepository>(
  (ref) => WeatherRepository(
    drought: ref.watch(droughtRiskPredictionServiceProvider),
    flood: ref.watch(floodProbabilityPredictionServiceProvider),
    rainfall: ref.watch(rainfallIntensityPredictionServiceProvider),
    shortTerm: ref.watch(shortTermWeatherPredictionServiceProvider),
  ),
);

final energyRepositoryProvider = Provider<EnergyRepository>(
  (ref) => EnergyRepository(
    consumption: ref.watch(energyConsumptionServiceProvider),
    solar: ref.watch(solarPowerForecastServiceProvider),
  ),
);

// ViewModels
final cropRecommendationViewModelProvider =
    ChangeNotifierProvider<CropRecommendationViewModel>(
      (ref) => CropRecommendationViewModel(
        ref.watch(cropRecommendationServiceProvider),
      ),
    );
final diseaseDetectionViewModelProvider =
    ChangeNotifierProvider<DiseaseDetectionViewModel>(
      (ref) => DiseaseDetectionViewModel(
        ref.watch(cropDiseaseDetectionServiceProvider),
      ),
    );
final farmEnergyConsumptionViewModelProvider =
    ChangeNotifierProvider<FarmEnergyConsumptionViewModel>(
      (ref) => FarmEnergyConsumptionViewModel(
        service: ref.watch(energyConsumptionServiceProvider),
      ),
    );
final SolarPowerForcastViewModelProvider =
    ChangeNotifierProvider<EnergyMonitoringViewModel>(
      (ref) => EnergyMonitoringViewModel(
        service: ref.watch(solarPowerForecastServiceProvider),
      ),
    );

// Generated ViewModels
final fertilizerOptimizationViewModelProvider =
    ChangeNotifierProvider<FertilizerOptimizationViewModel>(
      (ref) => FertilizerOptimizationViewModel(
        ref.watch(fertilizerOptimizationServiceProvider),
      ),
    );
final fruitRipenessPredictionViewModelProvider =
    ChangeNotifierProvider<FruitRipenessPredictionViewModel>(
      (ref) => FruitRipenessPredictionViewModel(),
    );
final fruitTypePredictionViewModelProvider =
    ChangeNotifierProvider<FruitTypePredictionViewModel>(
      (ref) => FruitTypePredictionViewModel(),
    );
final irrigationManagementViewModelProvider =
    ChangeNotifierProvider<IrrigationManagementViewModel>(
      (ref) => IrrigationManagementViewModel(
        ref.watch(irrigationManagementServiceProvider),
      ),
    );
final fishDiseaseDetectionViewModelProvider =
    ChangeNotifierProvider<FishDiseaseDetectionViewModel>(
      (ref) => FishDiseaseDetectionViewModel(
        ref.watch(fishDiseaseDetectionServiceProvider),
      ),
    );
final fishStockEliminationViewModelProvider =
    ChangeNotifierProvider<FishStockEliminationViewModel>(
      (ref) => FishStockEliminationViewModel(
        ref.watch(fishStockEliminationServiceProvider),
      ),
    );
final shrimpStockEliminationViewModelProvider =
    ChangeNotifierProvider<ShrimpStockEliminationViewModel>(
      (ref) => ShrimpStockEliminationViewModel(
        ref.watch(shrimpStockEliminationServiceProvider),
      ),
    );
final fishGrowthPredictionViewModelProvider =
    ChangeNotifierProvider<FishGrowthPredictionViewModel>(
      (ref) => FishGrowthPredictionViewModel(),
    );
final fishTypeDetectionViewModelProvider =
    ChangeNotifierProvider<FishTypeDetectionViewModel>(
      (ref) => FishTypeDetectionViewModel(),
    );
final shrimpDiseaseDetectionViewModelProvider =
    ChangeNotifierProvider<ShrimpDiseaseDetectionViewModel>(
      (ref) => ShrimpDiseaseDetectionViewModel(
        ref.watch(shrimpDiseaseDetectionServiceProvider),
      ),
    );
final waterQualityPredictionViewModelProvider =
    ChangeNotifierProvider<WaterQualityPredictionViewModel>(
      (ref) => WaterQualityPredictionViewModel(),
    );
final droughtRiskPredictionViewModelProvider =
    ChangeNotifierProvider<DroughtRiskPredictionViewModel>(
      (ref) => DroughtRiskPredictionViewModel(),
    );
final floodProbabilityPredictionViewModelProvider =
    ChangeNotifierProvider<FloodProbabilityPredictionViewModel>(
      (ref) => FloodProbabilityPredictionViewModel(),
    );
final rainfallIntensityPredictionViewModelProvider =
    ChangeNotifierProvider<RainfallIntensityPredictionViewModel>(
      (ref) => RainfallIntensityPredictionViewModel(),
    );
final shortTermWeatherPredictionViewModelProvider =
    ChangeNotifierProvider<ShortTermWeatherPredictionViewModel>(
      (ref) => ShortTermWeatherPredictionViewModel(
        ref.watch(shortTermWeatherPredictionServiceProvider),
      ),
    );
final energyConsumptionViewModelProvider =
    ChangeNotifierProvider<EnergyConsumptionViewModel>(
      (ref) => EnergyConsumptionViewModel(),
    );
final solarPowerForecastViewModelProvider =
    ChangeNotifierProvider<SolarPowerForecastViewModel>(
      (ref) => SolarPowerForecastViewModel(),
    );

// Auth State
final authServiceProvider = Provider<AuthService>(
  (ref) => AuthService(ref.watch(apiClientProvider)),
);

final currentUserProvider = FutureProvider<CurrentUser>((ref) async {
  final authService = ref.watch(authServiceProvider);
  return authService.getCurrentUser();
});

final adminServiceProvider = Provider<AdminService>((ref) {
  return AdminService(ref.watch(apiClientProvider));
});

final tempSignupPasswordProvider = StateProvider<String?>((ref) => null);

final authStateProvider = StateNotifierProvider<AuthNotifier, AsyncValue<bool>>(
  (ref) {
    return AuthNotifier(ref.watch(authServiceProvider), ref);
  },
);

class AuthNotifier extends StateNotifier<AsyncValue<bool>> {
  final AuthService _authService;
  final Ref _ref;

  AuthNotifier(this._authService, this._ref) : super(const AsyncValue.data(false));

  Future<void> login(
    String email,
    String password, {
    bool rememberMe = false,
  }) async {
    state = const AsyncValue.loading();
    try {
      final hasBasicCreds = email.trim().isNotEmpty && password.isNotEmpty;
      if (!hasBasicCreds) {
        throw 'Please enter email and password';
      }

      await _authService.login(
        LoginRequest(
          email: email.trim(),
          password: password,
          rememberMe: rememberMe,
        ),
      );

      _ref.invalidate(currentUserProvider);
      state = const AsyncValue.data(true);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> logout() async {
    try {
      await _authService.logout();
    } catch (e) {
      // Ignore logout error locally
    }
    _ref.invalidate(currentUserProvider);
    state = const AsyncValue.data(false);
  }
}
