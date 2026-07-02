/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Modules.Agriculture.Entities;
namespace Agromind_Core_API.Modules.Agriculture.DataAccess.Repositories.Interfaces;

public interface IIrrigationManagementRepository
{
    Task AddAsync(IrrigationManagementPrediction prediction);
    Task<IEnumerable<IrrigationManagementPrediction>> GetHistoryAsync(string userId, int page, int pageSize);
    Task<int> GetCountAsync(string userId);
}
