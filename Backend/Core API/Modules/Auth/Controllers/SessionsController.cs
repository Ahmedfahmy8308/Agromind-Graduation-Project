/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using System.Security.Claims;
using Agromind_Core_API.Common.Helpers;
using Agromind_Core_API.Modules.Auth.DTOs;
using Agromind_Core_API.Modules.Auth.Entities;
using Agromind_Core_API.Modules.Auth.Services.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;

namespace Agromind_Core_API.Modules.Auth.Controllers;

/// <summary>
/// Manages user sessions: list, revoke individual/all, and view stats
/// </summary>
[ApiController]
[Route("api/[controller]")]
[Authorize]
[Produces("application/json")]
public class SessionsController : ControllerBase
{
    private readonly IMultiSessionService _multiSessionService;
    private readonly UserManager<AppUser> _userManager;
    private readonly ILogger<SessionsController> _logger;

    public SessionsController(
        IMultiSessionService multiSessionService,
        UserManager<AppUser> userManager,
        ILogger<SessionsController> logger)
    {
        _multiSessionService = multiSessionService ?? throw new ArgumentNullException(nameof(multiSessionService));
        _userManager = userManager ?? throw new ArgumentNullException(nameof(userManager));
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    /// <summary>List all active sessions for the current user</summary>
    [HttpGet("active")]
    [ProducesResponseType(StatusCodes.Status200OK, Type = typeof(ApiResponse<UserSessionsResponseDto>))]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> GetActiveSessions()
    {
        try
        {
            var userId = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
            if (string.IsNullOrEmpty(userId))
                return Unauthorized(ApiResponse<object>.Fail("User not authenticated"));

            var currentSessionIdClaim = User.FindFirst("session_id")?.Value;
            Guid? currentSessionId = Guid.TryParse(currentSessionIdClaim, out var sid) ? sid : null;

            var sessions = await _multiSessionService.GetUserSessionsAsync(userId, 1, 10);

            if (currentSessionId.HasValue)
            {
                sessions.CurrentSessionId = currentSessionId.Value;
                foreach (var s in sessions.Sessions)
                    s.IsCurrent = s.SessionId == currentSessionId.Value;
            }

            return Ok(ApiResponse<UserSessionsResponseDto>.Ok(sessions, "Active sessions retrieved successfully"));
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error retrieving active sessions");
            return StatusCode(500, ApiResponse<object>.Fail("An error occurred while retrieving sessions"));
        }
    }

    /// <summary>Revoke a specific session by ID</summary>
    [HttpPost("revoke")]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> RevokeSession([FromBody] RevokeSessionDto request)
    {
        try
        {
            var userId = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
            if (string.IsNullOrEmpty(userId))
                return Unauthorized(ApiResponse<object>.Fail("User not authenticated"));

            var (success, message) = await _multiSessionService.RevokeSessionAsync(userId, request.SessionId, request.Reason ?? "user");

            if (!success)
                return NotFound(ApiResponse<object>.Fail(message));

            return Ok(ApiResponse<SessionRevocationResponseDto>.Ok(new SessionRevocationResponseDto
            {
                Success = true,
                SessionId = request.SessionId,
                Message = "Session revoked successfully",
                RevokedSessionsCount = 1
            }));
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error revoking session {SessionId}", request.SessionId);
            return StatusCode(500, ApiResponse<object>.Fail("An error occurred while revoking the session"));
        }
    }

    /// <summary>Revoke all sessions except the current one (sign out other devices)</summary>
    [HttpPost("revoke-others")]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> RevokeAllOtherSessions()
    {
        try
        {
            var userId = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
            if (string.IsNullOrEmpty(userId))
                return Unauthorized(ApiResponse<object>.Fail("User not authenticated"));

            var currentSessionIdClaim = User.FindFirst("session_id")?.Value;
            Guid? currentSessionId = Guid.TryParse(currentSessionIdClaim, out var sid) ? sid : null;

            var (_, _, count) = await _multiSessionService.RevokeAllUserSessionsAsync(userId, currentSessionId, "Signed out other devices");

            return Ok(ApiResponse<SessionRevocationResponseDto>.Ok(new SessionRevocationResponseDto
            {
                Success = true,
                SessionId = Guid.Empty,
                Message = $"Revoked {count} other session(s) successfully",
                RevokedSessionsCount = count
            }));
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error revoking other sessions");
            return StatusCode(500, ApiResponse<object>.Fail("An error occurred"));
        }
    }

    /// <summary>Revoke ALL sessions including the current one (full sign-out)</summary>
    [HttpPost("revoke-all")]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> RevokeAllSessions()
    {
        try
        {
            var userId = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
            if (string.IsNullOrEmpty(userId))
                return Unauthorized(ApiResponse<object>.Fail("User not authenticated"));

            var (_, _, count) = await _multiSessionService.RevokeAllUserSessionsAsync(userId, null, "Full sign-out");

            Response.Cookies.Delete("access_token");
            Response.Cookies.Delete("refresh_token");

            return Ok(ApiResponse<SessionRevocationResponseDto>.Ok(new SessionRevocationResponseDto
            {
                Success = true,
                SessionId = Guid.Empty,
                Message = $"All {count} session(s) revoked successfully",
                RevokedSessionsCount = count
            }));
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error revoking all sessions");
            return StatusCode(500, ApiResponse<object>.Fail("An error occurred"));
        }
    }
}
