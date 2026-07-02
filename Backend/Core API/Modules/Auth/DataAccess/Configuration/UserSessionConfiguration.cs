/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Auth.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Agromind_Core_API.Modules.Auth.DataAccess.Configuration;

/// <summary>EF Core table, property, and index configuration for UserSession</summary>
public class UserSessionConfiguration : IEntityTypeConfiguration<UserSession>
{
    public void Configure(EntityTypeBuilder<UserSession> builder)
    {
        builder.ToTable("UserSessions", "auth");

        builder.HasKey(x => x.Id);

        builder.Property(x => x.Id)
            .IsRequired()
            .ValueGeneratedNever();

        builder.Property(x => x.UserId)
            .IsRequired()
            .HasMaxLength(450);

        builder.Property(x => x.RefreshTokenHash)
            .IsRequired()
            .HasMaxLength(256);

        builder.Property(x => x.IpAddress)
            .HasMaxLength(45)
            .IsRequired(false);

        builder.Property(x => x.UserAgent)
            .HasMaxLength(500)
            .IsRequired(false);

        builder.Property(x => x.DeviceName)
            .HasMaxLength(200)
            .IsRequired(false);

        builder.Property(x => x.Browser)
            .HasMaxLength(200)
            .IsRequired(false);

        builder.Property(x => x.OperatingSystem)
            .HasMaxLength(200)
            .IsRequired(false);

        builder.Property(x => x.Location)
            .HasMaxLength(200)
            .IsRequired(false);

        builder.Property(x => x.CreatedAt)
            .IsRequired()
            .HasDefaultValueSql("NOW()");

        builder.Property(x => x.LastUsedAt)
            .IsRequired()
            .HasDefaultValueSql("NOW()");

        builder.Property(x => x.ExpiresAt)
            .IsRequired();

        builder.Property(x => x.IsActive)
            .IsRequired()
            .HasDefaultValue(true);

        builder.Property(x => x.RevokedAt)
            .IsRequired(false);

        builder.Property(x => x.RevokedBy)
            .HasMaxLength(100)
            .IsRequired(false);

        builder.Property(x => x.RevocationReason)
            .HasMaxLength(200)
            .IsRequired(false);

        // Relationship
        builder.HasOne(x => x.User)
            .WithMany()
            .HasForeignKey(x => x.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        // Indexes
        builder.HasIndex(x => x.UserId)
            .HasDatabaseName("IX_UserSessions_UserId");

        builder.HasIndex(x => new { x.UserId, x.IsActive, x.ExpiresAt })
            .HasDatabaseName("IX_UserSessions_UserId_IsActive_ExpiresAt");

        builder.HasIndex(x => x.ExpiresAt)
            .HasDatabaseName("IX_UserSessions_ExpiresAt");

        builder.HasIndex(x => new { x.IsActive, x.ExpiresAt })
            .HasDatabaseName("IX_UserSessions_IsActive_ExpiresAt");

        // Unique constraint prevents token reuse across sliding window rotation
        builder.HasIndex(x => x.RefreshTokenHash)
            .IsUnique()
            .HasDatabaseName("UX_UserSessions_RefreshTokenHash");
    }
}
