/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


namespace Agromind_Core_API.Modules.Auth.DTOs;

/// <summary>DTO for rate limiting information returned to clients</summary>
public class RateLimitInfoDto
{
    public string Key { get; set; } = string.Empty;
    public int AttemptsRemaining { get; set; }
    public TimeSpan TimeUntilReset { get; set; }
    public bool IsBlocked { get; set; }
}
