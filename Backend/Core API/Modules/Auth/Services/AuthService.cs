/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Auth.DTOs;
using Agromind_Core_API.Modules.Auth.Entities;
using Agromind_Core_API.Modules.Auth.Services.Interfaces;
using Microsoft.AspNetCore.Identity;
using Agromind_Core_API.Common.Services;
using Microsoft.Extensions.Configuration;

namespace Agromind_Core_API.Modules.Auth.Services;

/// <summary>
/// Core authentication service: register, login, email confirmation, password management
/// </summary>
public class AuthService : IAuthService
{
    private readonly UserManager<AppUser> _userManager;
    private readonly IRateLimitService _rateLimitService;
    private readonly IEmailSender _emailSender;
    private readonly IConfiguration _configuration;

    public AuthService(
        UserManager<AppUser> userManager,
        IRateLimitService rateLimitService,
        IEmailSender emailSender,
        IConfiguration configuration)
    {
        _userManager = userManager ?? throw new ArgumentNullException(nameof(userManager));
        _rateLimitService = rateLimitService ?? throw new ArgumentNullException(nameof(rateLimitService));
        _emailSender = emailSender ?? throw new ArgumentNullException(nameof(emailSender));
        _configuration = configuration ?? throw new ArgumentNullException(nameof(configuration));
    }

    // ── Register ──────────────────────────────────────────────────────────────

    public async Task<(bool Success, IEnumerable<IdentityError> Errors)> RegisterUserAsync(
        RegisterDto model, string? ipAddress = null)
    {
        if (!string.IsNullOrEmpty(ipAddress))
        {
            var (allowed, info) = await _rateLimitService.CheckRegistrationAttemptsAsync(ipAddress);
            if (!allowed)
                return (false, [new IdentityError
                {
                    Description = $"Too many registration attempts. Try again in {info.TimeUntilReset.TotalMinutes:F0} minutes."
                }]);
        }

        var existingUser = await _userManager.FindByEmailAsync(model.Email);
        if (existingUser != null)
            return (false, [new IdentityError { Description = "An account with this email already exists." }]);

        var user = new AppUser
        {
            FirstName = model.FirstName,
            LastName = model.LastName,
            UserName = model.Email,
            Email = model.Email,
            PhoneNumber = model.PhoneNumber,
            CreatedDate = DateTime.UtcNow
        };

        var result = await _userManager.CreateAsync(user, model.Password);

        if (!result.Succeeded)
            return (false, result.Errors);

        // Assign default role
        await _userManager.AddToRoleAsync(user, "User");

        if (!string.IsNullOrEmpty(ipAddress))
            await _rateLimitService.ResetRateLimitAsync(ipAddress, "register");

        return (true, Enumerable.Empty<IdentityError>());
    }

    // ── Login ─────────────────────────────────────────────────────────────────

    public async Task<(bool Success, string Message, AppUser User, bool SessionsInvalidated)> LoginAsync(
        LoginWithDeviceDto model)
    {
        var (allowed, info) = await _rateLimitService.CheckLoginAttemptsAsync(model.Email);
        if (!allowed)
            return (false, $"Too many login attempts. Try again in {info.TimeUntilReset.TotalMinutes:F0} minutes.", null!, false);

        var user = await _userManager.FindByEmailAsync(model.Email);
        if (user == null)
            return (false, "Invalid credentials", null!, false);

        if (!await _userManager.CheckPasswordAsync(user, model.Password))
            return (false, "Invalid credentials", null!, false);

        if (!user.EmailConfirmed)
            return (false, "Please confirm your email before logging in.", null!, false);

        if (!user.IsActive)
            return (false, "Your account has been deactivated. Please contact support.", null!, false);

        await _rateLimitService.ResetRateLimitAsync(model.Email, "login");
        return (true, "Login successful", user, false);
    }

    // ── Email Confirmation ────────────────────────────────────────────────────

    public async Task<string> GenerateEmailConfirmationTokenAsync(AppUser user)
        => await _userManager.GenerateEmailConfirmationTokenAsync(user);

    public async Task<(bool Success, string Message)> ConfirmEmailAsync(string userIdOrEmail, string token)
    {
        if (string.IsNullOrWhiteSpace(userIdOrEmail))
            return (false, "User identifier is required");

        var user = userIdOrEmail.Contains('@')
            ? await _userManager.FindByEmailAsync(userIdOrEmail)
            : await _userManager.FindByIdAsync(userIdOrEmail);

        if (user == null)
            return (false, "User not found");

        var result = await _userManager.ConfirmEmailAsync(user, token);
        return (result.Succeeded, result.Succeeded ? "Email confirmed successfully" : "Email confirmation failed");
    }

