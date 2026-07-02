/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using System.ComponentModel.DataAnnotations;

namespace Agromind_Core_API.Modules.Auth.DTOs;

public class RegisterDto
{
    [Required, MaxLength(50)]
    public required string FirstName { get; set; }

    [Required, MaxLength(50)]
    public required string LastName { get; set; }

    [Required, EmailAddress]
    public required string Email { get; set; }

    [Required, MinLength(8, ErrorMessage = "Password must be at least 8 characters long")]
    public required string Password { get; set; }

    private string? _phoneNumber;

    [Phone]
    public string? PhoneNumber
    {
        get => _phoneNumber;
        set => _phoneNumber = string.IsNullOrWhiteSpace(value) ? null : value;
    }
}
