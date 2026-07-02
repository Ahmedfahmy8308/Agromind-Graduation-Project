/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using Agromind_Core_API.Modules.Auth.Entities;
using Agromind_Core_API.Modules.Auth.Services.Interfaces;
using Microsoft.AspNetCore.Identity;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Logging;

namespace Agromind_Core_API.Common.Seeders;

public static class AdminSeeder
{
    public static async Task SeedAsync(IServiceProvider services)
    {
        using var scope = services.CreateScope();
        var configuration = scope.ServiceProvider.GetRequiredService<IConfiguration>();
        var roleService = scope.ServiceProvider.GetRequiredService<IRoleService>();
        var userManager = scope.ServiceProvider.GetRequiredService<UserManager<AppUser>>();
        var loggerFactory = scope.ServiceProvider.GetRequiredService<ILoggerFactory>();
        var logger = loggerFactory.CreateLogger(nameof(AdminSeeder));

        var adminSettings = configuration.GetSection("AdminsSettings").Get<AdminsSettings>();
        if (adminSettings?.Accounts is null || adminSettings.Accounts.Length == 0)
        {
            logger.LogWarning("No admin accounts configured in AdminsSettings.");
            return;
        }

        await roleService.SeedRolesAsync();

        foreach (var account in adminSettings.Accounts)
        {
            if (string.IsNullOrWhiteSpace(account.Email) || string.IsNullOrWhiteSpace(account.Password))
            {
                logger.LogWarning("Skipping invalid admin config entry with missing email or password.");
                continue;
            }

            var normalizedEmail = account.Email.Trim();
            var existingUser = await userManager.FindByEmailAsync(normalizedEmail);
            if (existingUser is null)
            {
                var user = new AppUser
                {
                    UserName = normalizedEmail,
                    Email = normalizedEmail,
                    FirstName = account.FirstName.Trim(),
                    LastName = account.LastName.Trim(),
                    IsActive = true,
                    EmailConfirmed = true
                };

                var creationResult = await userManager.CreateAsync(user, account.Password.Trim());
                if (!creationResult.Succeeded)
                {
                    logger.LogError("Failed to create admin account {Email}: {Errors}", normalizedEmail,
                        string.Join(", ", creationResult.Errors.Select(e => e.Description)));
                    continue;
                }

                var roleResult = await userManager.AddToRoleAsync(user, account.Role.Trim());
                if (!roleResult.Succeeded)
                {
                    logger.LogError("Failed to assign role '{Role}' to admin {Email}: {Errors}", account.Role,
                        normalizedEmail, string.Join(", ", roleResult.Errors.Select(e => e.Description)));
                }

                logger.LogInformation("Admin account seeded: {Email}", normalizedEmail);
                continue;
            }

            if (!await userManager.IsInRoleAsync(existingUser, account.Role.Trim()))
            {
                var roleResult = await userManager.AddToRoleAsync(existingUser, account.Role.Trim());
                if (!roleResult.Succeeded)
                {
                    logger.LogError("Failed to assign missing role '{Role}' to existing admin {Email}: {Errors}", account.Role,
                        normalizedEmail, string.Join(", ", roleResult.Errors.Select(e => e.Description)));
                }
            }

            if (!existingUser.EmailConfirmed)
            {
                existingUser.EmailConfirmed = true;
                await userManager.UpdateAsync(existingUser);
            }

            logger.LogInformation("Admin account already exists: {Email}", normalizedEmail);
        }
    }
}

public sealed record AdminsSettings
{
    public required AdminAccountSettings[] Accounts { get; init; }
}

public sealed record AdminAccountSettings
{
    public string Email { get; init; } = string.Empty;
    public string Password { get; init; } = string.Empty;
    public string FirstName { get; init; } = string.Empty;
    public string LastName { get; init; } = string.Empty;
    public string Role { get; init; } = "Admin";
}
