/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Users.DTOs;

namespace Agromind_Core_API.Modules.Users.Services.Interfaces;

public interface IAdminUserService
{
    Task<AdminUserProfileDto?> GetProfileAsync(string userId);
    Task<bool> CreateAsync(string userId);
    Task<bool> UpdatePermissionsAsync(string userId, UpdateAdminUserPermissionsDto dto);
    Task<PagedResultDto<AdminUserProfileDto>> GetAllAsync(int pageNumber, int pageSize, string? searchTerm = null);
}
