/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Auth.DTOs;
using Agromind_Core_API.Modules.Auth.Entities;
using Microsoft.AspNetCore.Identity;

namespace Agromind_Core_API.Modules.Auth.Services.Interfaces;

public interface IAuthService
{
    Task<(bool Success, IEnumerable<IdentityError> Errors)> RegisterUserAsync(RegisterDto model, string? ipAddress = null);
    Task<(bool Success, string Message, AppUser User, bool SessionsInvalidated)> LoginAsync(LoginWithDeviceDto model);
    Task<string> GenerateEmailConfirmationTokenAsync(AppUser user);
    Task<(bool Success, string Message)> ConfirmEmailAsync(string userId, string token);
    Task<(bool Success, string Message)> ForgotPasswordAsync(string email, string resetLink, string? ipAddress = null);
    Task<(bool Success, IEnumerable<IdentityError> Errors)> ResetPasswordAsync(ResetPasswordDto model, string? ipAddress = null);
    Task<(bool Success, string Message)> ChangePasswordAsync(string userId, string oldPassword, string newPassword);
    Task<bool> IsEmailConfirmedAsync(string userId);
    Task<(bool Success, string Message)> ResendEmailConfirmationAsync(string email, string? ipAddress = null);
}
