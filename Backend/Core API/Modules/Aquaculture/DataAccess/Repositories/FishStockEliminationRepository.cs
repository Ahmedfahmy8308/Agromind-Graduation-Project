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

public class FishStockEliminationRepository : IFishStockEliminationRepository
{
    private readonly AppDbContext _context;

    public FishStockEliminationRepository(AppDbContext context)
    {
        _context = context;
    }

    public async Task<FishStockEliminationPrediction> AddAsync(FishStockEliminationPrediction prediction)
    {
        _context.FishStockEliminationPredictions.Add(prediction);
        await _context.SaveChangesAsync();
        return prediction;
    }

    public async Task<FishStockEliminationPrediction?> GetByIdAsync(int id)
    {
        return await _context.FishStockEliminationPredictions.FindAsync(id);
    }

    public async Task<(IEnumerable<FishStockEliminationPrediction> Items, int TotalCount)> GetByUserIdAsync(string userId, int page, int pageSize)
    {
        var query = _context.FishStockEliminationPredictions.Where(p => p.UserId == userId);
        var totalCount = await query.CountAsync();
        var items = await query.OrderByDescending(p => p.CreatedAt)
                               .Skip((page - 1) * pageSize)
                               .Take(pageSize)
                               .ToListAsync();
                               
        return (items, totalCount);
    }

    public async Task UpdateAsync(FishStockEliminationPrediction prediction)
    {
        _context.FishStockEliminationPredictions.Update(prediction);
        await _context.SaveChangesAsync();
    }
}
