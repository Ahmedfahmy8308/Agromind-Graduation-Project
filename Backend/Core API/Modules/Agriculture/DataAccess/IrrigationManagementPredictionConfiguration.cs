/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Modules.Agriculture.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Agromind_Core_API.Modules.Agriculture.DataAccess;

public class IrrigationManagementPredictionConfiguration : IEntityTypeConfiguration<IrrigationManagementPrediction>
{
    public void Configure(EntityTypeBuilder<IrrigationManagementPrediction> builder)
    {
        builder.ToTable("IrrigationManagementPredictions", "Agriculture");
        builder.HasKey(x => x.Id);
        builder.Property(x => x.UserId).IsRequired().HasMaxLength(450);
        builder.Property(x => x.AiResultJson).IsRequired();
        builder.Property(x => x.CropName).HasMaxLength(200);

        builder.HasOne(x => x.User).WithMany().HasForeignKey(x => x.UserId).OnDelete(DeleteBehavior.Cascade);
    }
}
