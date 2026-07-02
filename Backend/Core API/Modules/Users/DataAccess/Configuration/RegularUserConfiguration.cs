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
/// Entity Framework configuration for RegularUser
/// </summary>
public class RegularUserConfiguration : IEntityTypeConfiguration<RegularUser>
{
    public void Configure(EntityTypeBuilder<RegularUser> builder)
    {
        builder.ToTable("RegularUsers", "users");

        builder.HasKey(ru => ru.Id);

        builder.Property(ru => ru.Id)
            .IsRequired()
            .ValueGeneratedOnAdd();

        builder.Property(ru => ru.AppUserId)
            .IsRequired()
            .HasMaxLength(450);

        builder.HasOne(ru => ru.AppUser)
            .WithMany()
            .HasForeignKey(ru => ru.AppUserId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasIndex(ru => ru.AppUserId)
            .IsUnique();

        builder.Property(ru => ru.Organization)
            .HasMaxLength(100);

        builder.Property(ru => ru.Bio)
            .HasMaxLength(500);

        builder.Property(ru => ru.ProfileImageUrl)
            .HasMaxLength(500);

        builder.Property(ru => ru.IsVerified)
            .IsRequired()
            .HasDefaultValue(false);

        builder.Property(ru => ru.CreatedDate)
            .IsRequired();

        builder.Property(ru => ru.UpdatedDate)
            .IsRequired();

        builder.HasIndex(ru => ru.CreatedDate);
    }
}
