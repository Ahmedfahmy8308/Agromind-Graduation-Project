/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


namespace Agromind_Core_API.Modules.Auth.DTOs;

/// <summary>Represents metadata about a single active user session</summary>
public class SessionInfoDto
{
    public Guid SessionId { get; set; }
    public string? IpAddress { get; set; }
    public string? Location { get; set; }
    public string? DeviceName { get; set; }
    public string? Browser { get; set; }
    public string? OperatingSystem { get; set; }
    public DateTime CreatedAt { get; set; }
    public DateTime LastUsedAt { get; set; }

    /// <summary>True when this entry represents the caller's current session</summary>
    public bool IsCurrent { get; set; }
    public bool IsActive { get; set; }
}

/// <summary>Paginated response for listing user sessions</summary>
public class UserSessionsResponseDto
{
    public List<SessionInfoDto> Sessions { get; set; } = new();
    public int TotalActiveSessions { get; set; }
    public Guid CurrentSessionId { get; set; }
}

/// <summary>Request body for revoking a specific session</summary>
public class RevokeSessionDto
{
    public Guid SessionId { get; set; }
    public string? Reason { get; set; }
}

/// <summary>Response after a session revocation operation</summary>
public class SessionRevocationResponseDto
{
    public bool Success { get; set; }
    public Guid SessionId { get; set; }
    public string Message { get; set; } = string.Empty;
    public int RevokedSessionsCount { get; set; }
}

/// <summary>DTO for creating a session record during login</summary>
public class CreateSessionDto
{
    public string UserId { get; set; } = string.Empty;
    public string RefreshToken { get; set; } = string.Empty;
    public string? IpAddress { get; set; }
    public string? UserAgent { get; set; }
    public string? Location { get; set; }
    public DateTime ExpiresAt { get; set; }
}

/// <summary>DTO for session invalidation response</summary>
public class SessionInvalidationDto
{
    public bool SessionsInvalidated { get; set; }
    public string Message { get; set; } = string.Empty;
    public DateTime InvalidatedAt { get; set; }
    public int InvalidatedSessionsCount { get; set; }
}
