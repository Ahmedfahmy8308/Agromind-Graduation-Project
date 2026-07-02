/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using Agromind_Core_API.Modules.Weather.DataAccess.Repositories;
using Agromind_Core_API.Modules.Weather.DataAccess.Repositories.Interfaces;
using Agromind_Core_API.Modules.Weather.Services;
using Agromind_Core_API.Modules.Weather.Services.Interfaces;

namespace Agromind_Core_API.Modules.Weather;

public static class WeatherModule
{
    public static IServiceCollection AddWeatherModule(this IServiceCollection services)
    {
        services.AddScoped<IShortTermWeatherPredictionService, ShortTermWeatherPredictionService>();
        services.AddScoped<IRainfallIntensityPredictionService, RainfallIntensityPredictionService>();
        services.AddScoped<IFloodProbabilityPredictionService, FloodProbabilityPredictionService>();
        services.AddScoped<IDroughtRiskPredictionService, DroughtRiskPredictionService>();

        services.AddScoped<IShortTermWeatherPredictionRepository, ShortTermWeatherPredictionRepository>();
        services.AddScoped<IRainfallIntensityPredictionRepository, RainfallIntensityPredictionRepository>();
        services.AddScoped<IFloodProbabilityPredictionRepository, FloodProbabilityPredictionRepository>();
        services.AddScoped<IDroughtRiskPredictionRepository, DroughtRiskPredictionRepository>();

        return services;
    }
}
