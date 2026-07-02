/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Auth.DTOs;
using Agromind_Core_API.Modules.Auth.Entities;

namespace Agromind_Core_API.Modules.Auth.Services.Interfaces;

public interface IMultiSessionService
{
    Task<UserSession> CreateSessionAsync(string userId, string refreshToken, string? userAgent, string? ipAddress, string? location = null);
    Task<(UserSession Session, string RefreshToken)> CreateSessionAsync(
        string userId,
        string? ipAddress,
        string? userAgent,
        string? location = null,
        TimeSpan? refreshTokenLifetime = null);
    Task<UserSession> CreateSessionAsync(CreateSessionDto createSessionDto);
    Task<(UserSession? Session, string? NewRefreshToken)> RefreshSessionAsync(string refreshToken, string? ipAddress = null);
    Task<bool> ValidateSessionAsync(Guid sessionId);
    Task<bool> InvalidateSessionAsync(Guid sessionId);
    Task<(bool Success, string Message, int Count)> InvalidateAllUserSessionsAsync(string userId);
    Task<UserSessionsResponseDto> GetUserSessionsAsync(string userId, int page = 1, int pageSize = 10);
    Task<UserSessionsResponseDto> GetUserSessionsAsync(string userId, Guid? currentSessionId);
    Task<int> CleanupExpiredSessionsAsync();
    Task<bool> IsSessionValidAsync(Guid sessionId, string userId);
    Task UpdateLastAccessedAsync(Guid sessionId);
    Task<(bool Success, string Message, int RevokedSessionsCount)> RevokeAllUserSessionsAsync(string userId, Guid? exceptSessionId, string reason);
    Task<(bool Success, string Message)> RevokeSessionAsync(string userId, Guid sessionId, string reason);
}
