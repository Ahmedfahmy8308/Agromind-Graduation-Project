/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using Agromind_Core_API.Modules.Energy.DataAccess.Repositories;
using Agromind_Core_API.Modules.Energy.DataAccess.Repositories.Interfaces;
using Agromind_Core_API.Modules.Energy.Services;
using Agromind_Core_API.Modules.Energy.Services.Interfaces;

namespace Agromind_Core_API.Modules.Energy;

public static class EnergyModule
{
    public static IServiceCollection AddEnergyModule(this IServiceCollection services)
    {
        services.AddScoped<ISolarPowerForecastService, SolarPowerForecastService>();
        services.AddScoped<IEnergyConsumptionService, EnergyConsumptionService>();

        services.AddScoped<ISolarPowerForecastRepository, SolarPowerForecastRepository>();
        services.AddScoped<IEnergyConsumptionRepository, EnergyConsumptionRepository>();

        return services;
    }
}
