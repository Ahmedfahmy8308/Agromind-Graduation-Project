/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Data;
using Agromind_Core_API.Modules.Energy.Entities;
using Agromind_Core_API.Modules.Energy.DataAccess.Repositories.Interfaces;
using Microsoft.EntityFrameworkCore;

namespace Agromind_Core_API.Modules.Energy.DataAccess.Repositories;

public class EnergyConsumptionRepository : IEnergyConsumptionRepository
{
    private readonly AppDbContext _db;
    public EnergyConsumptionRepository(AppDbContext db) => _db = db;

    public async Task AddAsync(EnergyConsumptionPrediction prediction)
    {
        _db.Set<EnergyConsumptionPrediction>().Add(prediction);
        await _db.SaveChangesAsync();
    }

    public async Task<IEnumerable<EnergyConsumptionPrediction>> GetHistoryAsync(string userId, int page, int pageSize)
    {
        return await _db.Set<EnergyConsumptionPrediction>()
            .Where(p => p.UserId == userId)
            .OrderByDescending(p => p.CreatedAt)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .ToListAsync();
    }

    public async Task<int> GetCountAsync(string userId)
    {
        return await _db.Set<EnergyConsumptionPrediction>().CountAsync(p => p.UserId == userId);
    }
}
