/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Microsoft.AspNetCore.Authorization;

namespace Agromind_Core_API.Common.Extensions;

/// <summary>
/// Authorization policy registration for role-based access control
/// </summary>
public static class AuthorizationExtensions
{
    public static IServiceCollection AddAuthorizationPolicies(this IServiceCollection services)
    {
        services.AddAuthorizationBuilder()
            // Any authenticated user
            .AddPolicy("AuthenticatedUser", policy =>
                policy.RequireAuthenticatedUser())

            // Standard user role
            .AddPolicy("UserOnly", policy =>
                policy.RequireRole("User", "Admin"))

            // Admin only
            .AddPolicy("AdminOnly", policy =>
                policy.RequireRole("Admin"));

        return services;
    }
}
