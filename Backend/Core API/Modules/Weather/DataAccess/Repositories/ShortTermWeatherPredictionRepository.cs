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

public class ShortTermWeatherPredictionRepository : IShortTermWeatherPredictionRepository
{
    private readonly AppDbContext _db;
    public ShortTermWeatherPredictionRepository(AppDbContext db) => _db = db;

    public async Task AddAsync(ShortTermWeatherPredictionPrediction prediction)
    {
        _db.Set<ShortTermWeatherPredictionPrediction>().Add(prediction);
        await _db.SaveChangesAsync();
    }

    public async Task<IEnumerable<ShortTermWeatherPredictionPrediction>> GetHistoryAsync(string userId, int page, int pageSize)
    {
        return await _db.Set<ShortTermWeatherPredictionPrediction>()
            .Where(p => p.UserId == userId)
            .OrderByDescending(p => p.CreatedAt)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .ToListAsync();
    }

    public async Task<int> GetCountAsync(string userId)
    {
        return await _db.Set<ShortTermWeatherPredictionPrediction>().CountAsync(p => p.UserId == userId);
    }
}
