/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Auth.DTOs;
using Agromind_Core_API.Modules.Auth.Entities;
using Agromind_Core_API.Modules.Auth.Services.Interfaces;
using Agromind_Core_API.Data;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;

namespace Agromind_Core_API.Modules.Auth.Services;

/// <summary>
/// Manages multi-device sessions: create, refresh, revoke, and cleanup
/// </summary>
public class MultiSessionService : IMultiSessionService
{
    private readonly AppDbContext _context;
    private readonly HashService _hashService;
    private readonly DeviceInfoService _deviceInfoService;
    private readonly UserManager<AppUser> _userManager;
    private readonly ILogger<MultiSessionService> _logger;

    public MultiSessionService(
        AppDbContext context,
        HashService hashService,
        DeviceInfoService deviceInfoService,
        UserManager<AppUser> userManager,
        ILogger<MultiSessionService> logger)
    {
        _context = context ?? throw new ArgumentNullException(nameof(context));
        _hashService = hashService ?? throw new ArgumentNullException(nameof(hashService));
        _deviceInfoService = deviceInfoService ?? throw new ArgumentNullException(nameof(deviceInfoService));
        _userManager = userManager ?? throw new ArgumentNullException(nameof(userManager));
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    // ── Create ────────────────────────────────────────────────────────────────

    public async Task<UserSession> CreateSessionAsync(
        string userId, string refreshToken, string? userAgent, string? ipAddress, string? location = null)
    {
        var hashedToken = _hashService.HashRefreshToken(refreshToken);
        var device = _deviceInfoService.ParseUserAgent(userAgent);

        var session = new UserSession
        {
            Id = Guid.NewGuid(),
            UserId = userId,
            RefreshTokenHash = hashedToken,
            IpAddress = ipAddress,
            UserAgent = userAgent,
            DeviceName = device.DeviceName,
            Browser = device.Browser,
            OperatingSystem = device.OperatingSystem,
            Location = location,
            CreatedAt = DateTime.UtcNow,
            LastUsedAt = DateTime.UtcNow,
            ExpiresAt = DateTime.UtcNow.AddDays(7),
            IsActive = true
        };

        _context.Set<UserSession>().Add(session);
        await _context.SaveChangesAsync();

        _logger.LogInformation("Session {SessionId} created for user {UserId}", session.Id, userId);
        return session;
    }

    public async Task<(UserSession Session, string RefreshToken)> CreateSessionAsync(
        string userId,
        string? ipAddress,
        string? userAgent,
        string? location = null,
        TimeSpan? refreshTokenLifetime = null)
    {
        var rawRefreshToken = _hashService.GenerateSecureRefreshToken();
        var session = await CreateSessionAsync(userId, rawRefreshToken, userAgent, ipAddress, location);

        if (refreshTokenLifetime.HasValue)
        {
            session.ExpiresAt = DateTime.UtcNow.Add(refreshTokenLifetime.Value);
            await _context.SaveChangesAsync();
        }

        return (session, rawRefreshToken);
    }

    public async Task<UserSession> CreateSessionAsync(CreateSessionDto dto)
    {
        var device = _deviceInfoService.ParseUserAgent(dto.UserAgent);
        var session = new UserSession
        {
            Id = Guid.NewGuid(),
            UserId = dto.UserId,
            RefreshTokenHash = _hashService.HashRefreshToken(dto.RefreshToken),
            IpAddress = dto.IpAddress,
            UserAgent = dto.UserAgent,
            DeviceName = device.DeviceName,
            Browser = device.Browser,
            OperatingSystem = device.OperatingSystem,
            Location = dto.Location,
            CreatedAt = DateTime.UtcNow,
            LastUsedAt = DateTime.UtcNow,
            ExpiresAt = dto.ExpiresAt,
            IsActive = true
        };

        _context.Set<UserSession>().Add(session);
        await _context.SaveChangesAsync();

        _logger.LogInformation("Session {SessionId} created (via DTO) for user {UserId}", session.Id, dto.UserId);
        return session;
    }

    // ── Refresh ───────────────────────────────────────────────────────────────

    public async Task<(UserSession? Session, string? NewRefreshToken)> RefreshSessionAsync(
        string refreshToken, string? ipAddress = null)
    {
        var hashedToken = _hashService.HashRefreshToken(refreshToken);
        var session = await _context.Set<UserSession>()
            .Include(s => s.User)
            .FirstOrDefaultAsync(s => s.RefreshTokenHash == hashedToken && s.IsActive);

        if (session == null || session.ExpiresAt <= DateTime.UtcNow)
            return (null, null);

        var newRawToken = _hashService.GenerateSecureRefreshToken();
        session.RefreshTokenHash = _hashService.HashRefreshToken(newRawToken);
        session.LastUsedAt = DateTime.UtcNow;
        session.ExpiresAt = DateTime.UtcNow.AddDays(7); // sliding window

        if (!string.IsNullOrEmpty(ipAddress))
            session.IpAddress = ipAddress;

        await _context.SaveChangesAsync();
        return (session, newRawToken);
    }

    // ── Validate ──────────────────────────────────────────────────────────────

    public async Task<bool> ValidateSessionAsync(Guid sessionId)
    {
        var session = await _context.Set<UserSession>()
            .FirstOrDefaultAsync(s => s.Id == sessionId && s.IsActive);
        return session != null && session.ExpiresAt > DateTime.UtcNow;
    }

    public async Task<bool> IsSessionValidAsync(Guid sessionId, string userId)
    {
        var session = await _context.Set<UserSession>()
            .FirstOrDefaultAsync(s => s.Id == sessionId && s.UserId == userId && s.IsActive);
        return session != null && session.ExpiresAt > DateTime.UtcNow;
    }

    // ── Invalidate ────────────────────────────────────────────────────────────

    public async Task<bool> InvalidateSessionAsync(Guid sessionId)
    {
        var session = await _context.Set<UserSession>().FirstOrDefaultAsync(s => s.Id == sessionId);
        if (session == null) return false;

        session.IsActive = false;
        session.RevokedAt = DateTime.UtcNow;
        session.RevocationReason = "User logout";

        await _context.SaveChangesAsync();
        _logger.LogInformation("Session {SessionId} invalidated", sessionId);
        return true;
    }

    public async Task<(bool Success, string Message, int Count)> InvalidateAllUserSessionsAsync(string userId)
    {
        var sessions = await _context.Set<UserSession>()
            .Where(s => s.UserId == userId && s.IsActive)
            .ToListAsync();

        foreach (var s in sessions)
        {
            s.IsActive = false;
            s.RevokedAt = DateTime.UtcNow;
            s.RevocationReason = "User logout all devices";
        }

        await _context.SaveChangesAsync();
        _logger.LogInformation("{Count} sessions invalidated for user {UserId}", sessions.Count, userId);
        return (true, $"Invalidated {sessions.Count} sessions", sessions.Count);
    }

    // ── Revoke ────────────────────────────────────────────────────────────────

    public async Task<(bool Success, string Message, int RevokedSessionsCount)> RevokeAllUserSessionsAsync(
        string userId, Guid? exceptSessionId, string reason)
    {
        var sessions = await _context.Set<UserSession>()
            .Where(s => s.UserId == userId && s.IsActive)
            .Where(s => exceptSessionId == null || s.Id != exceptSessionId)
            .ToListAsync();

        foreach (var s in sessions)
        {
            s.IsActive = false;
            s.RevokedAt = DateTime.UtcNow;
            s.RevocationReason = reason;
        }

        await _context.SaveChangesAsync();
        _logger.LogInformation("Revoked {Count} sessions for user {UserId} ({Reason})", sessions.Count, userId, reason);
        return (true, $"Revoked {sessions.Count} sessions", sessions.Count);
    }

    public async Task<(bool Success, string Message)> RevokeSessionAsync(string userId, Guid sessionId, string reason)
    {
        var session = await _context.Set<UserSession>()
            .FirstOrDefaultAsync(s => s.Id == sessionId && s.UserId == userId);

        if (session == null)
            return (false, "Session not found");

        session.IsActive = false;
        session.RevokedAt = DateTime.UtcNow;
        session.RevocationReason = reason;

        await _context.SaveChangesAsync();
        _logger.LogInformation("Session {SessionId} revoked for user {UserId} ({Reason})", sessionId, userId, reason);
        return (true, "Session revoked successfully");
    }

    // ── Query ─────────────────────────────────────────────────────────────────

    public async Task<UserSessionsResponseDto> GetUserSessionsAsync(string userId, int page = 1, int pageSize = 10)
    {
        var query = _context.Set<UserSession>()
            .Where(s => s.UserId == userId && s.IsActive)
            .OrderByDescending(s => s.LastUsedAt);

        var totalCount = await query.CountAsync();
        var sessions = await query
            .Skip((page - 1) * pageSize)
            .Take(pageSize)
            .Select(s => new SessionInfoDto
            {
                SessionId = s.Id,
                DeviceName = s.DeviceName ?? "Unknown Device",
                Browser = s.Browser ?? "Unknown",
                OperatingSystem = s.OperatingSystem ?? "Unknown",
                Location = s.Location,
                IpAddress = s.IpAddress ?? "Unknown",
                CreatedAt = s.CreatedAt,
                LastUsedAt = s.LastUsedAt,
                IsActive = s.IsActive
            })
            .ToListAsync();

        return new UserSessionsResponseDto
        {
            Sessions = sessions,
            TotalActiveSessions = totalCount,
            CurrentSessionId = Guid.Empty // set by controller
        };
    }

    public async Task<UserSessionsResponseDto> GetUserSessionsAsync(string userId, Guid? currentSessionId)
        => await GetUserSessionsAsync(userId, 1, 50);

    // ── Maintenance ───────────────────────────────────────────────────────────

    public async Task<int> CleanupExpiredSessionsAsync()
    {
        var expired = await _context.Set<UserSession>()
            .Where(s => s.ExpiresAt <= DateTime.UtcNow || !s.IsActive)
            .ToListAsync();

        _context.Set<UserSession>().RemoveRange(expired);
        await _context.SaveChangesAsync();

        _logger.LogInformation("Cleaned up {Count} expired sessions", expired.Count);
        return expired.Count;
    }

    public async Task UpdateLastAccessedAsync(Guid sessionId)
    {
        var session = await _context.Set<UserSession>().FirstOrDefaultAsync(s => s.Id == sessionId);
        if (session != null)
        {
            session.LastUsedAt = DateTime.UtcNow;
            await _context.SaveChangesAsync();
        }
    }
}
