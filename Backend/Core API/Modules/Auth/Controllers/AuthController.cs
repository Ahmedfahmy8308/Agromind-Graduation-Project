/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Web;
using Agromind_Core_API.Common.Helpers;
using Agromind_Core_API.Modules.Auth.DTOs;
using Agromind_Core_API.Modules.Auth.Entities;
using Agromind_Core_API.Modules.Auth.Mappers;
using Agromind_Core_API.Modules.Auth.Middleware;
using Agromind_Core_API.Modules.Auth.Services.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Agromind_Core_API.Common.Services;
using Microsoft.Extensions.Configuration;

namespace Agromind_Core_API.Modules.Auth.Controllers;

[ApiController]
[Route("api/[controller]")]
[Produces("application/json")]
public class AuthController : ControllerBase
{
    private readonly UserManager<AppUser> _userManager;
    private readonly IAuthService _authService;
    private readonly ITokenService _tokenService;
    private readonly IMultiSessionService _multiSessionService;
    private readonly IRateLimitService _rateLimitService;
    private readonly IEmailSender _emailSender;
    private readonly IConfiguration _configuration;

    public AuthController(
        UserManager<AppUser> userManager,
        IAuthService authService,
        ITokenService tokenService,
        IMultiSessionService multiSessionService,
        IRateLimitService rateLimitService,
        IEmailSender emailSender,
        IConfiguration configuration)
    {
        _userManager = userManager ?? throw new ArgumentNullException(nameof(userManager));
        _authService = authService ?? throw new ArgumentNullException(nameof(authService));
        _tokenService = tokenService ?? throw new ArgumentNullException(nameof(tokenService));
        _multiSessionService = multiSessionService ?? throw new ArgumentNullException(nameof(multiSessionService));
        _rateLimitService = rateLimitService ?? throw new ArgumentNullException(nameof(rateLimitService));
        _emailSender = emailSender ?? throw new ArgumentNullException(nameof(emailSender));
        _configuration = configuration ?? throw new ArgumentNullException(nameof(configuration));
    }

    // ── Current User ──────────────────────────────────────────────────────────

    /// <summary>Returns the authenticated user's profile</summary>
    [HttpGet("me")]
    [Authorize]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> GetCurrentUser()
    {
        var user = await _userManager.GetUserAsync(User);
        if (user == null)
            return Unauthorized(ApiResponse<object>.Fail("User not found"));

        var roles = await _userManager.GetRolesAsync(user);
        var role = roles.FirstOrDefault() ?? "User";

        return Ok(ApiResponse<object>.Ok(new
        {
            UserId = user.Id,
            Username = user.UserName ?? string.Empty,
            FirstName = user.FirstName,
            LastName = user.LastName,
            Email = user.Email ?? string.Empty,
            Role = role
        }, "Current user retrieved successfully"));
    }

    // ── Registration & Email Verification ─────────────────────────────────────