    public async Task<(bool Success, string Message)> ResendEmailConfirmationAsync(
        string email, string? ipAddress = null)
    {
        var identifier = ipAddress ?? email;
        var (allowed, info) = await _rateLimitService.CheckEmailConfirmationAttemptsAsync(identifier);
        if (!allowed)
            return (false, $"Too many email confirmation attempts. Try again in {info.TimeUntilReset.TotalMinutes:F0} minutes.");

        var user = await _userManager.FindByEmailAsync(email);
        if (user == null)
            return (false, "User not found");

        if (user.EmailConfirmed)
            return (false, "Email is already confirmed");

        var token = await _userManager.GenerateEmailConfirmationTokenAsync(user);
        var frontendUrl = _configuration["FrontendBaseUrl"] ?? "http://localhost:3000";
        var confirmLink = $"{frontendUrl.TrimEnd('/')}/verify-email?userId={user.Id}&token={Uri.EscapeDataString(token)}";

        var subject = "Confirm Your Agromind Account";
        var body = _emailSender.BuildTemplate(
            "Confirm Email",
            "Welcome back to Agromind!",
            $"Please enter the following 6-digit verification code in the app:<br/>" +
            $"<div style='font-size:32px; font-weight:bold; letter-spacing:5px; text-align:center; color:#6EC84A; margin:25px 0;'>{token}</div>" +
            $"Or click the button below to confirm automatically:",
            "Confirm Email",
            confirmLink
        );

        await _emailSender.SendAsync(user.Email!, subject, body);

        await _rateLimitService.ResetRateLimitAsync(identifier, "email-confirmation");
        return (true, "A confirmation link has been sent to your email. Please check your inbox.");
    }

    public async Task<bool> IsEmailConfirmedAsync(string userId)
    {
        var user = await _userManager.FindByIdAsync(userId);
        return user?.EmailConfirmed ?? false;
    }

    // ── Password Management ───────────────────────────────────────────────────

    public async Task<(bool Success, string Message)> ForgotPasswordAsync(
        string email, string resetLink, string? ipAddress = null)
    {
        var identifier = ipAddress ?? email;
        var (allowed, info) = await _rateLimitService.CheckPasswordResetAttemptsAsync(identifier);
        if (!allowed)
            return (false, $"Too many password reset attempts. Try again in {info.TimeUntilReset.TotalMinutes:F0} minutes.");

        var user = await _userManager.FindByEmailAsync(email);
        if (user == null)
            return (false, "If this email exists, a reset link has been sent.");

        var token = await _userManager.GeneratePasswordResetTokenAsync(user);
        var encodedToken = Uri.EscapeDataString(token);
        var fullLink = $"{resetLink}?email={Uri.EscapeDataString(email)}&token={encodedToken}";

        var subject = "Reset Your Agromind Password";
        var body = _emailSender.BuildTemplate(
            "Reset Password",
            "Reset Your Password",
            $"We received a request to reset your password. Please enter the following 6-digit reset code in the app:<br/>" +
            $"<div style='font-size:32px; font-weight:bold; letter-spacing:5px; text-align:center; color:#6EC84A; margin:25px 0;'>{token}</div>" +
            $"Or click the button below to reset automatically:",
            "Reset Password",
            fullLink
        );

        await _emailSender.SendAsync(user.Email!, subject, body);

        await _rateLimitService.ResetRateLimitAsync(identifier, "password-reset");
        return (true, "If this email exists, a password reset link has been sent.");
    }

    public async Task<(bool Success, IEnumerable<IdentityError> Errors)> ResetPasswordAsync(
        ResetPasswordDto model, string? ipAddress = null)
    {
        var identifier = ipAddress ?? model.Email;
        var (allowed, info) = await _rateLimitService.CheckPasswordResetAttemptsAsync(identifier);
        if (!allowed)
            return (false, [new IdentityError
            {
                Description = $"Too many password reset attempts. Try again in {info.TimeUntilReset.TotalMinutes:F0} minutes."
            }]);

        var user = await _userManager.FindByEmailAsync(model.Email);
        if (user == null)
            return (false, [new IdentityError { Description = "User not found" }]);

        var result = await _userManager.ResetPasswordAsync(user, model.Token, model.NewPassword);
        if (result.Succeeded)
            await _rateLimitService.ResetRateLimitAsync(identifier, "password-reset");

        return (result.Succeeded, result.Errors);
    }

    public async Task<(bool Success, string Message)> ChangePasswordAsync(
        string userId, string oldPassword, string newPassword)
    {
        var user = await _userManager.FindByIdAsync(userId);
        if (user == null)
            return (false, "User not found");

        if (!await _userManager.CheckPasswordAsync(user, oldPassword))
            return (false, "Current password is incorrect");

        var result = await _userManager.ChangePasswordAsync(user, oldPassword, newPassword);
        return (result.Succeeded,
            result.Succeeded
                ? "Password changed successfully"
                : string.Join("; ", result.Errors.Select(e => e.Description)));
    }
}
