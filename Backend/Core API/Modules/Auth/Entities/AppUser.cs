/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Microsoft.AspNetCore.Identity;

namespace Agromind_Core_API.Modules.Auth.Entities;

/// <summary>
/// Extends ASP.NET Core Identity user with Agromind-specific fields
/// </summary>
public class AppUser : IdentityUser
{
    #region Basic User Information

    public required string FirstName { get; set; }
    public required string LastName { get; set; }
    public string FullName => $"{FirstName} {LastName}";
    public bool IsActive { get; set; } = true;
    public DateTime CreatedDate { get; set; } = DateTime.UtcNow;

    #endregion

    #region Authentication & Session Management

    public string? RefreshToken { get; set; }
    public DateTime RefreshTokenExpiryTime { get; set; }
    public DateTime? LastLoginDate { get; set; }
    public string? LastLoginIpAddress { get; set; }
    public string? DeviceInfo { get; set; }
    public bool IsActiveSession { get; set; } = false;
    public DateTime? SessionInvalidatedAt { get; set; }

    #endregion
}
