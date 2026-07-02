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

public class AdminUserService : IAdminUserService
{
    private readonly AppDbContext _db;
    private readonly UserManager<AppUser> _userManager;
    private readonly ILogger<AdminUserService> _logger;

    public AdminUserService(AppDbContext db, UserManager<AppUser> userManager, ILogger<AdminUserService> logger)
    {
        _db = db ?? throw new ArgumentNullException(nameof(db));
        _userManager = userManager ?? throw new ArgumentNullException(nameof(userManager));
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    public async Task<AdminUserProfileDto?> GetProfileAsync(string userId)
    {
        var user = await _userManager.FindByIdAsync(userId);
        if (user is null) return null;

        var adminUser = await _db.AdminUsers
            .AsNoTracking()
            .FirstOrDefaultAsync(au => au.AppUserId == userId);

        if (adminUser is null) return null;

        return MapToDto(user, adminUser);
    }

    public async Task<bool> CreateAsync(string userId)
    {
        var user = await _userManager.FindByIdAsync(userId);
        if (user is null) return false;

        var existing = await _db.AdminUsers.FirstOrDefaultAsync(au => au.AppUserId == userId);
        if (existing is not null) return true;

        var adminUser = new AdminUser
        {
            AppUserId = userId,
            CreatedDate = DateTime.UtcNow,
            UpdatedDate = DateTime.UtcNow
        };
        _db.AdminUsers.Add(adminUser);

        try
        {
            await _db.SaveChangesAsync();
            return true;
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error creating admin user {UserId}", userId);
            return false;
        }
    }

    public async Task<bool> UpdatePermissionsAsync(string userId, UpdateAdminUserPermissionsDto dto)
    {
        var adminUser = await _db.AdminUsers.FirstOrDefaultAsync(au => au.AppUserId == userId);
        if (adminUser is null) return false;

        if (dto.CanManageAquaculture.HasValue)
            adminUser.CanManageAquaculture = dto.CanManageAquaculture.Value;
        if (dto.CanViewAquacultureReports.HasValue)
            adminUser.CanViewAquacultureReports = dto.CanViewAquacultureReports.Value;
        if (dto.CanManageAgriculture.HasValue)
            adminUser.CanManageAgriculture = dto.CanManageAgriculture.Value;
        if (dto.CanViewAgricultureReports.HasValue)
            adminUser.CanViewAgricultureReports = dto.CanViewAgricultureReports.Value;
        if (dto.CanManageWeather.HasValue)
            adminUser.CanManageWeather = dto.CanManageWeather.Value;
        if (dto.CanViewWeatherReports.HasValue)
            adminUser.CanViewWeatherReports = dto.CanViewWeatherReports.Value;
        if (dto.CanManageEnergy.HasValue)
            adminUser.CanManageEnergy = dto.CanManageEnergy.Value;
        if (dto.CanViewEnergyReports.HasValue)
            adminUser.CanViewEnergyReports = dto.CanViewEnergyReports.Value;
        if (dto.CanManageUsers.HasValue)
            adminUser.CanManageUsers = dto.CanManageUsers.Value;
        if (dto.CanViewSystemLogs.HasValue)
            adminUser.CanViewSystemLogs = dto.CanViewSystemLogs.Value;

        adminUser.UpdatedDate = DateTime.UtcNow;

        try
        {
            await _db.SaveChangesAsync();
            return true;
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error updating admin permissions {UserId}", userId);
            return false;
        }
    }

    public async Task<PagedResultDto<AdminUserProfileDto>> GetAllAsync(int pageNumber, int pageSize, string? searchTerm = null)
    {
        var query = _db.AdminUsers
            .AsNoTracking()
            .Join(_db.Users, au => au.AppUserId, u => u.Id, (au, u) => new { au, u });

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
            .OrderBy(x => x.au.CreatedDate)
            .Skip((pageNumber - 1) * pageSize)
            .Take(pageSize)
            .Select(x => MapToDto(x.u, x.au))
            .ToListAsync();

        return new PagedResultDto<AdminUserProfileDto>
        {
            Items = items,
            PageNumber = pageNumber,
            PageSize = pageSize,
            TotalCount = totalCount
        };
    }

    private static AdminUserProfileDto MapToDto(AppUser user, AdminUser adminUser)
    {
        return new AdminUserProfileDto
        {
            Id = adminUser.Id,
            UserId = user.Id,
            FirstName = user.FirstName,
            LastName = user.LastName,
            Email = user.Email ?? string.Empty,
            PhoneNumber = user.PhoneNumber,
            CanManageAquaculture = adminUser.CanManageAquaculture,
            CanViewAquacultureReports = adminUser.CanViewAquacultureReports,
            CanManageAgriculture = adminUser.CanManageAgriculture,
            CanViewAgricultureReports = adminUser.CanViewAgricultureReports,
            CanManageWeather = adminUser.CanManageWeather,
            CanViewWeatherReports = adminUser.CanViewWeatherReports,
            CanManageEnergy = adminUser.CanManageEnergy,
            CanViewEnergyReports = adminUser.CanViewEnergyReports,
            CanManageUsers = adminUser.CanManageUsers,
            CanViewSystemLogs = adminUser.CanViewSystemLogs,
            CreatedDate = adminUser.CreatedDate
        };
    }
}
