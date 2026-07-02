/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using System.Security.Claims;
using Agromind_Core_API.Common.Helpers;
using Agromind_Core_API.Modules.Auth.DTOs;
using Agromind_Core_API.Modules.Auth.Services.Interfaces;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Filters;

namespace Agromind_Core_API.Modules.Auth.Middleware;

/// <summary>
/// Action-filter attribute that enforces rate limiting on authentication endpoints.
/// Usage: [AuthRateLimitFilter("login")]
/// </summary>
public class AuthRateLimitFilter : ActionFilterAttribute
{
    private readonly string _action;

    public AuthRateLimitFilter(string action) => _action = action.ToLowerInvariant();

    public override async Task OnActionExecutionAsync(ActionExecutingContext context, ActionExecutionDelegate next)
    {
        var rateLimitService = context.HttpContext.RequestServices.GetService<IRateLimitService>();
        if (rateLimitService == null)
        {
            await next();
            return;
        }

        var userEmail = context.HttpContext.User.Identity?.IsAuthenticated == true
            ? context.HttpContext.User.FindFirst(ClaimTypes.Email)?.Value
            : null;
        var clientIP = context.HttpContext.Connection.RemoteIpAddress?.ToString() ?? "unknown";
        var identifier = userEmail ?? clientIP;

        var (isAllowed, rateLimitInfo) = _action switch
        {
            "login" => await rateLimitService.CheckLoginAttemptsAsync(identifier),
            "register" => await rateLimitService.CheckRegistrationAttemptsAsync(clientIP),
            "password-reset" => await rateLimitService.CheckPasswordResetAttemptsAsync(identifier),
            "email-confirmation" => await rateLimitService.CheckEmailConfirmationAttemptsAsync(identifier),
            _ => (true, new RateLimitInfoDto { Key = identifier, AttemptsRemaining = 0, IsBlocked = false })
        };

        if (!isAllowed)
        {
            context.HttpContext.Response.Headers["Retry-After"] = ((int)rateLimitInfo.TimeUntilReset.TotalSeconds).ToString();
            context.HttpContext.Response.Headers["X-RateLimit-Remaining"] = "0";
            context.HttpContext.Response.Headers["X-RateLimit-Reset"] = DateTimeOffset.UtcNow.Add(rateLimitInfo.TimeUntilReset).ToUnixTimeSeconds().ToString();

            context.Result = new ObjectResult(ApiResponse<object>.Fail(
                $"Too many {_action} attempts. Please try again in {rateLimitInfo.TimeUntilReset.TotalMinutes:F0} minute(s)."))
            {
                StatusCode = StatusCodes.Status429TooManyRequests
            };
            return;
        }

        await next();
    }
}
