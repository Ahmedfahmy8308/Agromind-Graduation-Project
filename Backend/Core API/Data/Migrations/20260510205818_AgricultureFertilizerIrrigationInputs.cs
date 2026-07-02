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
    public partial class AgricultureFertilizerIrrigationInputs : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "CropType",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions");

            migrationBuilder.DropColumn(
                name: "SoilType",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions");

            migrationBuilder.RenameColumn(
                name: "Moisture",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions",
                newName: "Rainfall");

            migrationBuilder.AddColumn<float>(
                name: "SoilPh",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions",
                type: "real",
                nullable: false,
                defaultValue: 0f);

            migrationBuilder.AddColumn<string>(
                name: "CropName",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions",
                type: "character varying(200)",
                maxLength: 200,
                nullable: false,
                defaultValue: "");

            migrationBuilder.AddColumn<float>(
                name: "Nitrogen",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions",
                type: "real",
                nullable: false,
                defaultValue: 0f);

            migrationBuilder.AddColumn<float>(
                name: "Phosphorus",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions",
                type: "real",
                nullable: false,
                defaultValue: 0f);

            migrationBuilder.AddColumn<float>(
                name: "Potassium",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions",
                type: "real",
                nullable: false,
                defaultValue: 0f);

            migrationBuilder.AlterColumn<float>(
                name: "SoilType",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions",
                type: "real",
                nullable: false,
                oldClrType: typeof(int),
                oldType: "integer");

            migrationBuilder.AlterColumn<float>(
                name: "CropType",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions",
                type: "real",
                nullable: false,
                oldClrType: typeof(int),
                oldType: "integer");

            migrationBuilder.AddColumn<float>(
                name: "CropGrowthStage",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions",
                type: "real",
                nullable: false,
                defaultValue: 0f);

            migrationBuilder.AddColumn<float>(
                name: "OrganicCarbon",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions",
                type: "real",
                nullable: false,
                defaultValue: 0f);

            migrationBuilder.AddColumn<float>(
                name: "SoilPh",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions",
                type: "real",
                nullable: false,
                defaultValue: 0f);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "CropName",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions");

            migrationBuilder.DropColumn(
                name: "Nitrogen",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions");

            migrationBuilder.DropColumn(
                name: "Phosphorus",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions");

            migrationBuilder.DropColumn(
                name: "Potassium",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions");

            migrationBuilder.DropColumn(
                name: "CropGrowthStage",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions");

            migrationBuilder.DropColumn(
                name: "OrganicCarbon",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions");

            migrationBuilder.DropColumn(
                name: "SoilPh",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions");

            migrationBuilder.DropColumn(
                name: "SoilPh",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions");

            migrationBuilder.RenameColumn(
                name: "Rainfall",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions",
                newName: "Moisture");

            migrationBuilder.AddColumn<int>(
                name: "CropType",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions",
                type: "integer",
                nullable: false,
                defaultValue: 0);

            migrationBuilder.AddColumn<int>(
                name: "SoilType",
                schema: "Agriculture",
                table: "IrrigationManagementPredictions",
                type: "integer",
                nullable: false,
                defaultValue: 0);

            migrationBuilder.AlterColumn<int>(
                name: "SoilType",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions",
                type: "integer",
                nullable: false,
                oldClrType: typeof(float),
                oldType: "real");

            migrationBuilder.AlterColumn<int>(
                name: "CropType",
                schema: "Agriculture",
                table: "FertilizerOptimizationPredictions",
                type: "integer",
                nullable: false,
                oldClrType: typeof(float),
                oldType: "real");
        }
    }
}
