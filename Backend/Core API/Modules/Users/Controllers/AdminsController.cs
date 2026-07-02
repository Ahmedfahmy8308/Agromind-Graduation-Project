/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using Agromind_Core_API.Common.Helpers;
using Agromind_Core_API.Modules.Users.DTOs;
using Agromind_Core_API.Modules.Users.Services.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Microsoft.AspNetCore.Identity;
using Agromind_Core_API.Modules.Auth.Entities;
using System.Security.Claims;

namespace Agromind_Core_API.Modules.Users.Controllers;

[ApiController]
[Route("api/[controller]")]
[Produces("application/json")]
[Authorize(Policy = "AdminOnly")]
public class AdminsController : ControllerBase
{
    private readonly IAdminUserService _adminUserService;

    public AdminsController(IAdminUserService adminUserService)
    {
        _adminUserService = adminUserService ?? throw new ArgumentNullException(nameof(adminUserService));
    }

    /// <summary>Get admin profile by user ID</summary>
    [HttpGet("{userId}")]
    public async Task<IActionResult> GetProfile(string userId)
    {
        var profile = await _adminUserService.GetProfileAsync(userId);
        return profile is null
            ? NotFound(ApiResponse<object>.Fail("Admin profile not found"))
            : Ok(ApiResponse<AdminUserProfileDto>.Ok(profile, "Admin profile retrieved"));
    }

    /// <summary>Get all admins</summary>
    [HttpGet]
    public async Task<IActionResult> GetAll([FromQuery] int pageNumber = 1, [FromQuery] int pageSize = 10, [FromQuery] string? searchTerm = null)
    {
        if (pageNumber < 1 || pageSize < 1 || pageSize > 100)
            return BadRequest(ApiResponse<object>.Fail("Invalid pagination"));

        var result = await _adminUserService.GetAllAsync(pageNumber, pageSize, searchTerm);
        return Ok(ApiResponse<PagedResultDto<AdminUserProfileDto>>.Ok(result, "Admins retrieved"));
    }

    /// <summary>Create admin profile for user</summary>
    [HttpPost("{userId}")]
    public async Task<IActionResult> CreateAdminProfile(string userId)
    {
        var created = await _adminUserService.CreateAsync(userId);
        return created
            ? Ok(ApiResponse<object>.Ok(new { }, "Admin profile created"))
            : BadRequest(ApiResponse<object>.Fail("Unable to create admin profile"));
    }

    /// <summary>Update admin permissions</summary>
    [HttpPatch("{userId}/permissions")]
    public async Task<IActionResult> UpdatePermissions(string userId, [FromBody] UpdateAdminUserPermissionsDto dto)
    {
        if (!ModelState.IsValid)
            return BadRequest(ApiResponse<object>.Fail("Invalid permissions data"));

        var updated = await _adminUserService.UpdatePermissionsAsync(userId, dto);
        return updated
            ? Ok(ApiResponse<object>.Ok(new { }, "Permissions updated"))
            : BadRequest(ApiResponse<object>.Fail("Unable to update permissions"));
    }

