/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Auth.DTOs;
using Agromind_Core_API.Modules.Auth.Entities;

namespace Agromind_Core_API.Modules.Auth.Mappers;

/// <summary>
/// Extension methods providing mapping between Auth DTOs and entities
/// </summary>
public static class AuthMapper
{
    /// <summary>Maps RegisterDto → AppUser entity</summary>
    public static AppUser ToAppUser(this RegisterDto dto) => new()
    {
        FirstName = dto.FirstName,
        LastName = dto.LastName,
        UserName = dto.Email,
        Email = dto.Email,
        PhoneNumber = dto.PhoneNumber,
        CreatedDate = DateTime.UtcNow
    };

    /// <summary>Maps AppUser → AuthResponseDto (no tokens in body)</summary>
    public static AuthResponseDto ToAuthResponseDto(
        this AppUser user, DateTime expiresAt, string role, bool sessionsInvalidated = false) => new()
        {
            UserId = user.Id,
            Username = user.UserName ?? string.Empty,
            FirstName = user.FirstName,
            LastName = user.LastName,
            Email = user.Email ?? string.Empty,
            Token = null,          // always null — stored in HTTP-only cookie
            RefreshToken = null,          // always null — stored in HTTP-only cookie
            ExpiresAt = expiresAt,
            Role = role,
            SessionsInvalidated = sessionsInvalidated,
            LastLoginDate = user.LastLoginDate
        };

    /// <summary>Maps LoginDto → LoginWithDeviceDto enriched with device/IP context</summary>
    public static LoginWithDeviceDto ToLoginWithDeviceDto(
        this LoginDto dto,
        string? deviceInfo,
        string? ipAddress,
        bool invalidateOtherSessions = false) => new()
        {
            Email = dto.Email,
            Password = dto.Password,
            RememberMe = dto.RememberMe,
            DeviceInfo = deviceInfo,
            IpAddress = ipAddress,
            InvalidateOtherSessions = invalidateOtherSessions
        };
}
