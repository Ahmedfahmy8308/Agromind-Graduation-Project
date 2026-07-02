/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using Agromind_Core_API.Modules.Auth.Entities;
using Agromind_Core_API.Modules.Users.DTOs;
using Agromind_Core_API.Modules.Users.Services.Interfaces;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;

namespace Agromind_Core_API.Modules.Users.Services;

public class UserManagementService : IUserManagementService
{
    private static readonly string[] AllowedRoles = ["User", "Admin"];

    private readonly UserManager<AppUser> _userManager;
    private readonly ILogger<UserManagementService> _logger;

    public UserManagementService(UserManager<AppUser> userManager, ILogger<UserManagementService> logger)
    {
        _userManager = userManager ?? throw new ArgumentNullException(nameof(userManager));
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    public async Task<UserProfileDto?> GetCurrentUserAsync(string userId)
    {
        var user = await _userManager.FindByIdAsync(userId);
        return user is null ? null : await MapProfileAsync(user);
    }

    public async Task<bool> UpdateCurrentUserAsync(string userId, UpdateUserProfileDto dto)
    {
        var user = await _userManager.FindByIdAsync(userId);
        if (user is null)
        {
            return false;
        }

        if (dto.FirstName is not null)
        {
            user.FirstName = dto.FirstName.Trim();
        }

        if (dto.LastName is not null)
        {
            user.LastName = dto.LastName.Trim();
        }

        if (dto.PhoneNumber is not null)
        {
            user.PhoneNumber = dto.PhoneNumber.Trim();
        }

        var result = await _userManager.UpdateAsync(user);
        if (!result.Succeeded)
        {
            _logger.LogWarning("Failed to update user {UserId}: {Errors}", userId,
                string.Join(", ", result.Errors.Select(error => error.Description)));
        }

        return result.Succeeded;
    }

    public async Task<UserProfileDto?> GetUserByIdAsync(string userId)
    {
        var user = await _userManager.FindByIdAsync(userId);
        return user is null ? null : await MapProfileAsync(user);
    }

    public async Task<PagedResultDto<UserSummaryDto>> GetUsersAsync(int pageNumber, int pageSize, string? searchTerm = null, string? role = null)
    {
        var normalizedSearch = searchTerm?.Trim().ToLower();
        var query = _userManager.Users.AsNoTracking();

        if (!string.IsNullOrWhiteSpace(normalizedSearch))
        {
            query = query.Where(user =>
                (user.FirstName != null && user.FirstName.ToLower().Contains(normalizedSearch)) ||
                (user.LastName != null && user.LastName.ToLower().Contains(normalizedSearch)) ||
                (user.Email != null && user.Email.ToLower().Contains(normalizedSearch)) ||
                (user.PhoneNumber != null && user.PhoneNumber.ToLower().Contains(normalizedSearch)));
        }

        var users = await query
            .OrderBy(user => user.CreatedDate)
            .ToListAsync();

        var summaries = new List<UserSummaryDto>(users.Count);
        foreach (var user in users)
        {
            var roles = await _userManager.GetRolesAsync(user);
            if (!string.IsNullOrWhiteSpace(role) && !roles.Any(existingRole => string.Equals(existingRole, role, StringComparison.OrdinalIgnoreCase)))
            {
                continue;
            }

            summaries.Add(new UserSummaryDto
            {
                Id = user.Id,
                UserName = user.UserName ?? string.Empty,
                FirstName = user.FirstName,
                LastName = user.LastName,
                FullName = user.FullName,
                Email = user.Email ?? string.Empty,
                PhoneNumber = user.PhoneNumber,
                Role = roles.FirstOrDefault() ?? "User",
                IsActive = user.IsActive,
                CreatedDate = user.CreatedDate
            });
        }

        var totalCount = summaries.Count;
        var pageItems = summaries
            .Skip((pageNumber - 1) * pageSize)
            .Take(pageSize)
            .ToList();

        return new PagedResultDto<UserSummaryDto>
        {
            Items = pageItems,
            PageNumber = pageNumber,
            PageSize = pageSize,
            TotalCount = totalCount
        };
    }

    public async Task<bool> UpdateUserRoleAsync(string userId, string role)
    {
        if (!AllowedRoles.Contains(role, StringComparer.OrdinalIgnoreCase))
        {
            return false;
        }

        var user = await _userManager.FindByIdAsync(userId);
        if (user is null)
        {
            return false;
        }

        var currentRoles = await _userManager.GetRolesAsync(user);
        var rolesToRemove = currentRoles.Where(existingRole => AllowedRoles.Contains(existingRole, StringComparer.OrdinalIgnoreCase)).ToList();

        if (rolesToRemove.Count > 0)
        {
            var removeResult = await _userManager.RemoveFromRolesAsync(user, rolesToRemove);
            if (!removeResult.Succeeded)
            {
                return false;
            }
        }

        var addResult = await _userManager.AddToRoleAsync(user, role);
        return addResult.Succeeded;
    }

    private async Task<UserProfileDto> MapProfileAsync(AppUser user)
    {
        var roles = await _userManager.GetRolesAsync(user);
        return new UserProfileDto
        {
            Id = user.Id,
            UserName = user.UserName ?? string.Empty,
            FirstName = user.FirstName,
            LastName = user.LastName,
            FullName = user.FullName,
            Email = user.Email ?? string.Empty,
            PhoneNumber = user.PhoneNumber,
            Roles = roles.ToArray(),
            IsActive = user.IsActive,
            CreatedDate = user.CreatedDate
        };
    }
}