    /// <summary>Register a new farmer/fisher account</summary>
    [HttpPost("register")]
    [AuthRateLimitFilter("register")]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status429TooManyRequests)]
    public async Task<IActionResult> Register([FromBody] RegisterDto model)
    {
        if (!ModelState.IsValid)
        {
            var errors = ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage).ToList();
            return BadRequest(new { Success = false, Message = errors.FirstOrDefault(), Errors = errors });
        }

        var ipAddress = HttpContext.Connection.RemoteIpAddress?.ToString();
        var (success, identityErrors) = await _authService.RegisterUserAsync(model, ipAddress);

        if (!success)
        {
            var messages = identityErrors.Select(e => e.Description).ToList();
            return BadRequest(new { Success = false, Message = messages.FirstOrDefault(), Errors = messages });
        }

        // Generate email confirmation token and send via email service
        var registeredUser = await _userManager.FindByEmailAsync(model.Email);
        if (registeredUser != null)
        {
            var token = await _authService.GenerateEmailConfirmationTokenAsync(registeredUser);
            var frontendUrl = _configuration["FrontendBaseUrl"] ?? "http://localhost:3000";
            var confirmLink = $"{frontendUrl.TrimEnd('/')}/verify-email?userId={registeredUser.Id}&token={HttpUtility.UrlEncode(token)}";

            var subject = "Confirm Your Agromind Account";
            var body = _emailSender.BuildTemplate(
                "Confirm Email",
                "Welcome to Agromind!",
                $"Thank you for joining Agromind. Please enter the following 6-digit verification code in the app:<br/>" +
                $"<div style='font-size:32px; font-weight:bold; letter-spacing:5px; text-align:center; color:#6EC84A; margin:25px 0;'>{token}</div>" +
                $"Or click the button below to confirm automatically:",
                "Confirm Email",
                confirmLink
            );

            await _emailSender.SendAsync(registeredUser.Email!, subject, body);
        }

        return Ok(ApiResponse<object>.Ok(new { }, "Registration successful. Please check your email to confirm your account."));
    }

    /// <summary>Confirm email address using token from confirmation link</summary>
    [HttpGet("confirm")]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status400BadRequest)]
    public async Task<IActionResult> ConfirmEmail([FromQuery] string userId, [FromQuery] string token)
    {
        var (success, message) = await _authService.ConfirmEmailAsync(userId, token);
        return success
            ? Ok(ApiResponse<object>.Ok(new { }, message))
            : BadRequest(ApiResponse<object>.Fail(message));
    }

    /// <summary>Resend email confirmation link</summary>
    [HttpPost("resend-confirmation")]
    [AuthRateLimitFilter("email-confirmation")]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status429TooManyRequests)]
    public async Task<IActionResult> ResendConfirmation([FromQuery] string email)
    {
        var ipAddress = HttpContext.Connection.RemoteIpAddress?.ToString();
        var (success, message) = await _authService.ResendEmailConfirmationAsync(email, ipAddress);
        return success
            ? Ok(ApiResponse<object>.Ok(new { }, message))
            : BadRequest(ApiResponse<object>.Fail(message));
    }

    /// <summary>Checks whether the current user's email is confirmed</summary>
    [HttpGet("email-confirmed")]
    [Authorize]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> CheckEmailConfirmation()
    {
        var userId = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
        if (string.IsNullOrEmpty(userId))
            return Unauthorized(ApiResponse<object>.Fail("User not authorized"));

        var confirmed = await _authService.IsEmailConfirmedAsync(userId);
        return Ok(ApiResponse<object>.Ok(new { EmailConfirmed = confirmed }));
    }

    // ── Login & Logout ────────────────────────────────────────────────────────

    /// <summary>Authenticate and receive HTTP-only session cookies</summary>
    [HttpPost("login")]
    [AuthRateLimitFilter("login")]
    [ProducesResponseType(StatusCodes.Status200OK, Type = typeof(ApiResponse<AuthResponseDto>))]
    [ProducesResponseType(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status429TooManyRequests)]
    public async Task<IActionResult> Login([FromBody] LoginDto model)
    {
        if (!ModelState.IsValid)
        {
            var errors = ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage).ToList();
            return BadRequest(ApiResponse<object>.Fail(errors.FirstOrDefault() ?? "Invalid login data"));
        }

        try
        {
            var ipAddress = HttpContext.Connection.RemoteIpAddress?.ToString();
            var userAgent = Request.Headers["User-Agent"].ToString();
            var loginModel = model.ToLoginWithDeviceDto(userAgent, ipAddress);

            var (success, message, user, _) = await _authService.LoginAsync(loginModel);
            if (!success)
                return BadRequest(ApiResponse<object>.Fail(message));

            var roles = await _userManager.GetRolesAsync(user);
            var role = roles.FirstOrDefault() ?? "User";

            var (session, refreshToken) = await _multiSessionService.CreateSessionAsync(user.Id, ipAddress, userAgent);
            var accessToken = await _tokenService.CreateAccessTokenAsync(user, session.Id);

            SetAuthCookies(Response, accessToken, refreshToken);

            var sessionsInfo = await _multiSessionService.GetUserSessionsAsync(user.Id, 1, 10);

            var response = new AuthResponseDto
            {
                UserId = user.Id,
                Username = user.UserName ?? string.Empty,
                FirstName = user.FirstName,
                LastName = user.LastName,
                Email = user.Email ?? string.Empty,
                Token = null,   // HTTP-only cookie only
                RefreshToken = null,   // HTTP-only cookie only
                ExpiresAt = DateTime.UtcNow.AddMinutes(60),
                Role = role,
                SessionsInvalidated = false,
                LastLoginDate = user.LastLoginDate,
                SessionId = session.Id,
                ActiveSessionsCount = sessionsInfo.TotalActiveSessions,
                IsNewSession = true,
                CurrentDeviceName = session.DeviceName,
                CurrentLocation = session.Location
            };

            return Ok(ApiResponse<AuthResponseDto>.Ok(response,
                $"Login successful. You have {sessionsInfo.TotalActiveSessions} active session(s)."));
        }
        catch (Exception)
        {
            return StatusCode(500, ApiResponse<object>.Fail("An error occurred during login"));
        }
    }

    /// <summary>Logout from the current device/session</summary>
    [HttpPost("logout")]
    [Authorize]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> Logout()
    {
        var sessionIdClaim = User.FindFirst("session_id")?.Value;
        if (!string.IsNullOrEmpty(sessionIdClaim) && Guid.TryParse(sessionIdClaim, out var sessionGuid))
            await _multiSessionService.InvalidateSessionAsync(sessionGuid);

        ClearAuthCookies(Response);
        return Ok(ApiResponse<object>.Ok(new { }, "Logged out successfully"));
    }

    /// <summary>Logout from all devices simultaneously</summary>
    [HttpPost("logout-all")]
    [Authorize]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> LogoutAll()
    {
        var userId = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
        if (string.IsNullOrEmpty(userId))
            return Unauthorized(ApiResponse<object>.Fail("User not authorized"));

        var (_, message, count) = await _multiSessionService.InvalidateAllUserSessionsAsync(userId);
        ClearAuthCookies(Response);

        return Ok(ApiResponse<object>.Ok(new { InvalidatedCount = count }, message));
    }

    // ── Token Refresh ─────────────────────────────────────────────────────────

    /// <summary>Silently re-issue access and refresh tokens using the HTTP-only refresh cookie</summary>
    [HttpPost("refresh")]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    [ProducesResponseType(StatusCodes.Status429TooManyRequests)]
    public async Task<IActionResult> RefreshToken()
    {
        try
        {
            var ipAddress = HttpContext.Connection.RemoteIpAddress?.ToString() ?? "unknown";
            var identifier = $"{ipAddress}_refresh";

            var (isAllowed, info) = await _rateLimitService.CheckRateLimitAsync(identifier, "refresh-token");
            if (!isAllowed)
            {
                return StatusCode(429, ApiResponse<object>.Fail(
                    $"Too many refresh attempts. Try again in {info.TimeUntilReset.TotalMinutes:F0} minute(s)."));
            }

            var refreshToken = Request.Cookies["refresh_token"];
            if (string.IsNullOrEmpty(refreshToken))
                return BadRequest(ApiResponse<object>.Fail("Refresh token not found"));

            var (newAccessToken, newRefreshToken, session) =
                await _tokenService.RefreshTokenAsync(refreshToken, ipAddress);

            if (string.IsNullOrEmpty(newAccessToken) || session == null)
            {
                // Check if existing access token is still valid before clearing cookies
                var existingAccess = Request.Cookies["access_token"];
                if (!string.IsNullOrEmpty(existingAccess))
                {
                    try
                    {
                        var handler = new JwtSecurityTokenHandler();
                        var jwt = handler.ReadJwtToken(existingAccess);
                        if (jwt.ValidTo > DateTime.UtcNow)
                            return Unauthorized(ApiResponse<object>.Fail("Refresh token invalid but access token still valid"));
                    }
                    catch { /* fall through */ }
                }

                ClearAuthCookies(Response);
                return Unauthorized(ApiResponse<object>.Fail("Invalid or expired refresh token"));
            }

            SetAuthCookies(Response, newAccessToken, newRefreshToken!);

            var user = await _userManager.FindByIdAsync(session.UserId);
            var roles = user != null ? await _userManager.GetRolesAsync(user) : [];
            var role = roles.FirstOrDefault() ?? "User";

            return Ok(ApiResponse<object>.Ok(new
            {
                UserId = user?.Id,
                FirstName = user?.FirstName,
                LastName = user?.LastName,
                Email = user?.Email,
                Role = role,
                SessionId = session.Id,
                ExpiresAt = DateTime.UtcNow.AddMinutes(60),
                RefreshedAt = DateTime.UtcNow
            }, "Token refreshed successfully"));
        }
        catch (Exception)
        {
            return StatusCode(500, ApiResponse<object>.Fail("An error occurred while refreshing the token"));
        }
    }

    // ── Password Management ───────────────────────────────────────────────────

    /// <summary>Initiate forgot-password flow (sends reset link via email)</summary>
    [HttpPost("forgot-password")]
    [AuthRateLimitFilter("password-reset")]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status429TooManyRequests)]
    public async Task<IActionResult> ForgotPassword([FromBody] ForgotPasswordDto model)
    {
        if (!ModelState.IsValid)
            return BadRequest(ApiResponse<object>.Fail("Invalid request"));

        var ipAddress = HttpContext.Connection.RemoteIpAddress?.ToString();
        var frontendUrl = _configuration["FrontendBaseUrl"] ?? "http://localhost:3000";
        var resetLink = $"{frontendUrl.TrimEnd('/')}/reset-password";
        var (_, message) = await _authService.ForgotPasswordAsync(
            model.Email, resetLink, ipAddress);

        // Always return 200 to avoid email enumeration
        return Ok(ApiResponse<object>.Ok(new { }, message));
    }

    /// <summary>Complete the password reset using the emailed token</summary>
    [HttpPost("reset-password")]
    [AuthRateLimitFilter("password-reset")]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status429TooManyRequests)]
    public async Task<IActionResult> ResetPassword([FromBody] ResetPasswordDto model)
    {
        if (!ModelState.IsValid)
        {
            var errors = ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage).ToList();
            return BadRequest(new { Success = false, Message = errors.FirstOrDefault(), Errors = errors });
        }

        var ipAddress = HttpContext.Connection.RemoteIpAddress?.ToString();
        var (success, errors2) = await _authService.ResetPasswordAsync(model, ipAddress);

        return success
            ? Ok(ApiResponse<object>.Ok(new { }, "Password reset successfully. You can now log in."))
            : BadRequest(new { Success = false, Message = "Password reset failed", Errors = errors2.Select(e => e.Description) });
    }

    /// <summary>Change password (authenticated user)</summary>
    [HttpPost("change-password")]
    [Authorize]
    [ProducesResponseType(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> ChangePassword([FromBody] ChangePassDto model)
    {
        if (!ModelState.IsValid)
        {
            var errors = ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage).ToList();
            return BadRequest(new { Success = false, Message = errors.FirstOrDefault(), Errors = errors });
        }

        var userId = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
        if (string.IsNullOrEmpty(userId))
            return Unauthorized(ApiResponse<object>.Fail("User not authorized"));

        var (success, message) = await _authService.ChangePasswordAsync(userId, model.OldPassword, model.NewPassword);

        return success
            ? Ok(ApiResponse<object>.Ok(new { }, message))
            : BadRequest(ApiResponse<object>.Fail(message));
    }

    // ── Rate Limit Info ───────────────────────────────────────────────────────

    /// <summary>Returns current rate-limit status for a given action</summary>
    [HttpGet("rate-limit-info")]
    [ProducesResponseType(StatusCodes.Status200OK)]
    public async Task<IActionResult> GetRateLimitInfo([FromQuery] string action = "login")
    {
        var ip = HttpContext.Connection.RemoteIpAddress?.ToString() ?? "unknown";
        var email = User.Identity?.IsAuthenticated == true
            ? User.FindFirst(ClaimTypes.Email)?.Value
            : null;
        var identifier = email ?? ip;

        var (isAllowed, info) = action.ToLowerInvariant() switch
        {
            "login" => await _rateLimitService.CheckLoginAttemptsAsync(identifier),
            "register" => await _rateLimitService.CheckRegistrationAttemptsAsync(ip),
            "password-reset" => await _rateLimitService.CheckPasswordResetAttemptsAsync(identifier),
            "email-confirmation" => await _rateLimitService.CheckEmailConfirmationAttemptsAsync(identifier),
            _ => (true, new RateLimitInfoDto { Key = identifier })
        };

        return Ok(ApiResponse<object>.Ok(new
        {
            Action = action,
            IsAllowed = isAllowed,
            AttemptsRemaining = info.AttemptsRemaining,
            TimeUntilReset = info.TimeUntilReset,
            IsBlocked = info.IsBlocked
        }));
    }

    // ── Helpers ───────────────────────────────────────────────────────────────

    private void SetAuthCookies(HttpResponse response, string accessToken, string refreshToken)
    {
        response.Cookies.Append("access_token", accessToken, BuildCookieOptions(60));
        response.Cookies.Append("refresh_token", refreshToken, BuildCookieOptions(60 * 24 * 7));
    }

    private static void ClearAuthCookies(HttpResponse response)
    {
        response.Cookies.Delete("access_token");
        response.Cookies.Delete("refresh_token");
    }

    private CookieOptions BuildCookieOptions(int minutes) => new()
    {
        HttpOnly = true,
        Secure = Request.IsHttps,
        SameSite = SameSiteMode.Lax,
        Expires = DateTime.UtcNow.AddMinutes(minutes),
        Path = "/"
    };
}
