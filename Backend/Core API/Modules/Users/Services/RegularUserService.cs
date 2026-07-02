/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Data;
using Agromind_Core_API.Modules.Auth.Entities;
using Agromind_Core_API.Modules.Users.DTOs;
using Agromind_Core_API.Modules.Users.Entities;
using Agromind_Core_API.Modules.Users.Services.Interfaces;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;

namespace Agromind_Core_API.Modules.Users.Services;

public class RegularUserService : IRegularUserService
{
    private readonly AppDbContext _db;
    private readonly UserManager<AppUser> _userManager;
    private readonly ILogger<RegularUserService> _logger;

    public RegularUserService(AppDbContext db, UserManager<AppUser> userManager, ILogger<RegularUserService> logger)
    {
        _db = db ?? throw new ArgumentNullException(nameof(db));
        _userManager = userManager ?? throw new ArgumentNullException(nameof(userManager));
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    public async Task<RegularUserProfileDto?> GetProfileAsync(string userId)
    {
        var user = await _userManager.FindByIdAsync(userId);
        if (user is null) return null;

        var regularUser = await _db.RegularUsers
            .AsNoTracking()
            .FirstOrDefaultAsync(ru => ru.AppUserId == userId);

        return MapToDto(user, regularUser);
    }

    public async Task<bool> CreateOrUpdateAsync(string userId, string firstName, string lastName, string email, string? phoneNumber = null)
    {
        var user = await _userManager.FindByIdAsync(userId);
        if (user is null) return false;

        var existing = await _db.RegularUsers.FirstOrDefaultAsync(ru => ru.AppUserId == userId);

        if (existing is null)
        {
            var regularUser = new RegularUser
            {
                AppUserId = userId,
                CreatedDate = DateTime.UtcNow,
                UpdatedDate = DateTime.UtcNow
            };
            _db.RegularUsers.Add(regularUser);
        }
        else
        {
            existing.UpdatedDate = DateTime.UtcNow;
        }

        try
        {
            await _db.SaveChangesAsync();
            return true;
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error creating/updating regular user {UserId}", userId);
            return false;
        }
    }

    public async Task<bool> UpdateProfileAsync(string userId, UpdateRegularUserProfileDto dto)
    {
        var user = await _userManager.FindByIdAsync(userId);
        if (user is null) return false;

        if (!string.IsNullOrWhiteSpace(dto.FirstName))
            user.FirstName = dto.FirstName.Trim();
        if (!string.IsNullOrWhiteSpace(dto.LastName))
            user.LastName = dto.LastName.Trim();
        if (!string.IsNullOrWhiteSpace(dto.PhoneNumber))
            user.PhoneNumber = dto.PhoneNumber.Trim();

        var userUpdateResult = await _userManager.UpdateAsync(user);
        if (!userUpdateResult.Succeeded) return false;

        var regularUser = await _db.RegularUsers.FirstOrDefaultAsync(ru => ru.AppUserId == userId);
        if (regularUser is not null)
        {
            if (!string.IsNullOrWhiteSpace(dto.Organization))
                regularUser.Organization = dto.Organization.Trim();
            if (!string.IsNullOrWhiteSpace(dto.Bio))
                regularUser.Bio = dto.Bio.Trim();
            regularUser.UpdatedDate = DateTime.UtcNow;
        }

        try
        {
            await _db.SaveChangesAsync();
            return true;
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error updating regular user profile {UserId}", userId);
            return false;
        }
    }

    public async Task<PagedResultDto<RegularUserProfileDto>> GetAllAsync(int pageNumber, int pageSize, string? searchTerm = null)
    {
        var query = _db.RegularUsers
            .AsNoTracking()
            .Join(_db.Users, ru => ru.AppUserId, u => u.Id, (ru, u) => new { ru, u });

        if (!string.IsNullOrWhiteSpace(searchTerm))
        {
            var normalized = searchTerm.Trim().ToLower();
            query = query.Where(x =>
                x.u.FirstName.ToLower().Contains(normalized) ||
                x.u.LastName.ToLower().Contains(normalized) ||
                x.u.Email!.ToLower().Contains(normalized));
        }

        var totalCount = await query.CountAsync();
        var items = await query
            .OrderBy(x => x.ru.CreatedDate)
            .Skip((pageNumber - 1) * pageSize)
            .Take(pageSize)
            .Select(x => MapToDto(x.u, x.ru))
            .ToListAsync();

        return new PagedResultDto<RegularUserProfileDto>
        {
            Items = items,
            PageNumber = pageNumber,
            PageSize = pageSize,
            TotalCount = totalCount
        };
    }

    private static RegularUserProfileDto MapToDto(AppUser user, RegularUser? regularUser)
    {
        return new RegularUserProfileDto
        {
            Id = regularUser?.Id ?? 0,
            UserId = user.Id,
            FirstName = user.FirstName,
            LastName = user.LastName,
            Email = user.Email ?? string.Empty,
            PhoneNumber = user.PhoneNumber,
            Organization = regularUser?.Organization,
            Bio = regularUser?.Bio,
            ProfileImageUrl = regularUser?.ProfileImageUrl,
            IsVerified = regularUser?.IsVerified ?? false,
            CreatedDate = regularUser?.CreatedDate ?? DateTime.UtcNow
        };
    }
}
