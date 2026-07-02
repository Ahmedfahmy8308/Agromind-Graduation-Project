/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using System.ComponentModel.DataAnnotations;

namespace Agromind_Core_API.Modules.Users.DTOs;

public sealed class UpdateUserRoleDto
{
    [Required]
    public string Role { get; set; } = string.Empty;
}