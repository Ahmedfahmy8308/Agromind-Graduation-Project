/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Auth.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Agromind_Core_API.Modules.Auth.DataAccess.Configuration;

/// <summary>EF Core table and index configuration for AppUser</summary>
public class AppUserConfiguration : IEntityTypeConfiguration<AppUser>
{
    public void Configure(EntityTypeBuilder<AppUser> builder)
    {
        builder.ToTable("AspNetUsers", "auth");

        builder.HasIndex(u => u.RefreshToken)
            .HasFilter("\"RefreshToken\" IS NOT NULL")
            .HasDatabaseName("IX_AspNetUsers_RefreshToken");

        builder.HasIndex(u => u.RefreshTokenExpiryTime)
            .HasDatabaseName("IX_AspNetUsers_RefreshTokenExpiryTime");

        builder.HasIndex(u => u.IsActive)
            .HasDatabaseName("IX_AspNetUsers_IsActive");
    }
}
