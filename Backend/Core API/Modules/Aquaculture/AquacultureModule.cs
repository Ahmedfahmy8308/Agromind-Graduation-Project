/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using Agromind_Core_API.Modules.Aquaculture.DataAccess.Repositories;
using Agromind_Core_API.Modules.Aquaculture.DataAccess.Repositories.Interfaces;
using Agromind_Core_API.Modules.Aquaculture.Services;
using Agromind_Core_API.Modules.Aquaculture.Services.Interfaces;

namespace Agromind_Core_API.Modules.Aquaculture;

public static class AquacultureModule
{
    public static IServiceCollection AddAquacultureModule(this IServiceCollection services)
    {
        services.AddScoped<IWaterQualityPredictionService, WaterQualityPredictionService>();
        services.AddScoped<IShrimpDiseaseDetectionService, ShrimpDiseaseDetectionService>();
        services.AddScoped<IFishTypeDetectionService, FishTypeDetectionService>();
        services.AddScoped<IFishGrowthPredictionService, FishGrowthPredictionService>();
        services.AddScoped<IFishDiseaseDetectionService, FishDiseaseDetectionService>();
        services.AddScoped<IFishStockEliminationService, FishStockEliminationService>();
        services.AddScoped<IShrimpStockEliminationService, ShrimpStockEliminationService>();

        services.AddScoped<IWaterQualityPredictionRepository, WaterQualityPredictionRepository>();
        services.AddScoped<IShrimpDiseaseDetectionRepository, ShrimpDiseaseDetectionRepository>();
        services.AddScoped<IFishTypeDetectionRepository, FishTypeDetectionRepository>();
        services.AddScoped<IFishGrowthPredictionRepository, FishGrowthPredictionRepository>();
        services.AddScoped<IFishDiseaseDetectionRepository, FishDiseaseDetectionRepository>();
        services.AddScoped<IFishStockEliminationRepository, FishStockEliminationRepository>();
        services.AddScoped<IShrimpStockEliminationRepository, ShrimpStockEliminationRepository>();

        return services;
    }
}
