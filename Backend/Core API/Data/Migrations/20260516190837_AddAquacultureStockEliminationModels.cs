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
    public partial class AddAquacultureStockEliminationModels : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "FishStockEliminationPredictions",
                schema: "Aquaculture",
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
                    table.PrimaryKey("PK_FishStockEliminationPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_FishStockEliminationPredictions_AspNetUsers_UserId",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "ShrimpStockEliminationPredictions",
                schema: "Aquaculture",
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
                    table.PrimaryKey("PK_ShrimpStockEliminationPredictions", x => x.Id);
                    table.ForeignKey(
                        name: "FK_ShrimpStockEliminationPredictions_AspNetUsers_UserId",
                        column: x => x.UserId,
                        principalSchema: "auth",
                        principalTable: "AspNetUsers",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateIndex(
                name: "IX_FishStockEliminationPredictions_UserId",
                schema: "Aquaculture",
                table: "FishStockEliminationPredictions",
                column: "UserId");

            migrationBuilder.CreateIndex(
                name: "IX_ShrimpStockEliminationPredictions_UserId",
                schema: "Aquaculture",
                table: "ShrimpStockEliminationPredictions",
                column: "UserId");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "FishStockEliminationPredictions",
                schema: "Aquaculture");

            migrationBuilder.DropTable(
                name: "ShrimpStockEliminationPredictions",
                schema: "Aquaculture");
        }
    }
}
