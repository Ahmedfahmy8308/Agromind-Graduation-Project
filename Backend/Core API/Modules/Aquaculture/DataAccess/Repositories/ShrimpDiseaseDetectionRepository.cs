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

public class ShrimpDiseaseDetectionRepository : IShrimpDiseaseDetectionRepository
{
    private readonly AppDbContext _db;
    public ShrimpDiseaseDetectionRepository(AppDbContext db) => _db = db;

    public async Task AddAsync(ShrimpDiseaseDetectionPrediction prediction)
    {
        _db.Set<ShrimpDiseaseDetectionPrediction>().Add(prediction);
        await _db.SaveChangesAsync();
    }

    public async Task<IEnumerable<ShrimpDiseaseDetectionPrediction>> GetHistoryAsync(string userId, int page, int pageSize)
    {
        return await _db.Set<ShrimpDiseaseDetectionPrediction>()
            .Where(p => p.UserId == userId)
            .OrderByDescending(p => p.CreatedAt)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .ToListAsync();
    }

    public async Task<int> GetCountAsync(string userId)
    {
        return await _db.Set<ShrimpDiseaseDetectionPrediction>().CountAsync(p => p.UserId == userId);
    }
}
