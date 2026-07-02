/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
namespace Agromind_Core_API.Modules.Users.DTOs;

public sealed class UserProfileDto
{
    public required string Id { get; init; }
    public required string UserName { get; init; }
    public required string FirstName { get; init; }
    public required string LastName { get; init; }
    public required string FullName { get; init; }
    public required string Email { get; init; }
    public string? PhoneNumber { get; init; }
    public required IReadOnlyList<string> Roles { get; init; }
    public required bool IsActive { get; init; }
    public required DateTime CreatedDate { get; init; }
}