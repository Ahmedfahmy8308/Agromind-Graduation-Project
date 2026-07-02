/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Auth.Entities;
using System.ComponentModel.DataAnnotations;

namespace Agromind_Core_API.Modules.Users.Entities;

/// <summary>
/// Regular user entity for farmers/fishermen with profile information
/// </summary>
public class RegularUser
{
    public int Id { get; set; }

    [Required]
    [MaxLength(450)]
    public required string AppUserId { get; set; }

    public AppUser AppUser { get; set; } = null!;

    [MaxLength(100)]
    public string? Organization { get; set; }

    [MaxLength(500)]
    public string? Bio { get; set; }

    [MaxLength(500)]
    public string? ProfileImageUrl { get; set; }

    public bool IsVerified { get; set; } = false;

    public DateTime CreatedDate { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedDate { get; set; } = DateTime.UtcNow;
}