    /// <summary>Get overall system statistics for admin dashboard</summary>
    [HttpGet("dashboard")]
    public async Task<IActionResult> GetDashboardStats([FromServices] Agromind_Core_API.Data.AppDbContext db)
    {
        var stats = new
        {
            Users = new
            {
                TotalRegularUsers = await db.RegularUsers.CountAsync(),
                TotalAdmins = await db.AdminUsers.CountAsync(),
                TotalUsers = await db.Users.CountAsync()
            },
            Predictions = new
            {
                Agriculture = new
                {
                    Total = await db.CropDiseaseDetectionPredictions.CountAsync() +
                            await db.CropRecommendationPredictions.CountAsync() +
                            await db.CropYieldPredictionPredictions.CountAsync() +
                            await db.FertilizerOptimizationPredictions.CountAsync() +
                            await db.FruitRipenessPredictionPredictions.CountAsync() +
                            await db.FruitTypePredictionPredictions.CountAsync() +
                            await db.IrrigationManagementPredictions.CountAsync(),
                    Breakdown = new
                    {
                        CropDisease = await db.CropDiseaseDetectionPredictions.CountAsync(),
                        CropRecommendation = await db.CropRecommendationPredictions.CountAsync(),
                        CropYield = await db.CropYieldPredictionPredictions.CountAsync(),
                        Fertilizer = await db.FertilizerOptimizationPredictions.CountAsync(),
                        FruitRipeness = await db.FruitRipenessPredictionPredictions.CountAsync(),
                        FruitType = await db.FruitTypePredictionPredictions.CountAsync(),
                        Irrigation = await db.IrrigationManagementPredictions.CountAsync()
                    }
                },
                Aquaculture = new
                {
                    Total = await db.FishDiseaseDetectionPredictions.CountAsync() +
                            await db.FishGrowthPredictionPredictions.CountAsync() +
                            await db.FishTypeDetectionPredictions.CountAsync() +
                            await db.ShrimpDiseaseDetectionPredictions.CountAsync() +
                            await db.WaterQualityPredictionPredictions.CountAsync() +
                            await db.FishStockEliminationPredictions.CountAsync() +
                            await db.ShrimpStockEliminationPredictions.CountAsync(),
                    Breakdown = new
                    {
                        FishDisease = await db.FishDiseaseDetectionPredictions.CountAsync(),
                        FishGrowth = await db.FishGrowthPredictionPredictions.CountAsync(),
                        FishType = await db.FishTypeDetectionPredictions.CountAsync(),
                        ShrimpDisease = await db.ShrimpDiseaseDetectionPredictions.CountAsync(),
                        WaterQuality = await db.WaterQualityPredictionPredictions.CountAsync(),
                        FishStock = await db.FishStockEliminationPredictions.CountAsync(),
                        ShrimpStock = await db.ShrimpStockEliminationPredictions.CountAsync()
                    }
                },
                Weather = new
                {
                    Total = await db.DroughtRiskPredictionPredictions.CountAsync() +
                            await db.FloodProbabilityPredictionPredictions.CountAsync() +
                            await db.RainfallIntensityPredictionPredictions.CountAsync() +
                            await db.ShortTermWeatherPredictionPredictions.CountAsync(),
                    Breakdown = new
                    {
                        Drought = await db.DroughtRiskPredictionPredictions.CountAsync(),
                        Flood = await db.FloodProbabilityPredictionPredictions.CountAsync(),
                        Rainfall = await db.RainfallIntensityPredictionPredictions.CountAsync(),
                        ShortTerm = await db.ShortTermWeatherPredictionPredictions.CountAsync()
                    }
                },
                Energy = new
                {
                    Total = await db.EnergyConsumptionPredictions.CountAsync() +
                            await db.SolarPowerForecastPredictions.CountAsync(),
                    Breakdown = new
                    {
                        EnergyConsumption = await db.EnergyConsumptionPredictions.CountAsync(),
                        SolarForecast = await db.SolarPowerForecastPredictions.CountAsync()
                    }
                },
                Total = await db.CropDiseaseDetectionPredictions.CountAsync() +
                        await db.CropRecommendationPredictions.CountAsync() +
                        await db.CropYieldPredictionPredictions.CountAsync() +
                        await db.FertilizerOptimizationPredictions.CountAsync() +
                        await db.FruitRipenessPredictionPredictions.CountAsync() +
                        await db.FruitTypePredictionPredictions.CountAsync() +
                        await db.IrrigationManagementPredictions.CountAsync() +
                        await db.FishDiseaseDetectionPredictions.CountAsync() +
                        await db.FishGrowthPredictionPredictions.CountAsync() +
                        await db.FishTypeDetectionPredictions.CountAsync() +
                        await db.ShrimpDiseaseDetectionPredictions.CountAsync() +
                        await db.WaterQualityPredictionPredictions.CountAsync() +
                        await db.FishStockEliminationPredictions.CountAsync() +
                        await db.ShrimpStockEliminationPredictions.CountAsync() +
                        await db.DroughtRiskPredictionPredictions.CountAsync() +
                        await db.FloodProbabilityPredictionPredictions.CountAsync() +
                        await db.RainfallIntensityPredictionPredictions.CountAsync() +
                        await db.ShortTermWeatherPredictionPredictions.CountAsync() +
                        await db.EnergyConsumptionPredictions.CountAsync() +
                        await db.SolarPowerForecastPredictions.CountAsync()
            },
            Images = new
            {
                TotalImages = await db.CropDiseaseDetectionPredictions.CountAsync(p => p.ImageUrl != null && p.ImageUrl != "") +
                              await db.FruitRipenessPredictionPredictions.CountAsync(p => p.ImageUrl != null && p.ImageUrl != "") +
                              await db.FruitTypePredictionPredictions.CountAsync(p => p.ImageUrl != null && p.ImageUrl != "") +
                              await db.FishDiseaseDetectionPredictions.CountAsync(p => p.ImageUrl != null && p.ImageUrl != "") +
                              await db.FishTypeDetectionPredictions.CountAsync(p => p.ImageUrl != null && p.ImageUrl != "") +
                              await db.ShrimpDiseaseDetectionPredictions.CountAsync(p => p.ImageUrl != null && p.ImageUrl != "") +
                              await db.FishStockEliminationPredictions.CountAsync(p => p.ImageUrl != null && p.ImageUrl != "") +
                              await db.ShrimpStockEliminationPredictions.CountAsync(p => p.ImageUrl != null && p.ImageUrl != "")
            },
            LLM = new
            {
                TotalConversations = await db.Conversations.CountAsync(),
                TotalMessages = await db.ChatMessages.CountAsync()
            }
        };

        return Ok(ApiResponse<object>.Ok(stats, "Dashboard stats retrieved"));
    }

