/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Modules.Users.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Agromind_Core_API.Modules.Users.DataAccess.Configuration;

/// <summary>
/// Entity Framework configuration for AdminUser
/// </summary>
public class AdminUserConfiguration : IEntityTypeConfiguration<AdminUser>
{
    public void Configure(EntityTypeBuilder<AdminUser> builder)
    {
        builder.ToTable("AdminUsers", "users");

        builder.HasKey(au => au.Id);

        builder.Property(au => au.Id)
            .IsRequired()
            .ValueGeneratedOnAdd();

        builder.Property(au => au.AppUserId)
            .IsRequired()
            .HasMaxLength(450);

        builder.HasOne(au => au.AppUser)
            .WithMany()
            .HasForeignKey(au => au.AppUserId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasIndex(au => au.AppUserId)
            .IsUnique();

        // Configure permission properties with defaults
        var permissions = new[]
        {
            nameof(AdminUser.CanManageAquaculture),
            nameof(AdminUser.CanViewAquacultureReports),
            nameof(AdminUser.CanManageAgriculture),
            nameof(AdminUser.CanViewAgricultureReports),
            nameof(AdminUser.CanManageWeather),
            nameof(AdminUser.CanViewWeatherReports),
            nameof(AdminUser.CanManageEnergy),
            nameof(AdminUser.CanViewEnergyReports),
            nameof(AdminUser.CanManageUsers),
            nameof(AdminUser.CanViewSystemLogs)
        };

        foreach (var permission in permissions)
        {
            builder.Property(permission)
                .IsRequired()
                .HasDefaultValue(false);
        }

        builder.Property(au => au.CreatedDate)
            .IsRequired();

        builder.Property(au => au.UpdatedDate)
            .IsRequired();

        builder.HasIndex(au => au.CreatedDate);
    }
}
