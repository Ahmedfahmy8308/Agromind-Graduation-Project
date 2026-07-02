// © 2025–2026 Agromind Team

using Agromind_Core_API.Modules.Agriculture.Entities;
using Agromind_Core_API.Modules.Aquaculture.Entities;
using Agromind_Core_API.Modules.Auth.Entities;
using Agromind_Core_API.Modules.Energy.Entities;
using Agromind_Core_API.Modules.LLM.Entities;
using Agromind_Core_API.Modules.Users.Entities;
using Agromind_Core_API.Modules.Weather.Entities;
using Microsoft.AspNetCore.Identity.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore;

namespace Agromind_Core_API.Data;

public class AppDbContext : IdentityDbContext<AppUser>
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options) { }

    // ── Auth ──────────────────────────────────────────────────────────────────
    public DbSet<UserSession> UserSessions => Set<UserSession>();

    // ── Agriculture ───────────────────────────────────────────────────────────
    public DbSet<CropDiseaseDetectionPrediction> CropDiseaseDetectionPredictions => Set<CropDiseaseDetectionPrediction>();
    public DbSet<CropRecommendationPrediction> CropRecommendationPredictions => Set<CropRecommendationPrediction>();
    public DbSet<CropYieldPredictionPrediction> CropYieldPredictionPredictions => Set<CropYieldPredictionPrediction>();
    public DbSet<FertilizerOptimizationPrediction> FertilizerOptimizationPredictions => Set<FertilizerOptimizationPrediction>();
    public DbSet<FruitRipenessPredictionPrediction> FruitRipenessPredictionPredictions => Set<FruitRipenessPredictionPrediction>();
    public DbSet<FruitTypePredictionPrediction> FruitTypePredictionPredictions => Set<FruitTypePredictionPrediction>();
    public DbSet<IrrigationManagementPrediction> IrrigationManagementPredictions => Set<IrrigationManagementPrediction>();

    // ── Aquaculture ───────────────────────────────────────────────────────────
    public DbSet<FishDiseaseDetectionPrediction> FishDiseaseDetectionPredictions => Set<FishDiseaseDetectionPrediction>();
    public DbSet<FishGrowthPredictionPrediction> FishGrowthPredictionPredictions => Set<FishGrowthPredictionPrediction>();
    public DbSet<FishTypeDetectionPrediction> FishTypeDetectionPredictions => Set<FishTypeDetectionPrediction>();
    public DbSet<ShrimpDiseaseDetectionPrediction> ShrimpDiseaseDetectionPredictions => Set<ShrimpDiseaseDetectionPrediction>();
    public DbSet<WaterQualityPredictionPrediction> WaterQualityPredictionPredictions => Set<WaterQualityPredictionPrediction>();    public DbSet<FishStockEliminationPrediction> FishStockEliminationPredictions => Set<FishStockEliminationPrediction>();
    public DbSet<ShrimpStockEliminationPrediction> ShrimpStockEliminationPredictions => Set<ShrimpStockEliminationPrediction>();
    // ── Weather ───────────────────────────────────────────────────────────────
    public DbSet<DroughtRiskPredictionPrediction> DroughtRiskPredictionPredictions => Set<DroughtRiskPredictionPrediction>();
    public DbSet<FloodProbabilityPredictionPrediction> FloodProbabilityPredictionPredictions => Set<FloodProbabilityPredictionPrediction>();
    public DbSet<RainfallIntensityPredictionPrediction> RainfallIntensityPredictionPredictions => Set<RainfallIntensityPredictionPrediction>();
    public DbSet<ShortTermWeatherPredictionPrediction> ShortTermWeatherPredictionPredictions => Set<ShortTermWeatherPredictionPrediction>();

    // ── Energy ────────────────────────────────────────────────────────────────
    public DbSet<EnergyConsumptionPrediction> EnergyConsumptionPredictions => Set<EnergyConsumptionPrediction>();
    public DbSet<SolarPowerForecastPrediction> SolarPowerForecastPredictions => Set<SolarPowerForecastPrediction>();

    // ── LLM ───────────────────────────────────────────────────────────────────
    public DbSet<Conversation> Conversations => Set<Conversation>();
    public DbSet<ChatMessage> ChatMessages => Set<ChatMessage>();

    // ── Users ─────────────────────────────────────────────────────────────────────
    public DbSet<RegularUser> RegularUsers => Set<RegularUser>();
    public DbSet<AdminUser> AdminUsers => Set<AdminUser>();

    protected override void OnModelCreating(ModelBuilder builder)
    {
        base.OnModelCreating(builder);

        // Map ASP.NET Core Identity tables to "auth" schema
        builder.Entity<AppUser>().ToTable("AspNetUsers", "auth");
        builder.Entity<Microsoft.AspNetCore.Identity.IdentityRole>().ToTable("AspNetRoles", "auth");
        builder.Entity<Microsoft.AspNetCore.Identity.IdentityUserRole<string>>().ToTable("AspNetUserRoles", "auth");
        builder.Entity<Microsoft.AspNetCore.Identity.IdentityUserClaim<string>>().ToTable("AspNetUserClaims", "auth");
        builder.Entity<Microsoft.AspNetCore.Identity.IdentityUserLogin<string>>().ToTable("AspNetUserLogins", "auth");
        builder.Entity<Microsoft.AspNetCore.Identity.IdentityRoleClaim<string>>().ToTable("AspNetRoleClaims", "auth");
        builder.Entity<Microsoft.AspNetCore.Identity.IdentityUserToken<string>>().ToTable("AspNetUserTokens", "auth");

        // Applies all IEntityTypeConfiguration<T> found in the assembly (Auth + future modules)
        builder.ApplyConfigurationsFromAssembly(typeof(AppDbContext).Assembly);
    }
}
