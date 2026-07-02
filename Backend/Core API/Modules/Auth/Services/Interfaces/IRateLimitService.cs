/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Auth.DTOs;

namespace Agromind_Core_API.Modules.Auth.Services.Interfaces;

public interface IRateLimitService
{
    Task<(bool IsAllowed, RateLimitInfoDto Info)> CheckLoginAttemptsAsync(string identifier);
    Task<(bool IsAllowed, RateLimitInfoDto Info)> CheckRegistrationAttemptsAsync(string ipAddress);
    Task<(bool IsAllowed, RateLimitInfoDto Info)> CheckPasswordResetAttemptsAsync(string identifier);
    Task<(bool IsAllowed, RateLimitInfoDto Info)> CheckEmailConfirmationAttemptsAsync(string identifier);
    Task<(bool IsAllowed, RateLimitInfoDto Info)> CheckRateLimitAsync(string identifier, string action);
    Task<bool> ResetRateLimitAsync(string identifier, string action);
    Task<TimeSpan> GetTimeUntilResetAsync(string identifier, string action);
}