    /// <summary>Get all users in the system (admin only)</summary>
    [HttpGet("users")]
    public async Task<IActionResult> GetUsers([FromServices] IUserManagementService userManagementService, [FromQuery] int pageNumber = 1, [FromQuery] int pageSize = 10, [FromQuery] string? searchTerm = null, [FromQuery] string? role = null)
    {
        if (pageNumber < 1 || pageSize < 1 || pageSize > 100)
            return BadRequest(ApiResponse<object>.Fail("Invalid pagination parameters"));

        var result = await userManagementService.GetUsersAsync(pageNumber, pageSize, searchTerm, role);
        return Ok(ApiResponse<PagedResultDto<UserSummaryDto>>.Ok(result, "Users list retrieved"));
    }

    /// <summary>Get statistics and details for a specific user (admin only)</summary>
    [HttpGet("users/{userId}/stats")]
    public async Task<IActionResult> GetUserStats(string userId, [FromServices] Agromind_Core_API.Data.AppDbContext db, [FromServices] UserManager<AppUser> userManager)
    {
        var user = await userManager.FindByIdAsync(userId);
        if (user == null)
            return NotFound(ApiResponse<object>.Fail("User not found"));

        var roles = await userManager.GetRolesAsync(user);

        var cropDisease = await db.CropDiseaseDetectionPredictions.CountAsync(p => p.UserId == userId);
        var cropRec = await db.CropRecommendationPredictions.CountAsync(p => p.UserId == userId);
        var cropYield = await db.CropYieldPredictionPredictions.CountAsync(p => p.UserId == userId);
        var fertilizer = await db.FertilizerOptimizationPredictions.CountAsync(p => p.UserId == userId);
        var fruitRipeness = await db.FruitRipenessPredictionPredictions.CountAsync(p => p.UserId == userId);
        var fruitType = await db.FruitTypePredictionPredictions.CountAsync(p => p.UserId == userId);
        var irrigation = await db.IrrigationManagementPredictions.CountAsync(p => p.UserId == userId);

        var fishDisease = await db.FishDiseaseDetectionPredictions.CountAsync(p => p.UserId == userId);
        var fishGrowth = await db.FishGrowthPredictionPredictions.CountAsync(p => p.UserId == userId);
        var fishType = await db.FishTypeDetectionPredictions.CountAsync(p => p.UserId == userId);
        var shrimpDisease = await db.ShrimpDiseaseDetectionPredictions.CountAsync(p => p.UserId == userId);
        var waterQuality = await db.WaterQualityPredictionPredictions.CountAsync(p => p.UserId == userId);
        var fishStock = await db.FishStockEliminationPredictions.CountAsync(p => p.UserId == userId);
        var shrimpStock = await db.ShrimpStockEliminationPredictions.CountAsync(p => p.UserId == userId);

        var drought = await db.DroughtRiskPredictionPredictions.CountAsync(p => p.UserId == userId);
        var flood = await db.FloodProbabilityPredictionPredictions.CountAsync(p => p.UserId == userId);
        var rainfall = await db.RainfallIntensityPredictionPredictions.CountAsync(p => p.UserId == userId);
        var shortTerm = await db.ShortTermWeatherPredictionPredictions.CountAsync(p => p.UserId == userId);

        var energy = await db.EnergyConsumptionPredictions.CountAsync(p => p.UserId == userId);
        var solar = await db.SolarPowerForecastPredictions.CountAsync(p => p.UserId == userId);

        var conversations = await db.Conversations.CountAsync(c => c.UserId == userId);

        var stats = new
        {
            User = new
            {
                user.Id,
                user.UserName,
                user.FirstName,
                user.LastName,
                user.FullName,
                user.Email,
                user.PhoneNumber,
                Role = roles.FirstOrDefault() ?? "User",
                user.IsActive,
                user.CreatedDate
            },
            Predictions = new
            {
                Agriculture = new
                {
                    Total = cropDisease + cropRec + cropYield + fertilizer + fruitRipeness + fruitType + irrigation,
                    CropDisease = cropDisease,
                    CropRecommendation = cropRec,
                    CropYield = cropYield,
                    Fertilizer = fertilizer,
                    FruitRipeness = fruitRipeness,
                    FruitType = fruitType,
                    Irrigation = irrigation
                },
                Aquaculture = new
                {
                    Total = fishDisease + fishGrowth + fishType + shrimpDisease + waterQuality + fishStock + shrimpStock,
                    FishDisease = fishDisease,
                    FishGrowth = fishGrowth,
                    FishType = fishType,
                    ShrimpDisease = shrimpDisease,
                    WaterQuality = waterQuality,
                    FishStock = fishStock,
                    ShrimpStock = shrimpStock
                },
                Weather = new
                {
                    Total = drought + flood + rainfall + shortTerm,
                    Drought = drought,
                    Flood = flood,
                    Rainfall = rainfall,
                    ShortTerm = shortTerm
                },
                Energy = new
                {
                    Total = energy + solar,
                    EnergyConsumption = energy,
                    SolarForecast = solar
                },
                Total = cropDisease + cropRec + cropYield + fertilizer + fruitRipeness + fruitType + irrigation +
                        fishDisease + fishGrowth + fishType + shrimpDisease + waterQuality + fishStock + shrimpStock +
                        drought + flood + rainfall + shortTerm +
                        energy + solar
            },
            Conversations = conversations
        };

        return Ok(ApiResponse<object>.Ok(stats, "User details and statistics retrieved"));
    }

    /// <summary>Toggle user active status (admin only)</summary>
    [HttpPost("users/{userId}/toggle-active")]
    public async Task<IActionResult> ToggleUserActive(string userId, [FromServices] UserManager<AppUser> userManager)
    {
        var user = await userManager.FindByIdAsync(userId);
        if (user == null)
            return NotFound(ApiResponse<object>.Fail("User not found"));

        var currentUserId = User.FindFirstValue(ClaimTypes.NameIdentifier);
        if (user.Id == currentUserId)
            return BadRequest(ApiResponse<object>.Fail("Cannot toggle your own active status"));

        user.IsActive = !user.IsActive;
        var result = await userManager.UpdateAsync(user);
        if (!result.Succeeded)
            return BadRequest(ApiResponse<object>.Fail("Failed to update user status"));

        return Ok(ApiResponse<object>.Ok(new { user.IsActive }, $"User has been {(user.IsActive ? "activated" : "deactivated")}"));
    }
}
