/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using Agromind_Core_API.Modules.Users.DTOs;

namespace Agromind_Core_API.Modules.Users.Services.Interfaces;

public interface IUserManagementService
{
    Task<UserProfileDto?> GetCurrentUserAsync(string userId);
    Task<bool> UpdateCurrentUserAsync(string userId, UpdateUserProfileDto dto);
    Task<UserProfileDto?> GetUserByIdAsync(string userId);
    Task<PagedResultDto<UserSummaryDto>> GetUsersAsync(int pageNumber, int pageSize, string? searchTerm = null, string? role = null);
    Task<bool> UpdateUserRoleAsync(string userId, string role);
}