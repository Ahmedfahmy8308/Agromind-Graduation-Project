/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Modules.Aquaculture.Entities;
namespace Agromind_Core_API.Modules.Aquaculture.DataAccess.Repositories.Interfaces;

public interface IFishDiseaseDetectionRepository
{
    Task AddAsync(FishDiseaseDetectionPrediction prediction);
    Task<IEnumerable<FishDiseaseDetectionPrediction>> GetHistoryAsync(string userId, int page, int pageSize);
    Task<int> GetCountAsync(string userId);
}
