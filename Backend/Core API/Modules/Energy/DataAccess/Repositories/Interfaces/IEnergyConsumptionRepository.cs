/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Modules.Energy.Entities;
namespace Agromind_Core_API.Modules.Energy.DataAccess.Repositories.Interfaces;

public interface IEnergyConsumptionRepository
{
    Task AddAsync(EnergyConsumptionPrediction prediction);
    Task<IEnumerable<EnergyConsumptionPrediction>> GetHistoryAsync(string userId, int page, int pageSize);
    Task<int> GetCountAsync(string userId);
}
