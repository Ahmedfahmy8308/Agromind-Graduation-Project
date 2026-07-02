/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Data;
using Agromind_Core_API.Modules.Weather.Entities;
using Agromind_Core_API.Modules.Weather.DataAccess.Repositories.Interfaces;
using Microsoft.EntityFrameworkCore;

namespace Agromind_Core_API.Modules.Weather.DataAccess.Repositories;

public class FloodProbabilityPredictionRepository : IFloodProbabilityPredictionRepository
{
    private readonly AppDbContext _db;
    public FloodProbabilityPredictionRepository(AppDbContext db) => _db = db;

    public async Task AddAsync(FloodProbabilityPredictionPrediction prediction)
    {
        _db.Set<FloodProbabilityPredictionPrediction>().Add(prediction);
        await _db.SaveChangesAsync();
    }

    public async Task<IEnumerable<FloodProbabilityPredictionPrediction>> GetHistoryAsync(string userId, int page, int pageSize)
    {
        return await _db.Set<FloodProbabilityPredictionPrediction>()
            .Where(p => p.UserId == userId)
            .OrderByDescending(p => p.CreatedAt)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .ToListAsync();
    }

    public async Task<int> GetCountAsync(string userId)
    {
        return await _db.Set<FloodProbabilityPredictionPrediction>().CountAsync(p => p.UserId == userId);
    }
}
