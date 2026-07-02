/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Users.DTOs;

namespace Agromind_Core_API.Modules.Users.Services.Interfaces;

public interface IRegularUserService
{
    Task<RegularUserProfileDto?> GetProfileAsync(string userId);
    Task<bool> CreateOrUpdateAsync(string userId, string firstName, string lastName, string email, string? phoneNumber = null);
    Task<bool> UpdateProfileAsync(string userId, UpdateRegularUserProfileDto dto);
    Task<PagedResultDto<RegularUserProfileDto>> GetAllAsync(int pageNumber, int pageSize, string? searchTerm = null);
}
