/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


namespace Agromind_Core_API.Modules.Auth.Entities;

/// <summary>
/// Represents a user session for multi-device login support
/// </summary>
public class UserSession
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public string UserId { get; set; } = string.Empty;
    public string RefreshTokenHash { get; set; } = string.Empty;
    public string? IpAddress { get; set; }
    public string? UserAgent { get; set; }
    public string? DeviceName { get; set; }
    public string? Browser { get; set; }
    public string? OperatingSystem { get; set; }
    public string? Location { get; set; }

    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime LastUsedAt { get; set; } = DateTime.UtcNow;
    public DateTime ExpiresAt { get; set; }
    public bool IsActive { get; set; } = true;
    public DateTime? RevokedAt { get; set; }
    public string? RevokedBy { get; set; }
    public string? RevocationReason { get; set; }
    public virtual AppUser User { get; set; } = null!;

    /// <summary>Marks this session as revoked</summary>
    public void Revoke(string revokedBy, string? reason = null)
    {
        IsActive = false;
        RevokedAt = DateTime.UtcNow;
        RevokedBy = revokedBy;
        RevocationReason = reason;
    }

    /// <summary>Updates the last used timestamp</summary>
    public void UpdateLastUsed() => LastUsedAt = DateTime.UtcNow;

    /// <summary>Checks if the session is expired</summary>
    public bool IsExpired => ExpiresAt <= DateTime.UtcNow;

    /// <summary>Checks if the session is valid (active and not expired)</summary>
    public bool IsValid => IsActive && !IsExpired;
}
