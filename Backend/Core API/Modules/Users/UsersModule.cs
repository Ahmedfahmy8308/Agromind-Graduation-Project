/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Users.Services;
using Agromind_Core_API.Modules.Users.Services.Interfaces;

namespace Agromind_Core_API.Modules.Users;

public static class UsersModule
{
    public static IServiceCollection AddUsersModule(this IServiceCollection services)
    {
        services.AddScoped<IUserManagementService, UserManagementService>();
        services.AddScoped<IRegularUserService, RegularUserService>();
        services.AddScoped<IAdminUserService, AdminUserService>();
        return services;
    }
}