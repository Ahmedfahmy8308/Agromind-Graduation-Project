/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using Agromind_Core_API.Modules.Aquaculture.Entities;

namespace Agromind_Core_API.Modules.Aquaculture.DataAccess.Repositories.Interfaces;

public interface IShrimpStockEliminationRepository
{
    Task<ShrimpStockEliminationPrediction> AddAsync(ShrimpStockEliminationPrediction prediction);
    Task<ShrimpStockEliminationPrediction?> GetByIdAsync(int id);
    Task<(IEnumerable<ShrimpStockEliminationPrediction> Items, int TotalCount)> GetByUserIdAsync(string userId, int page, int pageSize);
    Task UpdateAsync(ShrimpStockEliminationPrediction prediction);
}
