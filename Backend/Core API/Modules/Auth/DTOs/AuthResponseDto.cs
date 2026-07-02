/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


namespace Agromind_Core_API.Modules.Auth.DTOs;

public class AuthResponseDto
{
    public string UserId { get; set; } = string.Empty;
    public string Username { get; set; } = string.Empty;
    public string FirstName { get; set; } = string.Empty;
    public string LastName { get; set; } = string.Empty;
    public string Email { get; set; } = string.Empty;

    /// <summary>Always null in response body — token is set in HTTP-only cookie</summary>
    public string? Token { get; set; }

    /// <summary>Always null in response body — token is set in HTTP-only cookie</summary>
    public string? RefreshToken { get; set; }

    public DateTime ExpiresAt { get; set; }
    public string Role { get; set; } = string.Empty;
    public bool SessionsInvalidated { get; set; } = false;
    public DateTime? LastLoginDate { get; set; }
    public Guid SessionId { get; set; }
    public int ActiveSessionsCount { get; set; }
    public bool IsNewSession { get; set; }
    public string? CurrentDeviceName { get; set; }
    public string? CurrentLocation { get; set; }
}
