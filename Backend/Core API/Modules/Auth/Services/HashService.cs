/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using System.Security.Cryptography;
using System.Text;

namespace Agromind_Core_API.Modules.Auth.Services;

/// <summary>
/// Provides secure hashing and random token generation for refresh tokens
/// </summary>
public class HashService
{
    /// <summary>Hashes a refresh token using SHA-256</summary>
    public string HashRefreshToken(string refreshToken)
    {
        if (string.IsNullOrEmpty(refreshToken))
            throw new ArgumentException("Refresh token cannot be null or empty", nameof(refreshToken));

        using var sha256 = SHA256.Create();
        var hashedBytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(refreshToken));
        return Convert.ToBase64String(hashedBytes);
    }

    /// <summary>Verifies a refresh token against its stored hash</summary>
    public bool VerifyRefreshToken(string refreshToken, string hashedToken)
    {
        if (string.IsNullOrEmpty(refreshToken) || string.IsNullOrEmpty(hashedToken))
            return false;

        try
        {
            var computedHash = HashRefreshToken(refreshToken);
            return computedHash.Equals(hashedToken, StringComparison.Ordinal);
        }
        catch
        {
            return false;
        }
    }

    /// <summary>Generates a cryptographically secure random refresh token (Base64, 32 bytes)</summary>
    public string GenerateSecureRefreshToken(int length = 32)
    {
        var randomBytes = new byte[length];
        using var rng = RandomNumberGenerator.Create();
        rng.GetBytes(randomBytes);
        return Convert.ToBase64String(randomBytes);
    }

    /// <summary>Generates a unique session identifier</summary>
    public Guid GenerateSessionId() => Guid.NewGuid();
}
