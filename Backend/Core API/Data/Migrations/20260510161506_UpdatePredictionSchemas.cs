/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Agromind_Core_API.Data.Migrations
{
    /// <inheritdoc />
    public partial class UpdatePredictionSchemas : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropForeignKey(
                name: "FK_Agriculture_CropDiseaseDetectionPredictions_AspNetUsers_Use~",
                table: "Agriculture_CropDiseaseDetectionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Agriculture_CropRecommendationPredictions_AspNetUsers_UserId",
                table: "Agriculture_CropRecommendationPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Agriculture_CropYieldPredictionPredictions_AspNetUsers_User~",
                table: "Agriculture_CropYieldPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Agriculture_FertilizerOptimizationPredictions_AspNetUsers_U~",
                table: "Agriculture_FertilizerOptimizationPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Agriculture_FruitRipenessPredictionPredictions_AspNetUsers_~",
                table: "Agriculture_FruitRipenessPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Agriculture_FruitTypePredictionPredictions_AspNetUsers_User~",
                table: "Agriculture_FruitTypePredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Agriculture_IrrigationManagementPredictions_AspNetUsers_Use~",
                table: "Agriculture_IrrigationManagementPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Aquaculture_FishDiseaseDetectionPredictions_AspNetUsers_Use~",
                table: "Aquaculture_FishDiseaseDetectionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Aquaculture_FishGrowthPredictionPredictions_AspNetUsers_Use~",
                table: "Aquaculture_FishGrowthPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Aquaculture_FishTypeDetectionPredictions_AspNetUsers_UserId",
                table: "Aquaculture_FishTypeDetectionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Aquaculture_ShrimpDiseaseDetectionPredictions_AspNetUsers_U~",
                table: "Aquaculture_ShrimpDiseaseDetectionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Aquaculture_WaterQualityPredictionPredictions_AspNetUsers_U~",
                table: "Aquaculture_WaterQualityPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Energy_EnergyConsumptionPredictions_AspNetUsers_UserId",
                table: "Energy_EnergyConsumptionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Energy_SolarPowerForecastPredictions_AspNetUsers_UserId",
                table: "Energy_SolarPowerForecastPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Weather_DroughtRiskPredictionPredictions_AspNetUsers_UserId",
                table: "Weather_DroughtRiskPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Weather_FloodProbabilityPredictionPredictions_AspNetUsers_U~",
                table: "Weather_FloodProbabilityPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Weather_RainfallIntensityPredictionPredictions_AspNetUsers_~",
                table: "Weather_RainfallIntensityPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_Weather_ShortTermWeatherPredictionPredictions_AspNetUsers_U~",
                table: "Weather_ShortTermWeatherPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Weather_ShortTermWeatherPredictionPredictions",
                table: "Weather_ShortTermWeatherPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Weather_RainfallIntensityPredictionPredictions",
                table: "Weather_RainfallIntensityPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Weather_FloodProbabilityPredictionPredictions",
                table: "Weather_FloodProbabilityPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Weather_DroughtRiskPredictionPredictions",
                table: "Weather_DroughtRiskPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Energy_SolarPowerForecastPredictions",
                table: "Energy_SolarPowerForecastPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Energy_EnergyConsumptionPredictions",
                table: "Energy_EnergyConsumptionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Aquaculture_WaterQualityPredictionPredictions",
                table: "Aquaculture_WaterQualityPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Aquaculture_ShrimpDiseaseDetectionPredictions",
                table: "Aquaculture_ShrimpDiseaseDetectionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Aquaculture_FishTypeDetectionPredictions",
                table: "Aquaculture_FishTypeDetectionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Aquaculture_FishGrowthPredictionPredictions",
                table: "Aquaculture_FishGrowthPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Aquaculture_FishDiseaseDetectionPredictions",
                table: "Aquaculture_FishDiseaseDetectionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Agriculture_IrrigationManagementPredictions",
                table: "Agriculture_IrrigationManagementPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Agriculture_FruitTypePredictionPredictions",
                table: "Agriculture_FruitTypePredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Agriculture_FruitRipenessPredictionPredictions",
                table: "Agriculture_FruitRipenessPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Agriculture_FertilizerOptimizationPredictions",
                table: "Agriculture_FertilizerOptimizationPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Agriculture_CropYieldPredictionPredictions",
                table: "Agriculture_CropYieldPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Agriculture_CropRecommendationPredictions",
                table: "Agriculture_CropRecommendationPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_Agriculture_CropDiseaseDetectionPredictions",
                table: "Agriculture_CropDiseaseDetectionPredictions");

            migrationBuilder.EnsureSchema(
                name: "Agriculture");

            migrationBuilder.EnsureSchema(
                name: "Weather");

            migrationBuilder.EnsureSchema(
                name: "Energy");

            migrationBuilder.EnsureSchema(
                name: "Aquaculture");

            migrationBuilder.RenameTable(
                name: "Weather_ShortTermWeatherPredictionPredictions",
                newName: "ShortTermWeatherPredictionPredictions",
                newSchema: "Weather");

            migrationBuilder.RenameTable(
                name: "Weather_RainfallIntensityPredictionPredictions",
                newName: "RainfallIntensityPredictionPredictions",
                newSchema: "Weather");

            migrationBuilder.RenameTable(
                name: "Weather_FloodProbabilityPredictionPredictions",
                newName: "FloodProbabilityPredictionPredictions",
                newSchema: "Weather");

            migrationBuilder.RenameTable(
                name: "Weather_DroughtRiskPredictionPredictions",
                newName: "DroughtRiskPredictionPredictions",
                newSchema: "Weather");

            migrationBuilder.RenameTable(
                name: "Energy_SolarPowerForecastPredictions",
                newName: "SolarPowerForecastPredictions",
                newSchema: "Energy");

            migrationBuilder.RenameTable(
                name: "Energy_EnergyConsumptionPredictions",
                newName: "EnergyConsumptionPredictions",
                newSchema: "Energy");

            migrationBuilder.RenameTable(
                name: "Aquaculture_WaterQualityPredictionPredictions",
                newName: "WaterQualityPredictionPredictions",
                newSchema: "Aquaculture");

            migrationBuilder.RenameTable(
                name: "Aquaculture_ShrimpDiseaseDetectionPredictions",
                newName: "ShrimpDiseaseDetectionPredictions",
                newSchema: "Aquaculture");

            migrationBuilder.RenameTable(
                name: "Aquaculture_FishTypeDetectionPredictions",
                newName: "FishTypeDetectionPredictions",
                newSchema: "Aquaculture");

            migrationBuilder.RenameTable(
                name: "Aquaculture_FishGrowthPredictionPredictions",
                newName: "FishGrowthPredictionPredictions",
                newSchema: "Aquaculture");

            migrationBuilder.RenameTable(
                name: "Aquaculture_FishDiseaseDetectionPredictions",
                newName: "FishDiseaseDetectionPredictions",
                newSchema: "Aquaculture");

            migrationBuilder.RenameTable(
                name: "Agriculture_IrrigationManagementPredictions",
                newName: "IrrigationManagementPredictions",
                newSchema: "Agriculture");

            migrationBuilder.RenameTable(
                name: "Agriculture_FruitTypePredictionPredictions",
                newName: "FruitTypePredictionPredictions",
                newSchema: "Agriculture");

            migrationBuilder.RenameTable(
                name: "Agriculture_FruitRipenessPredictionPredictions",
                newName: "FruitRipenessPredictionPredictions",
                newSchema: "Agriculture");

            migrationBuilder.RenameTable(
                name: "Agriculture_FertilizerOptimizationPredictions",
                newName: "FertilizerOptimizationPredictions",
                newSchema: "Agriculture");

            migrationBuilder.RenameTable(
                name: "Agriculture_CropYieldPredictionPredictions",
                newName: "CropYieldPredictionPredictions",
                newSchema: "Agriculture");

            migrationBuilder.RenameTable(
                name: "Agriculture_CropRecommendationPredictions",
                newName: "CropRecommendationPredictions",
                newSchema: "Agriculture");

            migrationBuilder.RenameTable(
                name: "Agriculture_CropDiseaseDetectionPredictions",
                newName: "CropDiseaseDetectionPredictions",
                newSchema: "Agriculture");

            migrationBuilder.RenameIndex(
                name: "IX_Weather_ShortTermWeatherPredictionPredictions_UserId",
                schema: "Weather",
                table: "ShortTermWeatherPredictionPredictions",
                newName: "IX_ShortTermWeatherPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Weather_RainfallIntensityPredictionPredictions_UserId",
                schema: "Weather",
                table: "RainfallIntensityPredictionPredictions",
                newName: "IX_RainfallIntensityPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Weather_FloodProbabilityPredictionPredictions_UserId",
                schema: "Weather",
                table: "FloodProbabilityPredictionPredictions",
                newName: "IX_FloodProbabilityPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Weather_DroughtRiskPredictionPredictions_UserId",
                schema: "Weather",
                table: "DroughtRiskPredictionPredictions",
                newName: "IX_DroughtRiskPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Energy_SolarPowerForecastPredictions_UserId",
                schema: "Energy",
                table: "SolarPowerForecastPredictions",
                newName: "IX_SolarPowerForecastPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Energy_EnergyConsumptionPredictions_UserId",
                schema: "Energy",
                table: "EnergyConsumptionPredictions",
                newName: "IX_EnergyConsumptionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Aquaculture_WaterQualityPredictionPredictions_UserId",
                schema: "Aquaculture",
                table: "WaterQualityPredictionPredictions",
                newName: "IX_WaterQualityPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Aquaculture_ShrimpDiseaseDetectionPredictions_UserId",
                schema: "Aquaculture",
                table: "ShrimpDiseaseDetectionPredictions",
                newName: "IX_ShrimpDiseaseDetectionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Aquaculture_FishTypeDetectionPredictions_UserId",
                schema: "Aquaculture",
                table: "FishTypeDetectionPredictions",
                newName: "IX_FishTypeDetectionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Aquaculture_FishGrowthPredictionPredictions_UserId",
                schema: "Aquaculture",
                table: "FishGrowthPredictionPredictions",
                newName: "IX_FishGrowthPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Aquaculture_FishDiseaseDetectionPredictions_UserId",
                schema: "Aquaculture",
                table: "FishDiseaseDetectionPredictions",
                newName: "IX_FishDiseaseDetectionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Agriculture_IrrigationManagementPredictions_UserId",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions",
                newName: "IX_IrrigationManagementPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Agriculture_FruitTypePredictionPredictions_UserId",
                schema: "Agriculture",
                table: "FruitTypePredictionPredictions",
                newName: "IX_FruitTypePredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Agriculture_FruitRipenessPredictionPredictions_UserId",
                schema: "Agriculture",
                table: "FruitRipenessPredictionPredictions",
                newName: "IX_FruitRipenessPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Agriculture_FertilizerOptimizationPredictions_UserId",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions",
                newName: "IX_FertilizerOptimizationPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Agriculture_CropYieldPredictionPredictions_UserId",
                schema: "Agriculture",
                table: "CropYieldPredictionPredictions",
                newName: "IX_CropYieldPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Agriculture_CropRecommendationPredictions_UserId",
                schema: "Agriculture",
                table: "CropRecommendationPredictions",
                newName: "IX_CropRecommendationPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_Agriculture_CropDiseaseDetectionPredictions_UserId",
                schema: "Agriculture",
                table: "CropDiseaseDetectionPredictions",
                newName: "IX_CropDiseaseDetectionPredictions_UserId");

            migrationBuilder.AddPrimaryKey(
                name: "PK_ShortTermWeatherPredictionPredictions",
                schema: "Weather",
                table: "ShortTermWeatherPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_RainfallIntensityPredictionPredictions",
                schema: "Weather",
                table: "RainfallIntensityPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_FloodProbabilityPredictionPredictions",
                schema: "Weather",
                table: "FloodProbabilityPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_DroughtRiskPredictionPredictions",
                schema: "Weather",
                table: "DroughtRiskPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_SolarPowerForecastPredictions",
                schema: "Energy",
                table: "SolarPowerForecastPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_EnergyConsumptionPredictions",
                schema: "Energy",
                table: "EnergyConsumptionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_WaterQualityPredictionPredictions",
                schema: "Aquaculture",
                table: "WaterQualityPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_ShrimpDiseaseDetectionPredictions",
                schema: "Aquaculture",
                table: "ShrimpDiseaseDetectionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_FishTypeDetectionPredictions",
                schema: "Aquaculture",
                table: "FishTypeDetectionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_FishGrowthPredictionPredictions",
                schema: "Aquaculture",
                table: "FishGrowthPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_FishDiseaseDetectionPredictions",
                schema: "Aquaculture",
                table: "FishDiseaseDetectionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_IrrigationManagementPredictions",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_FruitTypePredictionPredictions",
                schema: "Agriculture",
                table: "FruitTypePredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_FruitRipenessPredictionPredictions",
                schema: "Agriculture",
                table: "FruitRipenessPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_FertilizerOptimizationPredictions",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_CropYieldPredictionPredictions",
                schema: "Agriculture",
                table: "CropYieldPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_CropRecommendationPredictions",
                schema: "Agriculture",
                table: "CropRecommendationPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_CropDiseaseDetectionPredictions",
                schema: "Agriculture",
                table: "CropDiseaseDetectionPredictions",
                column: "Id");

            migrationBuilder.AddForeignKey(
                name: "FK_CropDiseaseDetectionPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "CropDiseaseDetectionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_CropRecommendationPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "CropRecommendationPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_CropYieldPredictionPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "CropYieldPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_DroughtRiskPredictionPredictions_AspNetUsers_UserId",
                schema: "Weather",
                table: "DroughtRiskPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_EnergyConsumptionPredictions_AspNetUsers_UserId",
                schema: "Energy",
                table: "EnergyConsumptionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_FertilizerOptimizationPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_FishDiseaseDetectionPredictions_AspNetUsers_UserId",
                schema: "Aquaculture",
                table: "FishDiseaseDetectionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_FishGrowthPredictionPredictions_AspNetUsers_UserId",
                schema: "Aquaculture",
                table: "FishGrowthPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_FishTypeDetectionPredictions_AspNetUsers_UserId",
                schema: "Aquaculture",
                table: "FishTypeDetectionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_FloodProbabilityPredictionPredictions_AspNetUsers_UserId",
                schema: "Weather",
                table: "FloodProbabilityPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_FruitRipenessPredictionPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "FruitRipenessPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_FruitTypePredictionPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "FruitTypePredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_IrrigationManagementPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_RainfallIntensityPredictionPredictions_AspNetUsers_UserId",
                schema: "Weather",
                table: "RainfallIntensityPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_ShortTermWeatherPredictionPredictions_AspNetUsers_UserId",
                schema: "Weather",
                table: "ShortTermWeatherPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_ShrimpDiseaseDetectionPredictions_AspNetUsers_UserId",
                schema: "Aquaculture",
                table: "ShrimpDiseaseDetectionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_SolarPowerForecastPredictions_AspNetUsers_UserId",
                schema: "Energy",
                table: "SolarPowerForecastPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_WaterQualityPredictionPredictions_AspNetUsers_UserId",
                schema: "Aquaculture",
                table: "WaterQualityPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropForeignKey(
                name: "FK_CropDiseaseDetectionPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "CropDiseaseDetectionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_CropRecommendationPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "CropRecommendationPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_CropYieldPredictionPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "CropYieldPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_DroughtRiskPredictionPredictions_AspNetUsers_UserId",
                schema: "Weather",
                table: "DroughtRiskPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_EnergyConsumptionPredictions_AspNetUsers_UserId",
                schema: "Energy",
                table: "EnergyConsumptionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_FertilizerOptimizationPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_FishDiseaseDetectionPredictions_AspNetUsers_UserId",
                schema: "Aquaculture",
                table: "FishDiseaseDetectionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_FishGrowthPredictionPredictions_AspNetUsers_UserId",
                schema: "Aquaculture",
                table: "FishGrowthPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_FishTypeDetectionPredictions_AspNetUsers_UserId",
                schema: "Aquaculture",
                table: "FishTypeDetectionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_FloodProbabilityPredictionPredictions_AspNetUsers_UserId",
                schema: "Weather",
                table: "FloodProbabilityPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_FruitRipenessPredictionPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "FruitRipenessPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_FruitTypePredictionPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "FruitTypePredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_IrrigationManagementPredictions_AspNetUsers_UserId",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_RainfallIntensityPredictionPredictions_AspNetUsers_UserId",
                schema: "Weather",
                table: "RainfallIntensityPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_ShortTermWeatherPredictionPredictions_AspNetUsers_UserId",
                schema: "Weather",
                table: "ShortTermWeatherPredictionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_ShrimpDiseaseDetectionPredictions_AspNetUsers_UserId",
                schema: "Aquaculture",
                table: "ShrimpDiseaseDetectionPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_SolarPowerForecastPredictions_AspNetUsers_UserId",
                schema: "Energy",
                table: "SolarPowerForecastPredictions");

            migrationBuilder.DropForeignKey(
                name: "FK_WaterQualityPredictionPredictions_AspNetUsers_UserId",
                schema: "Aquaculture",
                table: "WaterQualityPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_WaterQualityPredictionPredictions",
                schema: "Aquaculture",
                table: "WaterQualityPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_SolarPowerForecastPredictions",
                schema: "Energy",
                table: "SolarPowerForecastPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_ShrimpDiseaseDetectionPredictions",
                schema: "Aquaculture",
                table: "ShrimpDiseaseDetectionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_ShortTermWeatherPredictionPredictions",
                schema: "Weather",
                table: "ShortTermWeatherPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_RainfallIntensityPredictionPredictions",
                schema: "Weather",
                table: "RainfallIntensityPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_IrrigationManagementPredictions",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_FruitTypePredictionPredictions",
                schema: "Agriculture",
                table: "FruitTypePredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_FruitRipenessPredictionPredictions",
                schema: "Agriculture",
                table: "FruitRipenessPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_FloodProbabilityPredictionPredictions",
                schema: "Weather",
                table: "FloodProbabilityPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_FishTypeDetectionPredictions",
                schema: "Aquaculture",
                table: "FishTypeDetectionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_FishGrowthPredictionPredictions",
                schema: "Aquaculture",
                table: "FishGrowthPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_FishDiseaseDetectionPredictions",
                schema: "Aquaculture",
                table: "FishDiseaseDetectionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_FertilizerOptimizationPredictions",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_EnergyConsumptionPredictions",
                schema: "Energy",
                table: "EnergyConsumptionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_DroughtRiskPredictionPredictions",
                schema: "Weather",
                table: "DroughtRiskPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_CropYieldPredictionPredictions",
                schema: "Agriculture",
                table: "CropYieldPredictionPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_CropRecommendationPredictions",
                schema: "Agriculture",
                table: "CropRecommendationPredictions");

            migrationBuilder.DropPrimaryKey(
                name: "PK_CropDiseaseDetectionPredictions",
                schema: "Agriculture",
                table: "CropDiseaseDetectionPredictions");

            migrationBuilder.RenameTable(
                name: "WaterQualityPredictionPredictions",
                schema: "Aquaculture",
                newName: "Aquaculture_WaterQualityPredictionPredictions");

            migrationBuilder.RenameTable(
                name: "SolarPowerForecastPredictions",
                schema: "Energy",
                newName: "Energy_SolarPowerForecastPredictions");

            migrationBuilder.RenameTable(
                name: "ShrimpDiseaseDetectionPredictions",
                schema: "Aquaculture",
                newName: "Aquaculture_ShrimpDiseaseDetectionPredictions");

            migrationBuilder.RenameTable(
                name: "ShortTermWeatherPredictionPredictions",
                schema: "Weather",
                newName: "Weather_ShortTermWeatherPredictionPredictions");

            migrationBuilder.RenameTable(
                name: "RainfallIntensityPredictionPredictions",
                schema: "Weather",
                newName: "Weather_RainfallIntensityPredictionPredictions");

            migrationBuilder.RenameTable(
                name: "IrrigationManagementPredictions",
                schema: "Agriculture",
                newName: "Agriculture_IrrigationManagementPredictions");

            migrationBuilder.RenameTable(
                name: "FruitTypePredictionPredictions",
                schema: "Agriculture",
                newName: "Agriculture_FruitTypePredictionPredictions");

            migrationBuilder.RenameTable(
                name: "FruitRipenessPredictionPredictions",
                schema: "Agriculture",
                newName: "Agriculture_FruitRipenessPredictionPredictions");

            migrationBuilder.RenameTable(
                name: "FloodProbabilityPredictionPredictions",
                schema: "Weather",
                newName: "Weather_FloodProbabilityPredictionPredictions");

            migrationBuilder.RenameTable(
                name: "FishTypeDetectionPredictions",
                schema: "Aquaculture",
                newName: "Aquaculture_FishTypeDetectionPredictions");

            migrationBuilder.RenameTable(
                name: "FishGrowthPredictionPredictions",
                schema: "Aquaculture",
                newName: "Aquaculture_FishGrowthPredictionPredictions");

            migrationBuilder.RenameTable(
                name: "FishDiseaseDetectionPredictions",
                schema: "Aquaculture",
                newName: "Aquaculture_FishDiseaseDetectionPredictions");

            migrationBuilder.RenameTable(
                name: "FertilizerOptimizationPredictions",
                schema: "Agriculture",
                newName: "Agriculture_FertilizerOptimizationPredictions");

            migrationBuilder.RenameTable(
                name: "EnergyConsumptionPredictions",
                schema: "Energy",
                newName: "Energy_EnergyConsumptionPredictions");

            migrationBuilder.RenameTable(
                name: "DroughtRiskPredictionPredictions",
                schema: "Weather",
                newName: "Weather_DroughtRiskPredictionPredictions");

            migrationBuilder.RenameTable(
                name: "CropYieldPredictionPredictions",
                schema: "Agriculture",
                newName: "Agriculture_CropYieldPredictionPredictions");

            migrationBuilder.RenameTable(
                name: "CropRecommendationPredictions",
                schema: "Agriculture",
                newName: "Agriculture_CropRecommendationPredictions");

            migrationBuilder.RenameTable(
                name: "CropDiseaseDetectionPredictions",
                schema: "Agriculture",
                newName: "Agriculture_CropDiseaseDetectionPredictions");

            migrationBuilder.RenameIndex(
                name: "IX_WaterQualityPredictionPredictions_UserId",
                table: "Aquaculture_WaterQualityPredictionPredictions",
                newName: "IX_Aquaculture_WaterQualityPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_SolarPowerForecastPredictions_UserId",
                table: "Energy_SolarPowerForecastPredictions",
                newName: "IX_Energy_SolarPowerForecastPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_ShrimpDiseaseDetectionPredictions_UserId",
                table: "Aquaculture_ShrimpDiseaseDetectionPredictions",
                newName: "IX_Aquaculture_ShrimpDiseaseDetectionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_ShortTermWeatherPredictionPredictions_UserId",
                table: "Weather_ShortTermWeatherPredictionPredictions",
                newName: "IX_Weather_ShortTermWeatherPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_RainfallIntensityPredictionPredictions_UserId",
                table: "Weather_RainfallIntensityPredictionPredictions",
                newName: "IX_Weather_RainfallIntensityPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_IrrigationManagementPredictions_UserId",
                table: "Agriculture_IrrigationManagementPredictions",
                newName: "IX_Agriculture_IrrigationManagementPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_FruitTypePredictionPredictions_UserId",
                table: "Agriculture_FruitTypePredictionPredictions",
                newName: "IX_Agriculture_FruitTypePredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_FruitRipenessPredictionPredictions_UserId",
                table: "Agriculture_FruitRipenessPredictionPredictions",
                newName: "IX_Agriculture_FruitRipenessPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_FloodProbabilityPredictionPredictions_UserId",
                table: "Weather_FloodProbabilityPredictionPredictions",
                newName: "IX_Weather_FloodProbabilityPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_FishTypeDetectionPredictions_UserId",
                table: "Aquaculture_FishTypeDetectionPredictions",
                newName: "IX_Aquaculture_FishTypeDetectionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_FishGrowthPredictionPredictions_UserId",
                table: "Aquaculture_FishGrowthPredictionPredictions",
                newName: "IX_Aquaculture_FishGrowthPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_FishDiseaseDetectionPredictions_UserId",
                table: "Aquaculture_FishDiseaseDetectionPredictions",
                newName: "IX_Aquaculture_FishDiseaseDetectionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_FertilizerOptimizationPredictions_UserId",
                table: "Agriculture_FertilizerOptimizationPredictions",
                newName: "IX_Agriculture_FertilizerOptimizationPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_EnergyConsumptionPredictions_UserId",
                table: "Energy_EnergyConsumptionPredictions",
                newName: "IX_Energy_EnergyConsumptionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_DroughtRiskPredictionPredictions_UserId",
                table: "Weather_DroughtRiskPredictionPredictions",
                newName: "IX_Weather_DroughtRiskPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_CropYieldPredictionPredictions_UserId",
                table: "Agriculture_CropYieldPredictionPredictions",
                newName: "IX_Agriculture_CropYieldPredictionPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_CropRecommendationPredictions_UserId",
                table: "Agriculture_CropRecommendationPredictions",
                newName: "IX_Agriculture_CropRecommendationPredictions_UserId");

            migrationBuilder.RenameIndex(
                name: "IX_CropDiseaseDetectionPredictions_UserId",
                table: "Agriculture_CropDiseaseDetectionPredictions",
                newName: "IX_Agriculture_CropDiseaseDetectionPredictions_UserId");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Aquaculture_WaterQualityPredictionPredictions",
                table: "Aquaculture_WaterQualityPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Energy_SolarPowerForecastPredictions",
                table: "Energy_SolarPowerForecastPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Aquaculture_ShrimpDiseaseDetectionPredictions",
                table: "Aquaculture_ShrimpDiseaseDetectionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Weather_ShortTermWeatherPredictionPredictions",
                table: "Weather_ShortTermWeatherPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Weather_RainfallIntensityPredictionPredictions",
                table: "Weather_RainfallIntensityPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Agriculture_IrrigationManagementPredictions",
                table: "Agriculture_IrrigationManagementPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Agriculture_FruitTypePredictionPredictions",
                table: "Agriculture_FruitTypePredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Agriculture_FruitRipenessPredictionPredictions",
                table: "Agriculture_FruitRipenessPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Weather_FloodProbabilityPredictionPredictions",
                table: "Weather_FloodProbabilityPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Aquaculture_FishTypeDetectionPredictions",
                table: "Aquaculture_FishTypeDetectionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Aquaculture_FishGrowthPredictionPredictions",
                table: "Aquaculture_FishGrowthPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Aquaculture_FishDiseaseDetectionPredictions",
                table: "Aquaculture_FishDiseaseDetectionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Agriculture_FertilizerOptimizationPredictions",
                table: "Agriculture_FertilizerOptimizationPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Energy_EnergyConsumptionPredictions",
                table: "Energy_EnergyConsumptionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Weather_DroughtRiskPredictionPredictions",
                table: "Weather_DroughtRiskPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Agriculture_CropYieldPredictionPredictions",
                table: "Agriculture_CropYieldPredictionPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Agriculture_CropRecommendationPredictions",
                table: "Agriculture_CropRecommendationPredictions",
                column: "Id");

            migrationBuilder.AddPrimaryKey(
                name: "PK_Agriculture_CropDiseaseDetectionPredictions",
                table: "Agriculture_CropDiseaseDetectionPredictions",
                column: "Id");

            migrationBuilder.AddForeignKey(
                name: "FK_Agriculture_CropDiseaseDetectionPredictions_AspNetUsers_Use~",
                table: "Agriculture_CropDiseaseDetectionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Agriculture_CropRecommendationPredictions_AspNetUsers_UserId",
                table: "Agriculture_CropRecommendationPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Agriculture_CropYieldPredictionPredictions_AspNetUsers_User~",
                table: "Agriculture_CropYieldPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Agriculture_FertilizerOptimizationPredictions_AspNetUsers_U~",
                table: "Agriculture_FertilizerOptimizationPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Agriculture_FruitRipenessPredictionPredictions_AspNetUsers_~",
                table: "Agriculture_FruitRipenessPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Agriculture_FruitTypePredictionPredictions_AspNetUsers_User~",
                table: "Agriculture_FruitTypePredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Agriculture_IrrigationManagementPredictions_AspNetUsers_Use~",
                table: "Agriculture_IrrigationManagementPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Aquaculture_FishDiseaseDetectionPredictions_AspNetUsers_Use~",
                table: "Aquaculture_FishDiseaseDetectionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Aquaculture_FishGrowthPredictionPredictions_AspNetUsers_Use~",
                table: "Aquaculture_FishGrowthPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Aquaculture_FishTypeDetectionPredictions_AspNetUsers_UserId",
                table: "Aquaculture_FishTypeDetectionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Aquaculture_ShrimpDiseaseDetectionPredictions_AspNetUsers_U~",
                table: "Aquaculture_ShrimpDiseaseDetectionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Aquaculture_WaterQualityPredictionPredictions_AspNetUsers_U~",
                table: "Aquaculture_WaterQualityPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Energy_EnergyConsumptionPredictions_AspNetUsers_UserId",
                table: "Energy_EnergyConsumptionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Energy_SolarPowerForecastPredictions_AspNetUsers_UserId",
                table: "Energy_SolarPowerForecastPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Weather_DroughtRiskPredictionPredictions_AspNetUsers_UserId",
                table: "Weather_DroughtRiskPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Weather_FloodProbabilityPredictionPredictions_AspNetUsers_U~",
                table: "Weather_FloodProbabilityPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Weather_RainfallIntensityPredictionPredictions_AspNetUsers_~",
                table: "Weather_RainfallIntensityPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);

            migrationBuilder.AddForeignKey(
                name: "FK_Weather_ShortTermWeatherPredictionPredictions_AspNetUsers_U~",
                table: "Weather_ShortTermWeatherPredictionPredictions",
                column: "UserId",
                principalSchema: "auth",
                principalTable: "AspNetUsers",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);
        }
    }
}
