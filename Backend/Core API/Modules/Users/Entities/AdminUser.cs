/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Auth.Entities;
using System.ComponentModel.DataAnnotations;

namespace Agromind_Core_API.Modules.Users.Entities;

/// <summary>
/// Admin user entity with permission tracking for system management
/// </summary>
public class AdminUser
{
    public int Id { get; set; }

    [Required]
    [MaxLength(450)]
    public required string AppUserId { get; set; }

    public AppUser AppUser { get; set; } = null!;

    // Aquaculture permissions
    public bool CanManageAquaculture { get; set; } = false;
    public bool CanViewAquacultureReports { get; set; } = false;

    // Agriculture permissions
    public bool CanManageAgriculture { get; set; } = false;
    public bool CanViewAgricultureReports { get; set; } = false;

    // Weather permissions
    public bool CanManageWeather { get; set; } = false;
    public bool CanViewWeatherReports { get; set; } = false;

    // Energy permissions
    public bool CanManageEnergy { get; set; } = false;
    public bool CanViewEnergyReports { get; set; } = false;

    // System permissions
    public bool CanManageUsers { get; set; } = false;
    public bool CanViewSystemLogs { get; set; } = false;

    public DateTime CreatedDate { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedDate { get; set; } = DateTime.UtcNow;
}
