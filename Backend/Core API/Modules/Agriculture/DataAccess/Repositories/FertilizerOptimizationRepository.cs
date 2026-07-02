/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Data;
using Agromind_Core_API.Modules.Agriculture.Entities;
using Agromind_Core_API.Modules.Agriculture.DataAccess.Repositories.Interfaces;
using Microsoft.EntityFrameworkCore;

namespace Agromind_Core_API.Modules.Agriculture.DataAccess.Repositories;

public class FertilizerOptimizationRepository : IFertilizerOptimizationRepository
{
    private readonly AppDbContext _db;
    public FertilizerOptimizationRepository(AppDbContext db) => _db = db;

    public async Task AddAsync(FertilizerOptimizationPrediction prediction)
    {
        _db.Set<FertilizerOptimizationPrediction>().Add(prediction);
        await _db.SaveChangesAsync();
    }

    public async Task<IEnumerable<FertilizerOptimizationPrediction>> GetHistoryAsync(string userId, int page, int pageSize)
    {
        return await _db.Set<FertilizerOptimizationPrediction>()
            .Where(p => p.UserId == userId)
            .OrderByDescending(p => p.CreatedAt)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .ToListAsync();
    }

    public async Task<int> GetCountAsync(string userId)
    {
        return await _db.Set<FertilizerOptimizationPrediction>().CountAsync(p => p.UserId == userId);
    }
}
