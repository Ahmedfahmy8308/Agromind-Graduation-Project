/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using System;
using Microsoft.EntityFrameworkCore.Migrations;
using Npgsql.EntityFrameworkCore.PostgreSQL.Metadata;

#nullable disable

namespace Agromind_Core_API.Data.Migrations
{
    /// <inheritdoc />
    public partial class InitialCreate : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.EnsureSchema(
                name: "users");

            migrationBuilder.EnsureSchema(
                name: "auth");

            migrationBuilder.EnsureSchema(
                name: "llm");

            migrationBuilder.CreateTable(
                name: "AspNetRoles",
                columns: table => new
                {
                    Id = table.Column<string>(type: "text", nullable: false),
                    Name = table.Column<string>(type: "character varying(256)", maxLength: 256, nullable: true),
                    NormalizedName = table.Column<string>(type: "character varying(256)", maxLength: 256, nullable: true),
                    ConcurrencyStamp = table.Column<string>(type: "text", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_AspNetRoles", x => x.Id);
                });

            migrationBuilder.CreateTable(
                name: "AspNetUsers",
                schema: "auth",
                columns: table => new
                {
                    Id = table.Column<string>(type: "text", nullable: false),
                    FirstName = table.Column<string>(type: "text", nullable: false),
                    LastName = table.Column<string>(type: "text", nullable: false),
                    IsActive = table.Column<bool>(type: "boolean", nullable: false),
                    CreatedDate = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                    RefreshToken = table.Column<string>(type: "text", nullable: true),
                    RefreshTokenExpiryTime = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                    LastLoginDate = table.Column<DateTime>(type: "timestamp with time zone", nullable: true),
                    LastLoginIpAddress = table.Column<string>(type: "text", nullable: true),
                    DeviceInfo = table.Column<string>(type: "text", nullable: true),
                    IsActiveSession = table.Column<bool>(type: "boolean", nullable: false),
                    SessionInvalidatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: true),
                    UserName = table.Column<string>(type: "character varying(256)", maxLength: 256, nullable: true),
                    NormalizedUserName = table.Column<string>(type: "character varying(256)", maxLength: 256, nullable: true),
                    Email = table.Column<string>(type: "character varying(256)", maxLength: 256, nullable: true),
                    NormalizedEmail = table.Column<string>(type: "character varying(256)", maxLength: 256, nullable: true),
                    EmailConfirmed = table.Column<bool>(type: "boolean", nullable: false),
                    PasswordHash = table.Column<string>(type: "text", nullable: true),
                    SecurityStamp = table.Column<string>(type: "text", nullable: true),
                    ConcurrencyStamp = table.Column<string>(type: "text", nullable: true),
                    PhoneNumber = table.Column<string>(type: "text", nullable: true),
                    PhoneNumberConfirmed = table.Column<bool>(type: "boolean", nullable: false),
                    TwoFactorEnabled = table.Column<bool>(type: "boolean", nullable: false),
                    LockoutEnd = table.Column<DateTimeOffset>(type: "timestamp with time zone", nullable: true),
                    LockoutEnabled = table.Column<bool>(type: "boolean", nullable: false),
                    AccessFailedCount = table.Column<int>(type: "integer", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_AspNetUsers", x => x.Id);
                });

            migrationBuilder.CreateTable(
                name: "AspNetRoleClaims",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    RoleId = table.Column<string>(type: "text", nullable: false),
                    ClaimType = table.Column<string>(type: "text", nullable: true),
                    ClaimValue = table.Column<string>(type: "text", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_AspNetRoleClaims", x => x.Id);
                    table.ForeignKey(
                        name: "FK_AspNetRoleClaims_AspNetRoles_RoleId",
                        column: x => x.RoleId,
                        principalTable: "AspNetRoles",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "AdminUsers",
                schema: "users",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    AppUserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    CanManageAquaculture = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    CanViewAquacultureReports = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    CanManageAgriculture = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    CanViewAgricultureReports = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    CanManageWeather = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    CanViewWeatherReports = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    CanManageEnergy = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    CanViewEnergyReports = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    CanManageUsers = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    CanViewSystemLogs = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    CreatedDate = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                    UpdatedDate = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_AdminUsers", x => x.Id);
                    table.ForeignKey(
                        name: "FK_AdminUsers_AspNetUsers_AppUserId",
                        column: x => x.AppUserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Agriculture_CropDiseaseDetectionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    ImageUrl = table.Column<string>(type: "text", nullable: true),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Agriculture_CropDiseaseDetectionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Agriculture_CropDiseaseDetectionPredictions_AspNetUsers_Use~",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Agriculture_CropRecommendationPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    N = table.Column<float>(type: "real", nullable: false),
                    P = table.Column<float>(type: "real", nullable: false),
                    K = table.Column<float>(type: "real", nullable: false),
                    Temperature = table.Column<float>(type: "real", nullable: false),
                    Humidity = table.Column<float>(type: "real", nullable: false),
                    Ph = table.Column<float>(type: "real", nullable: false),
                    Rainfall = table.Column<float>(type: "real", nullable: false),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Agriculture_CropRecommendationPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Agriculture_CropRecommendationPredictions_AspNetUsers_UserId",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Agriculture_CropYieldPredictionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    StateName = table.Column<string>(type: "text", nullable: false),
                    CropName = table.Column<string>(type: "text", nullable: false),
                    Season = table.Column<string>(type: "text", nullable: false),
                    Temperature = table.Column<float>(type: "real", nullable: false),
                    Humidity = table.Column<float>(type: "real", nullable: false),
                    SoilMoisture = table.Column<float>(type: "real", nullable: false),
                    Area = table.Column<float>(type: "real", nullable: false),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Agriculture_CropYieldPredictionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Agriculture_CropYieldPredictionPredictions_AspNetUsers_User~",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Agriculture_FertilizerOptimizationPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    Temperature = table.Column<float>(type: "real", nullable: false),
                    Humidity = table.Column<float>(type: "real", nullable: false),
                    Moisture = table.Column<float>(type: "real", nullable: false),
                    SoilType = table.Column<int>(type: "integer", nullable: false),
                    CropType = table.Column<int>(type: "integer", nullable: false),
                    Nitrogen = table.Column<float>(type: "real", nullable: false),
                    Potassium = table.Column<float>(type: "real", nullable: false),
                    Phosphorous = table.Column<float>(type: "real", nullable: false),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Agriculture_FertilizerOptimizationPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Agriculture_FertilizerOptimizationPredictions_AspNetUsers_U~",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Agriculture_FruitRipenessPredictionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    ImageUrl = table.Column<string>(type: "text", nullable: true),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Agriculture_FruitRipenessPredictionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Agriculture_FruitRipenessPredictionPredictions_AspNetUsers_~",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Agriculture_FruitTypePredictionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    ImageUrl = table.Column<string>(type: "text", nullable: true),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Agriculture_FruitTypePredictionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Agriculture_FruitTypePredictionPredictions_AspNetUsers_User~",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Agriculture_IrrigationManagementPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    CropType = table.Column<int>(type: "integer", nullable: false),
                    SoilType = table.Column<int>(type: "integer", nullable: false),
                    Temperature = table.Column<float>(type: "real", nullable: false),
                    Humidity = table.Column<float>(type: "real", nullable: false),
                    Moisture = table.Column<float>(type: "real", nullable: false),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Agriculture_IrrigationManagementPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Agriculture_IrrigationManagementPredictions_AspNetUsers_Use~",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Aquaculture_FishDiseaseDetectionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    ImageUrl = table.Column<string>(type: "text", nullable: true),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Aquaculture_FishDiseaseDetectionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Aquaculture_FishDiseaseDetectionPredictions_AspNetUsers_Use~",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Aquaculture_FishGrowthPredictionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    Weight = table.Column<float>(type: "real", nullable: false),
                    Length = table.Column<float>(type: "real", nullable: false),
                    Temperature = table.Column<float>(type: "real", nullable: false),
                    Do = table.Column<float>(type: "real", nullable: false),
                    Ph = table.Column<float>(type: "real", nullable: false),
                    Ammonia = table.Column<float>(type: "real", nullable: false),
                    Nitrate = table.Column<float>(type: "real", nullable: false),
                    FeedProvided = table.Column<float>(type: "real", nullable: false),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Aquaculture_FishGrowthPredictionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Aquaculture_FishGrowthPredictionPredictions_AspNetUsers_Use~",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Aquaculture_FishTypeDetectionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    ImageUrl = table.Column<string>(type: "text", nullable: true),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Aquaculture_FishTypeDetectionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Aquaculture_FishTypeDetectionPredictions_AspNetUsers_UserId",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Aquaculture_ShrimpDiseaseDetectionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    ImageUrl = table.Column<string>(type: "text", nullable: true),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Aquaculture_ShrimpDiseaseDetectionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Aquaculture_ShrimpDiseaseDetectionPredictions_AspNetUsers_U~",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Aquaculture_WaterQualityPredictionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    Ph = table.Column<float>(type: "real", nullable: false),
                    Temperature = table.Column<float>(type: "real", nullable: false),
                    Turbidity = table.Column<float>(type: "real", nullable: false),
                    Do = table.Column<float>(type: "real", nullable: false),
                    Nh3 = table.Column<float>(type: "real", nullable: false),
                    No2 = table.Column<float>(type: "real", nullable: false),
                    No3 = table.Column<float>(type: "real", nullable: false),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Aquaculture_WaterQualityPredictionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Aquaculture_WaterQualityPredictionPredictions_AspNetUsers_U~",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "AspNetUserClaims",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "text", nullable: false),
                    ClaimType = table.Column<string>(type: "text", nullable: true),
                    ClaimValue = table.Column<string>(type: "text", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_AspNetUserClaims", x => x.Id);
                    table.ForeignKey(
                        name: "FK_AspNetUserClaims_AspNetUsers_UserId",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "AspNetUserLogins",
                columns: table => new
                {
                    LoginProvider = table.Column<string>(type: "text", nullable: false),
                    ProviderKey = table.Column<string>(type: "text", nullable: false),
                    ProviderDisplayName = table.Column<string>(type: "text", nullable: true),
                    UserId = table.Column<string>(type: "text", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_AspNetUserLogins", x => new { x.LoginProvider, x.ProviderKey });
                    table.ForeignKey(
                        name: "FK_AspNetUserLogins_AspNetUsers_UserId",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "AspNetUserRoles",
                columns: table => new
                {
                    UserId = table.Column<string>(type: "text", nullable: false),
                    RoleId = table.Column<string>(type: "text", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_AspNetUserRoles", x => new { x.UserId, x.RoleId });
                    table.ForeignKey(
                        name: "FK_AspNetUserRoles_AspNetRoles_RoleId",
                        column: x => x.RoleId,
                        principalTable: "AspNetRoles",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                    table.ForeignKey(
                        name: "FK_AspNetUserRoles_AspNetUsers_UserId",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "AspNetUserTokens",
                columns: table => new
                {
                    UserId = table.Column<string>(type: "text", nullable: false),
                    LoginProvider = table.Column<string>(type: "text", nullable: false),
                    Name = table.Column<string>(type: "text", nullable: false),
                    Value = table.Column<string>(type: "text", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_AspNetUserTokens", x => new { x.UserId, x.LoginProvider, x.Name });
                    table.ForeignKey(
                        name: "FK_AspNetUserTokens_AspNetUsers_UserId",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Conversations",
                schema: "llm",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uuid", nullable: false),
                    UserId = table.Column<string>(type: "text", nullable: false),
                    ModuleContext = table.Column<string>(type: "character varying(50)", maxLength: 50, nullable: false, defaultValue: "general"),
                    Title = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: false, defaultValue: "New Conversation"),
                    MessageCount = table.Column<int>(type: "integer", nullable: false, defaultValue: 0),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                    UpdatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Conversations", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Conversations_AspNetUsers_UserId",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Energy_EnergyConsumptionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    InputJson = table.Column<string>(type: "text", nullable: false),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Energy_EnergyConsumptionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Energy_EnergyConsumptionPredictions_AspNetUsers_UserId",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Energy_SolarPowerForecastPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    InputJson = table.Column<string>(type: "text", nullable: false),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Energy_SolarPowerForecastPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Energy_SolarPowerForecastPredictions_AspNetUsers_UserId",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "RegularUsers",
                schema: "users",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    AppUserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    Organization = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: true),
                    Bio = table.Column<string>(type: "character varying(500)", maxLength: 500, nullable: true),
                    ProfileImageUrl = table.Column<string>(type: "character varying(500)", maxLength: 500, nullable: true),
                    IsVerified = table.Column<bool>(type: "boolean", nullable: false, defaultValue: false),
                    CreatedDate = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                    UpdatedDate = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_RegularUsers", x => x.Id);
                    table.ForeignKey(
                        name: "FK_RegularUsers_AspNetUsers_AppUserId",
                        column: x => x.AppUserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "UserSessions",
                schema: "auth",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uuid", nullable: false),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    RefreshTokenHash = table.Column<string>(type: "character varying(256)", maxLength: 256, nullable: false),
                    IpAddress = table.Column<string>(type: "character varying(45)", maxLength: 45, nullable: true),
                    UserAgent = table.Column<string>(type: "character varying(500)", maxLength: 500, nullable: true),
                    DeviceName = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: true),
                    Browser = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: true),
                    OperatingSystem = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: true),
                    Location = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false, defaultValueSql: "NOW()"),
                    LastUsedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false, defaultValueSql: "NOW()"),
                    ExpiresAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false),
                    IsActive = table.Column<bool>(type: "boolean", nullable: false, defaultValue: true),
                    RevokedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: true),
                    RevokedBy = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: true),
                    RevocationReason = table.Column<string>(type: "character varying(200)", maxLength: 200, nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_UserSessions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_UserSessions_AspNetUsers_UserId",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Weather_DroughtRiskPredictionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    Rh2m = table.Column<float>(type: "real", nullable: false),
                    T2mMax = table.Column<float>(type: "real", nullable: false),
                    T2mMin = table.Column<float>(type: "real", nullable: false),
                    T2m = table.Column<float>(type: "real", nullable: false),
                    Ws2m = table.Column<float>(type: "real", nullable: false),
                    AllskySfcSwDwn = table.Column<float>(type: "real", nullable: false),
                    Prectotcorr = table.Column<float>(type: "real", nullable: false),
                    Spei = table.Column<float>(type: "real", nullable: false),
                    Latitude = table.Column<float>(type: "real", nullable: false),
                    Longitude = table.Column<float>(type: "real", nullable: false),
                    Month = table.Column<int>(type: "integer", nullable: false),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Weather_DroughtRiskPredictionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Weather_DroughtRiskPredictionPredictions_AspNetUsers_UserId",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Weather_FloodProbabilityPredictionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    MonsoonIntensity = table.Column<float>(type: "real", nullable: false),
                    TopographyDrainage = table.Column<float>(type: "real", nullable: false),
                    RiverManagement = table.Column<float>(type: "real", nullable: false),
                    Deforestation = table.Column<float>(type: "real", nullable: false),
                    Urbanization = table.Column<float>(type: "real", nullable: false),
                    ClimateChange = table.Column<float>(type: "real", nullable: false),
                    DamsQuality = table.Column<float>(type: "real", nullable: false),
                    Siltation = table.Column<float>(type: "real", nullable: false),
                    AgriculturalPractices = table.Column<float>(type: "real", nullable: false),
                    Encroachments = table.Column<float>(type: "real", nullable: false),
                    IneffectiveDisasterPreparedness = table.Column<float>(type: "real", nullable: false),
                    DrainageSystems = table.Column<float>(type: "real", nullable: false),
                    CoastalVulnerability = table.Column<float>(type: "real", nullable: false),
                    Landslides = table.Column<float>(type: "real", nullable: false),
                    Watersheds = table.Column<float>(type: "real", nullable: false),
                    DeterioratingInfrastructure = table.Column<float>(type: "real", nullable: false),
                    PopulationScore = table.Column<float>(type: "real", nullable: false),
                    WetlandLoss = table.Column<float>(type: "real", nullable: false),
                    InadequatePlanning = table.Column<float>(type: "real", nullable: false),
                    PoliticalFactors = table.Column<float>(type: "real", nullable: false),
                    AspectRatio = table.Column<float>(type: "real", nullable: false),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Weather_FloodProbabilityPredictionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Weather_FloodProbabilityPredictionPredictions_AspNetUsers_U~",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Weather_RainfallIntensityPredictionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    Year = table.Column<int>(type: "integer", nullable: false),
                    Month = table.Column<int>(type: "integer", nullable: false),
                    Day = table.Column<int>(type: "integer", nullable: false),
                    Temperature = table.Column<float>(type: "real", nullable: false),
                    RelativeHumidity = table.Column<float>(type: "real", nullable: false),
                    SpecificHumidity = table.Column<float>(type: "real", nullable: false),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Weather_RainfallIntensityPredictionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Weather_RainfallIntensityPredictionPredictions_AspNetUsers_~",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Weather_ShortTermWeatherPredictionPredictions",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    UserId = table.Column<string>(type: "character varying(450)", maxLength: 450, nullable: false),
                    InputJson = table.Column<string>(type: "text", nullable: false),
                    AiResultJson = table.Column<string>(type: "text", nullable: false),
                    LlmEnhancement = table.Column<string>(type: "text", nullable: true),
                    CreatedAt = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Weather_ShortTermWeatherPredictionPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_Weather_ShortTermWeatherPredictionPredictions_AspNetUsers_U~",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "ChatMessages",
                schema: "llm",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    ConversationId = table.Column<Guid>(type: "uuid", nullable: false),
                    MessageType = table.Column<string>(type: "character varying(20)", maxLength: 20, nullable: false, defaultValue: "text"),
                    UserMessage = table.Column<string>(type: "text", nullable: false),
                    UserPayloadJson = table.Column<string>(type: "jsonb", nullable: true),
                    BotResponse = table.Column<string>(type: "text", nullable: false),
                    BotPayloadJson = table.Column<string>(type: "jsonb", nullable: true),
                    AttachmentUrlsJson = table.Column<string>(type: "jsonb", nullable: true),
                    SourcesJson = table.Column<string>(type: "jsonb", nullable: true),
                    Confidence = table.Column<double>(type: "double precision", nullable: true),
                    Timestamp = table.Column<DateTime>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ChatMessages", x => x.Id);
                    table.ForeignKey(
                        name: "FK_ChatMessages_Conversations_ConversationId",
                        column: x => x.ConversationId,
                        principalSchema: "llm",
                        principalTable: "Conversations",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateIndex(
                name: "IX_AdminUsers_AppUserId",
                schema: "users",
                table: "AdminUsers",
                column: "AppUserId",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_AdminUsers_CreatedDate",
                schema: "users",
                table: "AdminUsers",
                column: "CreatedDate");

            migrationBuilder.CreateIndex(
                name: "IX_Agriculture_CropDiseaseDetectionPredictions_UserId",
                table: "Agriculture_CropDiseaseDetectionPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Agriculture_CropRecommendationPredictions_UserId",
                table: "Agriculture_CropRecommendationPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Agriculture_CropYieldPredictionPredictions_UserId",
                table: "Agriculture_CropYieldPredictionPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Agriculture_FertilizerOptimizationPredictions_UserId",
                table: "Agriculture_FertilizerOptimizationPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Agriculture_FruitRipenessPredictionPredictions_UserId",
                table: "Agriculture_FruitRipenessPredictionPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Agriculture_FruitTypePredictionPredictions_UserId",
                table: "Agriculture_FruitTypePredictionPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Agriculture_IrrigationManagementPredictions_UserId",
                table: "Agriculture_IrrigationManagementPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Aquaculture_FishDiseaseDetectionPredictions_UserId",
                table: "Aquaculture_FishDiseaseDetectionPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Aquaculture_FishGrowthPredictionPredictions_UserId",
                table: "Aquaculture_FishGrowthPredictionPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Aquaculture_FishTypeDetectionPredictions_UserId",
                table: "Aquaculture_FishTypeDetectionPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Aquaculture_ShrimpDiseaseDetectionPredictions_UserId",
                table: "Aquaculture_ShrimpDiseaseDetectionPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Aquaculture_WaterQualityPredictionPredictions_UserId",
                table: "Aquaculture_WaterQualityPredictionPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_AspNetRoleClaims_RoleId",
                table: "AspNetRoleClaims",
                column: "RoleId");

            migrationBuilder.CreateIndex(
                name: "RoleNameIndex",
                table: "AspNetRoles",
                column: "NormalizedName",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_AspNetUserClaims_UserId",
                table: "AspNetUserClaims",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_AspNetUserLogins_UserId",
                table: "AspNetUserLogins",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_AspNetUserRoles_RoleId",
                table: "AspNetUserRoles",
                column: "RoleId");

            migrationBuilder.CreateIndex(
                name: "EmailIndex",
                schema: "auth",
                table: "AspNetUsers",
                column: "NormalizedEmail");

            migrationBuilder.CreateIndex(
                name: "IX_AspNetUsers_IsActive",
                schema: "auth",
                table: "AspNetUsers",
                column: "IsActive");

            migrationBuilder.CreateIndex(
                name: "IX_AspNetUsers_RefreshToken",
                schema: "auth",
                table: "AspNetUsers",
                column: "RefreshToken",
                filter: "\"RefreshToken\" IS NOT NULL");

            migrationBuilder.CreateIndex(
                name: "IX_AspNetUsers_RefreshTokenExpiryTime",
                schema: "auth",
                table: "AspNetUsers",
                column: "RefreshTokenExpiryTime");

            migrationBuilder.CreateIndex(
                name: "UserNameIndex",
                schema: "auth",
                table: "AspNetUsers",
                column: "NormalizedUserName",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_ChatMessages_ConversationId",
                schema: "llm",
                table: "ChatMessages",
                column: "ConversationId");

            migrationBuilder.CreateIndex(
                name: "IX_ChatMessages_Timestamp",
                schema: "llm",
                table: "ChatMessages",
                column: "Timestamp");

            migrationBuilder.CreateIndex(
                name: "IX_Conversations_UpdatedAt",
                schema: "llm",
                table: "Conversations",
                column: "UpdatedAt");

            migrationBuilder.CreateIndex(
                name: "IX_Conversations_UserId",
                schema: "llm",
                table: "Conversations",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Conversations_UserId_ModuleContext",
                schema: "llm",
                table: "Conversations",
                columns: new[] { "UserId", "ModuleContext" });

            migrationBuilder.CreateIndex(
                name: "IX_Energy_EnergyConsumptionPredictions_UserId",
                table: "Energy_EnergyConsumptionPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Energy_SolarPowerForecastPredictions_UserId",
                table: "Energy_SolarPowerForecastPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_RegularUsers_AppUserId",
                schema: "users",
                table: "RegularUsers",
                column: "AppUserId",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_RegularUsers_CreatedDate",
                schema: "users",
                table: "RegularUsers",
                column: "CreatedDate");

            migrationBuilder.CreateIndex(
                name: "IX_UserSessions_ExpiresAt",
                schema: "auth",
                table: "UserSessions",
                column: "ExpiresAt");

            migrationBuilder.CreateIndex(
                name: "IX_UserSessions_IsActive_ExpiresAt",
                schema: "auth",
                table: "UserSessions",
                columns: new[] { "IsActive", "ExpiresAt" });

            migrationBuilder.CreateIndex(
                name: "IX_UserSessions_UserId",
                schema: "auth",
                table: "UserSessions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_UserSessions_UserId_IsActive_ExpiresAt",
                schema: "auth",
                table: "UserSessions",
                columns: new[] { "UserId", "IsActive", "ExpiresAt" });

            migrationBuilder.CreateIndex(
                name: "UX_UserSessions_RefreshTokenHash",
                schema: "auth",
                table: "UserSessions",
                column: "RefreshTokenHash",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_Weather_DroughtRiskPredictionPredictions_UserId",
                table: "Weather_DroughtRiskPredictionPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Weather_FloodProbabilityPredictionPredictions_UserId",
                table: "Weather_FloodProbabilityPredictionPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Weather_RainfallIntensityPredictionPredictions_UserId",
                table: "Weather_RainfallIntensityPredictionPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_Weather_ShortTermWeatherPredictionPredictions_UserId",
                table: "Weather_ShortTermWeatherPredictionPredictions",
                column: "UserId");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "AdminUsers",
                schema: "users");

            migrationBuilder.DropTable(
                name: "Agriculture_CropDiseaseDetectionPredictions");

            migrationBuilder.DropTable(
                name: "Agriculture_CropRecommendationPredictions");

            migrationBuilder.DropTable(
                name: "Agriculture_CropYieldPredictionPredictions");

            migrationBuilder.DropTable(
                name: "Agriculture_FertilizerOptimizationPredictions");

            migrationBuilder.DropTable(
                name: "Agriculture_FruitRipenessPredictionPredictions");

            migrationBuilder.DropTable(
                name: "Agriculture_FruitTypePredictionPredictions");

            migrationBuilder.DropTable(
                name: "Agriculture_IrrigationManagementPredictions");

            migrationBuilder.DropTable(
                name: "Aquaculture_FishDiseaseDetectionPredictions");

            migrationBuilder.DropTable(
                name: "Aquaculture_FishGrowthPredictionPredictions");

            migrationBuilder.DropTable(
                name: "Aquaculture_FishTypeDetectionPredictions");

            migrationBuilder.DropTable(
                name: "Aquaculture_ShrimpDiseaseDetectionPredictions");

            migrationBuilder.DropTable(
                name: "Aquaculture_WaterQualityPredictionPredictions");

            migrationBuilder.DropTable(
                name: "AspNetRoleClaims");

            migrationBuilder.DropTable(
                name: "AspNetUserClaims");

            migrationBuilder.DropTable(
                name: "AspNetUserLogins");

            migrationBuilder.DropTable(
                name: "AspNetUserRoles");

            migrationBuilder.DropTable(
                name: "AspNetUserTokens");

            migrationBuilder.DropTable(
                name: "ChatMessages",
                schema: "llm");

            migrationBuilder.DropTable(
                name: "Energy_EnergyConsumptionPredictions");

            migrationBuilder.DropTable(
                name: "Energy_SolarPowerForecastPredictions");

            migrationBuilder.DropTable(
                name: "RegularUsers",
                schema: "users");

            migrationBuilder.DropTable(
                name: "UserSessions",
                schema: "auth");

            migrationBuilder.DropTable(
                name: "Weather_DroughtRiskPredictionPredictions");

            migrationBuilder.DropTable(
                name: "Weather_FloodProbabilityPredictionPredictions");

            migrationBuilder.DropTable(
                name: "Weather_RainfallIntensityPredictionPredictions");

            migrationBuilder.DropTable(
                name: "Weather_ShortTermWeatherPredictionPredictions");

            migrationBuilder.DropTable(
                name: "AspNetRoles");

            migrationBuilder.DropTable(
                name: "Conversations",
                schema: "llm");

            migrationBuilder.DropTable(
                name: "AspNetUsers",
                schema: "auth");
        }
    }
}
