/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
namespace Agromind_Core_API.Modules.Users.DTOs;

public sealed class RegularUserProfileDto
{
    public required int Id { get; init; }
    public required string UserId { get; init; }
    public required string FirstName { get; init; }
    public required string LastName { get; init; }
    public required string Email { get; init; }
    public string? PhoneNumber { get; init; }
    public string? Organization { get; init; }
    public string? Bio { get; init; }
    public string? ProfileImageUrl { get; init; }
    public required bool IsVerified { get; init; }
    public required DateTime CreatedDate { get; init; }
}

public sealed class UpdateRegularUserProfileDto
{
    public string? FirstName { get; set; }
    public string? LastName { get; set; }
    public string? PhoneNumber { get; set; }
    public string? Organization { get; set; }
    public string? Bio { get; set; }
}
