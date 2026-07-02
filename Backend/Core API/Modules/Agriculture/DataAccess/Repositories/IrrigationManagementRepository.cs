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

public class IrrigationManagementRepository : IIrrigationManagementRepository
{
    private readonly AppDbContext _db;
    public IrrigationManagementRepository(AppDbContext db) => _db = db;

    public async Task AddAsync(IrrigationManagementPrediction prediction)
    {
        _db.Set<IrrigationManagementPrediction>().Add(prediction);
        await _db.SaveChangesAsync();
    }

    public async Task<IEnumerable<IrrigationManagementPrediction>> GetHistoryAsync(string userId, int page, int pageSize)
    {
        return await _db.Set<IrrigationManagementPrediction>()
            .Where(p => p.UserId == userId)
            .OrderByDescending(p => p.CreatedAt)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .ToListAsync();
    }

    public async Task<int> GetCountAsync(string userId)
    {
        return await _db.Set<IrrigationManagementPrediction>().CountAsync(p => p.UserId == userId);
    }
}
