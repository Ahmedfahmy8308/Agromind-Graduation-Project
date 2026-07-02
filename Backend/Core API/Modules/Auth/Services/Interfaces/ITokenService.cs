/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Auth.DTOs;
using Agromind_Core_API.Modules.Auth.Entities;

namespace Agromind_Core_API.Modules.Auth.Services.Interfaces;

public interface ITokenService
{
    Task<string> CreateAccessTokenAsync(AppUser user, Guid sessionId);
    Task<(string? AccessToken, string? RefreshToken, UserSession? Session)> RefreshTokenAsync(string refreshToken, string ipAddress);
    Task<UserSession?> ValidateRefreshTokenAsync(string refreshToken);
}
