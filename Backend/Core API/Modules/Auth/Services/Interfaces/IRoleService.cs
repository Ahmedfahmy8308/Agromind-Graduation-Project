/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


namespace Agromind_Core_API.Modules.Auth.Services.Interfaces;

/// <summary>
/// Responsible for seeding the application roles on startup:
/// User, Admin
/// </summary>
public interface IRoleService
{
    Task SeedRolesAsync();
}
