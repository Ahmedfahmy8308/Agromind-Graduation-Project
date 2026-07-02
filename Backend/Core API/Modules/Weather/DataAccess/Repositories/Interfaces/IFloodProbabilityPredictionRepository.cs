/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Modules.Weather.Entities;
namespace Agromind_Core_API.Modules.Weather.DataAccess.Repositories.Interfaces;

public interface IFloodProbabilityPredictionRepository
{
    Task AddAsync(FloodProbabilityPredictionPrediction prediction);
    Task<IEnumerable<FloodProbabilityPredictionPrediction>> GetHistoryAsync(string userId, int page, int pageSize);
    Task<int> GetCountAsync(string userId);
}
