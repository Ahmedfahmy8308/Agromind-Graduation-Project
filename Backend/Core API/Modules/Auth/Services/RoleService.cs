/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Auth.Services.Interfaces;
using Microsoft.AspNetCore.Identity;

namespace Agromind_Core_API.Modules.Auth.Services;

/// <summary>
/// Seeds the application roles on startup: User, Admin
/// </summary>
public class RoleService : IRoleService
{
    private readonly RoleManager<IdentityRole> _roleManager;
    private readonly ILogger<RoleService> _logger;

    private static readonly string[] _roles = ["User", "Admin"];

    public RoleService(RoleManager<IdentityRole> roleManager, ILogger<RoleService> logger)
    {
        _roleManager = roleManager ?? throw new ArgumentNullException(nameof(roleManager));
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    public async Task SeedRolesAsync()
    {
        foreach (var role in _roles)
        {
            if (!await _roleManager.RoleExistsAsync(role))
            {
                await _roleManager.CreateAsync(new IdentityRole(role));
                _logger.LogInformation("Role '{Role}' created", role);
            }
        }
    }
}
