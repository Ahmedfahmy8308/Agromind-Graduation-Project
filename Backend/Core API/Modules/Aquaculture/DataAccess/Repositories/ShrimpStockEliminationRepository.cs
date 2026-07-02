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

public class ShrimpStockEliminationRepository : IShrimpStockEliminationRepository
{
    private readonly AppDbContext _context;

    public ShrimpStockEliminationRepository(AppDbContext context)
    {
        _context = context;
    }

    public async Task<ShrimpStockEliminationPrediction> AddAsync(ShrimpStockEliminationPrediction prediction)
    {
        _context.ShrimpStockEliminationPredictions.Add(prediction);
        await _context.SaveChangesAsync();
        return prediction;
    }

    public async Task<ShrimpStockEliminationPrediction?> GetByIdAsync(int id)
    {
        return await _context.ShrimpStockEliminationPredictions.FindAsync(id);
    }

    public async Task<(IEnumerable<ShrimpStockEliminationPrediction> Items, int TotalCount)> GetByUserIdAsync(string userId, int page, int pageSize)
    {
        var query = _context.ShrimpStockEliminationPredictions.Where(p => p.UserId == userId);
        var totalCount = await query.CountAsync();
        var items = await query.OrderByDescending(p => p.CreatedAt)
                               .Skip((page - 1) * pageSize)
                               .Take(pageSize)
                               .ToListAsync();
                               
        return (items, totalCount);
    }

    public async Task UpdateAsync(ShrimpStockEliminationPrediction prediction)
    {
        _context.ShrimpStockEliminationPredictions.Update(prediction);
        await _context.SaveChangesAsync();
    }
}
