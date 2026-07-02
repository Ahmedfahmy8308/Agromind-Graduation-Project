/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
namespace Agromind_Core_API.Modules.Users.DTOs;

public sealed class AdminUserProfileDto
{
    public required int Id { get; init; }
    public required string UserId { get; init; }
    public required string FirstName { get; init; }
    public required string LastName { get; init; }
    public required string Email { get; init; }
    public string? PhoneNumber { get; init; }
    public required bool CanManageAquaculture { get; init; }
    public required bool CanViewAquacultureReports { get; init; }
    public required bool CanManageAgriculture { get; init; }
    public required bool CanViewAgricultureReports { get; init; }
    public required bool CanManageWeather { get; init; }
    public required bool CanViewWeatherReports { get; init; }
    public required bool CanManageEnergy { get; init; }
    public required bool CanViewEnergyReports { get; init; }
    public required bool CanManageUsers { get; init; }
    public required bool CanViewSystemLogs { get; init; }
    public required DateTime CreatedDate { get; init; }
}

public sealed class UpdateAdminUserPermissionsDto
{
    public bool? CanManageAquaculture { get; set; }
    public bool? CanViewAquacultureReports { get; set; }
    public bool? CanManageAgriculture { get; set; }
    public bool? CanViewAgricultureReports { get; set; }
    public bool? CanManageWeather { get; set; }
    public bool? CanViewWeatherReports { get; set; }
    public bool? CanManageEnergy { get; set; }
    public bool? CanViewEnergyReports { get; set; }
    public bool? CanManageUsers { get; set; }
    public bool? CanViewSystemLogs { get; set; }
}
