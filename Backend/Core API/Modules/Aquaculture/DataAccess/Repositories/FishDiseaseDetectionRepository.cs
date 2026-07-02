/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Data;
using Agromind_Core_API.Modules.Aquaculture.Entities;
using Agromind_Core_API.Modules.Aquaculture.DataAccess.Repositories.Interfaces;
using Microsoft.EntityFrameworkCore;

namespace Agromind_Core_API.Modules.Aquaculture.DataAccess.Repositories;

public class FishDiseaseDetectionRepository : IFishDiseaseDetectionRepository
{
    private readonly AppDbContext _db;
    public FishDiseaseDetectionRepository(AppDbContext db) => _db = db;

    public async Task AddAsync(FishDiseaseDetectionPrediction prediction)
    {
        _db.Set<FishDiseaseDetectionPrediction>().Add(prediction);
        await _db.SaveChangesAsync();
    }

    public async Task<IEnumerable<FishDiseaseDetectionPrediction>> GetHistoryAsync(string userId, int page, int pageSize)
    {
        return await _db.Set<FishDiseaseDetectionPrediction>()
            .Where(p => p.UserId == userId)
            .OrderByDescending(p => p.CreatedAt)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .ToListAsync();
    }

    public async Task<int> GetCountAsync(string userId)
    {
        return await _db.Set<FishDiseaseDetectionPrediction>().CountAsync(p => p.UserId == userId);
    }
}
