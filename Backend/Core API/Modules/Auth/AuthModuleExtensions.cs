/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using System.Text;
using Agromind_Core_API.Modules.Auth.Entities;
using Agromind_Core_API.Modules.Auth.Services;
using Agromind_Core_API.Modules.Auth.Services.Interfaces;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Identity;
using Microsoft.IdentityModel.Tokens;
using Agromind_Core_API.Data;
using Agromind_Core_API.Common.Services;

namespace Agromind_Core_API.Modules.Auth;

/// <summary>
/// Registers all Auth module services, Identity, and JWT authentication
/// </summary>
public static class AuthModuleExtensions
{
    public static IServiceCollection AddAuthModule(this IServiceCollection services, IConfiguration configuration)
    {
        // ── ASP.NET Core Identity ─────────────────────────────────────────────
        services.AddIdentity<AppUser, IdentityRole>(options =>
        {
            // Password policy (matches README: min 8 chars, upper, lower, digit)
            options.Password.RequireDigit = true;
            options.Password.RequireLowercase = true;
            options.Password.RequireUppercase = true;
            options.Password.RequireNonAlphanumeric = false;
            options.Password.RequiredLength = 8;

            // Account policy
            options.User.RequireUniqueEmail = true;
            options.SignIn.RequireConfirmedEmail = true;

            // Configure 6-digit numeric codes instead of long base64 tokens
            options.Tokens.EmailConfirmationTokenProvider = TokenOptions.DefaultEmailProvider;
            options.Tokens.PasswordResetTokenProvider = TokenOptions.DefaultEmailProvider;
        })
        .AddEntityFrameworkStores<AppDbContext>()
        .AddDefaultTokenProviders();

        // ── JWT Authentication ────────────────────────────────────────────────
        var jwtKey = configuration["Jwt:Key"]
            ?? throw new InvalidOperationException("Jwt:Key is not configured");

        services.AddAuthentication(options =>
        {
            options.DefaultAuthenticateScheme = JwtBearerDefaults.AuthenticationScheme;
            options.DefaultChallengeScheme = JwtBearerDefaults.AuthenticationScheme;
        })
        .AddJwtBearer(options =>
        {
            options.TokenValidationParameters = new TokenValidationParameters
            {
                ValidateIssuerSigningKey = true,
                IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtKey)),
                ValidateIssuer = true,
                ValidIssuer = configuration["Jwt:Issuer"],
                ValidateAudience = true,
                ValidAudience = configuration["Jwt:Audience"],
                ValidateLifetime = true,
                ClockSkew = TimeSpan.Zero
            };

            // Support reading JWT from HTTP-only cookie as fallback
            options.Events = new JwtBearerEvents
            {
                OnMessageReceived = ctx =>
                {
                    if (ctx.Token == null)
                        ctx.Token = ctx.Request.Cookies["access_token"];
                    return Task.CompletedTask;
                }
            };
        });

        // ── Memory Cache (for rate limiting) ──────────────────────────────────
        services.AddMemoryCache();

        // ── Auth Services ─────────────────────────────────────────────────────
        services.AddScoped<IEmailSender, EmailSender>();
        services.AddScoped<IAuthService, AuthService>();
        services.AddScoped<ITokenService, TokenService>();
        services.AddScoped<IMultiSessionService, MultiSessionService>();
        services.AddScoped<IRateLimitService, RateLimitService>();
        services.AddScoped<IRoleService, RoleService>();
        services.AddScoped<MultiSessionService>();
        services.AddScoped<HashService>();
        services.AddScoped<DeviceInfoService>();

        // ── Background Jobs ───────────────────────────────────────────────────
        services.AddHostedService<SessionCleanupService>();

        return services;
    }
}
