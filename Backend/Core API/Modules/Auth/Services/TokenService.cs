/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using Agromind_Core_API.Modules.Auth.Entities;
using Agromind_Core_API.Modules.Auth.Services.Interfaces;
using Microsoft.AspNetCore.Identity;
using Microsoft.IdentityModel.Tokens;

namespace Agromind_Core_API.Modules.Auth.Services;

/// <summary>
/// Handles JWT access-token creation and refresh-token rotation
/// </summary>
public class TokenService : ITokenService
{
    private readonly IConfiguration _configuration;
    private readonly UserManager<AppUser> _userManager;
    private readonly IMultiSessionService _multiSessionService;
    private readonly ILogger<TokenService> _logger;

    // Access token is intentionally short-lived; security relies on the
    // HTTP-only refresh token cookie for rotation.
    private readonly TimeSpan _accessTokenLifetime = TimeSpan.FromMinutes(60);

    public TokenService(
        IConfiguration configuration,
        UserManager<AppUser> userManager,
        IMultiSessionService multiSessionService,
        ILogger<TokenService> logger)
    {
        _configuration = configuration ?? throw new ArgumentNullException(nameof(configuration));
        _userManager = userManager ?? throw new ArgumentNullException(nameof(userManager));
        _multiSessionService = multiSessionService ?? throw new ArgumentNullException(nameof(multiSessionService));
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    // ── Access token ──────────────────────────────────────────────────────────

    public async Task<string> CreateAccessTokenAsync(AppUser user, Guid sessionId)
    {
        var roles = await _userManager.GetRolesAsync(user);

        var claims = new List<Claim>
        {
            new(JwtRegisteredClaimNames.Sub,   user.Id),
            new(JwtRegisteredClaimNames.Email, user.Email ?? string.Empty),
            new(JwtRegisteredClaimNames.Jti,   Guid.NewGuid().ToString()),
            new(ClaimTypes.Name,               user.UserName ?? string.Empty),
            new(ClaimTypes.NameIdentifier,     user.Id),
            new("session_id",                  sessionId.ToString()),
            new("full_name",                   user.FullName)
        };

        foreach (var role in roles)
            claims.Add(new Claim(ClaimTypes.Role, role));

        var jwtKey = _configuration["Jwt:Key"];
        if (string.IsNullOrEmpty(jwtKey))
            throw new InvalidOperationException("JWT key is not configured");

        var key = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtKey));
        var creds = new SigningCredentials(key, SecurityAlgorithms.HmacSha256);
        var now = DateTime.UtcNow;

        var token = new JwtSecurityToken(
            issuer: _configuration["Jwt:Issuer"],
            audience: _configuration["Jwt:Audience"],
            claims: claims,
            notBefore: now,
            expires: now.Add(_accessTokenLifetime),
            signingCredentials: creds);

        return new JwtSecurityTokenHandler().WriteToken(token);
    }

    // ── Refresh ───────────────────────────────────────────────────────────────

    public async Task<(string? AccessToken, string? RefreshToken, UserSession? Session)> RefreshTokenAsync(
        string refreshToken, string ipAddress)
    {
        try
        {
            var (session, newRefreshToken) = await _multiSessionService.RefreshSessionAsync(refreshToken, ipAddress);

            if (session == null || string.IsNullOrEmpty(newRefreshToken))
            {
                _logger.LogWarning("Token refresh failed — invalid or expired refresh token");
                return (null, null, null);
            }

            var user = await _userManager.FindByIdAsync(session.UserId);
            if (user == null)
            {
                _logger.LogWarning("Token refresh failed — user {UserId} not found", session.UserId);
                return (null, null, null);
            }

            var accessToken = await CreateAccessTokenAsync(user, session.Id);
            _logger.LogInformation("Tokens refreshed for user {UserId} session {SessionId}", user.Id, session.Id);
            return (accessToken, newRefreshToken, session);
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error refreshing token");
            return (null, null, null);
        }
    }

    public async Task<UserSession?> ValidateRefreshTokenAsync(string refreshToken)
    {
        if (string.IsNullOrEmpty(refreshToken))
            return null;

        try
        {
            var (session, _) = await _multiSessionService.RefreshSessionAsync(refreshToken, string.Empty);
            return session;
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error validating refresh token");
            return null;
        }
    }
}
