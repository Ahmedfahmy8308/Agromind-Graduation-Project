/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Modules.Weather.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Agromind_Core_API.Modules.Weather.DataAccess;

public class RainfallIntensityPredictionPredictionConfiguration : IEntityTypeConfiguration<RainfallIntensityPredictionPrediction>
{
    public void Configure(EntityTypeBuilder<RainfallIntensityPredictionPrediction> builder)
    {
        builder.ToTable("RainfallIntensityPredictionPredictions", "Weather");
        builder.HasKey(x => x.Id);
        builder.Property(x => x.UserId).IsRequired().HasMaxLength(450);
        builder.Property(x => x.AiResultJson).IsRequired();

        builder.HasOne(x => x.User).WithMany().HasForeignKey(x => x.UserId).OnDelete(DeleteBehavior.Cascade);
    }
}
