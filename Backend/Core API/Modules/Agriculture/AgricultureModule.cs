/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using Agromind_Core_API.Modules.Agriculture.DataAccess.Repositories;
using Agromind_Core_API.Modules.Agriculture.DataAccess.Repositories.Interfaces;
using Agromind_Core_API.Modules.Agriculture.Services;
using Agromind_Core_API.Modules.Agriculture.Services.Interfaces;

namespace Agromind_Core_API.Modules.Agriculture;

public static class AgricultureModule
{
    public static IServiceCollection AddAgricultureModule(this IServiceCollection services)
    {
        services.AddScoped<IIrrigationManagementService, IrrigationManagementService>();
        services.AddScoped<IFruitTypePredictionService, FruitTypePredictionService>();
        services.AddScoped<IFruitRipenessPredictionService, FruitRipenessPredictionService>();
        services.AddScoped<IFertilizerOptimizationService, FertilizerOptimizationService>();
        services.AddScoped<ICropYieldPredictionService, CropYieldPredictionService>();
        services.AddScoped<ICropRecommendationService, CropRecommendationService>();
        services.AddScoped<ICropDiseaseDetectionService, CropDiseaseDetectionService>();

        services.AddScoped<IIrrigationManagementRepository, IrrigationManagementRepository>();
        services.AddScoped<IFruitTypePredictionRepository, FruitTypePredictionRepository>();
        services.AddScoped<IFruitRipenessPredictionRepository, FruitRipenessPredictionRepository>();
        services.AddScoped<IFertilizerOptimizationRepository, FertilizerOptimizationRepository>();
        services.AddScoped<ICropYieldPredictionRepository, CropYieldPredictionRepository>();
        services.AddScoped<ICropRecommendationRepository, CropRecommendationRepository>();
        services.AddScoped<ICropDiseaseDetectionRepository, CropDiseaseDetectionRepository>();

        return services;
    }
}
