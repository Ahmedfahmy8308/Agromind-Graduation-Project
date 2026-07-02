/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Auth.DTOs;
using Agromind_Core_API.Modules.Auth.Services.Interfaces;
using Microsoft.Extensions.Caching.Memory;

namespace Agromind_Core_API.Modules.Auth.Services;

/// <summary>
/// In-memory rate limiting service with action-specific thresholds
/// </summary>
public class RateLimitService : IRateLimitService
{
    private readonly IMemoryCache _cache;
    private readonly ILogger<RateLimitService> _logger;

    // Action → (MaxAttempts, TimeWindow)
    private static readonly Dictionary<string, (int Max, TimeSpan Window)> _config = new()
    {
        { "login",              (5,  TimeSpan.FromMinutes(5))   },
        { "register",           (5,  TimeSpan.FromMinutes(10))  },
        { "password-reset",     (5,  TimeSpan.FromMinutes(30))  },
        { "email-confirmation", (5,  TimeSpan.FromMinutes(30))  },
        { "refresh-token",      (50, TimeSpan.FromMinutes(5))   },
        { "change-password",    (3,  TimeSpan.FromHours(1))     },
        { "api-general",        (500, TimeSpan.FromMinutes(15)) }
    };

    public RateLimitService(IMemoryCache cache, ILogger<RateLimitService> logger)
    {
        _cache = cache ?? throw new ArgumentNullException(nameof(cache));
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    public Task<(bool IsAllowed, RateLimitInfoDto Info)> CheckLoginAttemptsAsync(string identifier)
        => CheckRateLimitInternalAsync(identifier, "login");

    public Task<(bool IsAllowed, RateLimitInfoDto Info)> CheckRegistrationAttemptsAsync(string ipAddress)
        => CheckRateLimitInternalAsync(ipAddress, "register");

    public Task<(bool IsAllowed, RateLimitInfoDto Info)> CheckPasswordResetAttemptsAsync(string identifier)
        => CheckRateLimitInternalAsync(identifier, "password-reset");

    public Task<(bool IsAllowed, RateLimitInfoDto Info)> CheckEmailConfirmationAttemptsAsync(string identifier)
        => CheckRateLimitInternalAsync(identifier, "email-confirmation");

    public Task<(bool IsAllowed, RateLimitInfoDto Info)> CheckRateLimitAsync(string identifier, string action)
        => CheckRateLimitInternalAsync(identifier, action);

    public Task<bool> ResetRateLimitAsync(string identifier, string action)
    {
        try
        {
            _cache.Remove(CacheKey(identifier, action));
            _logger.LogDebug("Rate limit reset → {Identifier}/{Action}", identifier, action);
            return Task.FromResult(true);
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error resetting rate limit {Identifier}/{Action}", identifier, action);
            return Task.FromResult(false);
        }
    }

    public Task<TimeSpan> GetTimeUntilResetAsync(string identifier, string action)
    {
        if (_cache.TryGetValue(CacheKey(identifier, action), out RateLimitEntry? entry) &&
            entry != null &&
            _config.TryGetValue(action, out var cfg))
        {
            var elapsed = DateTime.UtcNow - entry.FirstAttempt;
            var remaining = cfg.Window - elapsed;
            return Task.FromResult(remaining > TimeSpan.Zero ? remaining : TimeSpan.Zero);
        }
        return Task.FromResult(TimeSpan.Zero);
    }

    // ── Internal ─────────────────────────────────────────────────────────────

    private async Task<(bool IsAllowed, RateLimitInfoDto Info)> CheckRateLimitInternalAsync(string identifier, string action)
    {
        try
        {
            if (!_config.TryGetValue(action, out var cfg))
            {
                _logger.LogWarning("No rate-limit config for action: {Action}", action);
                return (true, UnlimitedInfo(identifier));
            }

            var key = CacheKey(identifier, action);

            if (_cache.TryGetValue(key, out RateLimitEntry? entry) && entry != null)
            {
                if (DateTime.UtcNow - entry.FirstAttempt < cfg.Window)
                {
                    if (entry.Attempts >= cfg.Max)
                    {
                        _logger.LogWarning("Rate limit exceeded → {Identifier}/{Action} ({Attempts} attempts)", identifier, action, entry.Attempts);
                        return (false, new RateLimitInfoDto
                        {
                            Key = identifier,
                            AttemptsRemaining = 0,
                            TimeUntilReset = await GetTimeUntilResetAsync(identifier, action),
                            IsBlocked = true
                        });
                    }

                    entry.Attempts++;
                    _cache.Set(key, entry, cfg.Window);
                    return (true, InfoDto(identifier, cfg.Max - entry.Attempts, cfg.Window - (DateTime.UtcNow - entry.FirstAttempt)));
                }
            }

            // New or expired window — start fresh
            var newEntry = new RateLimitEntry { FirstAttempt = DateTime.UtcNow, Attempts = 1 };
            _cache.Set(key, newEntry, cfg.Window);
            return (true, InfoDto(identifier, cfg.Max - 1, cfg.Window));
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error checking rate limit {Identifier}/{Action}", identifier, action);
            return (true, UnlimitedInfo(identifier)); // fail-open
        }
    }

    private static string CacheKey(string identifier, string action)
        => $"rl_{action}_{identifier.ToLowerInvariant()}";

    private static RateLimitInfoDto InfoDto(string key, int remaining, TimeSpan reset) => new()
    {
        Key = key,
        AttemptsRemaining = remaining,
        TimeUntilReset = reset,
        IsBlocked = false
    };

    private static RateLimitInfoDto UnlimitedInfo(string key) => new()
    {
        Key = key,
        AttemptsRemaining = int.MaxValue,
        TimeUntilReset = TimeSpan.Zero,
        IsBlocked = false
    };

    private sealed class RateLimitEntry
    {
        public DateTime FirstAttempt { get; set; }
        public int Attempts { get; set; }
    }
}
