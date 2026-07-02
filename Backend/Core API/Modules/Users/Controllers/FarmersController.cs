/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using System.Security.Claims;
using Agromind_Core_API.Common.Helpers;
using Agromind_Core_API.Modules.Users.DTOs;
using Agromind_Core_API.Modules.Users.Services.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace Agromind_Core_API.Modules.Users.Controllers;

[ApiController]
[Route("api/[controller]")]
[Produces("application/json")]
[Authorize(Policy = "AuthenticatedUser")]
public class FarmersController : ControllerBase
{
    private readonly IRegularUserService _regularUserService;

    public FarmersController(IRegularUserService regularUserService)
    {
        _regularUserService = regularUserService ?? throw new ArgumentNullException(nameof(regularUserService));
    }

    /// <summary>Get current farmer profile</summary>
    [HttpGet("profile")]
    public async Task<IActionResult> GetProfile()
    {
        var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);
        if (string.IsNullOrWhiteSpace(userId))
            return Unauthorized(ApiResponse<object>.Fail("User not authenticated"));

        var profile = await _regularUserService.GetProfileAsync(userId);
        return profile is null
            ? NotFound(ApiResponse<object>.Fail("Profile not found"))
            : Ok(ApiResponse<RegularUserProfileDto>.Ok(profile, "Profile retrieved"));
    }

    /// <summary>Update current farmer profile</summary>
    [HttpPut("profile")]
    public async Task<IActionResult> UpdateProfile([FromBody] UpdateRegularUserProfileDto dto)
    {
        if (!ModelState.IsValid)
            return BadRequest(ApiResponse<object>.Fail("Invalid profile data"));

        var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);
        if (string.IsNullOrWhiteSpace(userId))
            return Unauthorized(ApiResponse<object>.Fail("User not authenticated"));

        var updated = await _regularUserService.UpdateProfileAsync(userId, dto);
        return updated
            ? Ok(ApiResponse<object>.Ok(new { }, "Profile updated"))
            : BadRequest(ApiResponse<object>.Fail("Unable to update profile"));
    }

    /// <summary>Get all farmers (admin only)</summary>
    [HttpGet]
    [Authorize(Policy = "AdminOnly")]
    public async Task<IActionResult> GetAll([FromQuery] int pageNumber = 1, [FromQuery] int pageSize = 10, [FromQuery] string? searchTerm = null)
    {
        if (pageNumber < 1 || pageSize < 1 || pageSize > 100)
            return BadRequest(ApiResponse<object>.Fail("Invalid pagination"));

        var result = await _regularUserService.GetAllAsync(pageNumber, pageSize, searchTerm);
        return Ok(ApiResponse<PagedResultDto<RegularUserProfileDto>>.Ok(result, "Farmers retrieved"));
    }

    /// <summary>Get farmer usage statistics</summary>
    [HttpGet("my-stats")]
    public async Task<IActionResult> GetMyStats([FromServices] Agromind_Core_API.Data.AppDbContext db)
    {
        var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);
        if (string.IsNullOrWhiteSpace(userId))
            return Unauthorized(ApiResponse<object>.Fail("User not authenticated"));

        var agricultureCount =
            await db.CropDiseaseDetectionPredictions.CountAsync(p => p.UserId == userId) +
            await db.CropRecommendationPredictions.CountAsync(p => p.UserId == userId) +
            await db.CropYieldPredictionPredictions.CountAsync(p => p.UserId == userId) +
            await db.FertilizerOptimizationPredictions.CountAsync(p => p.UserId == userId) +
            await db.FruitRipenessPredictionPredictions.CountAsync(p => p.UserId == userId) +
            await db.FruitTypePredictionPredictions.CountAsync(p => p.UserId == userId) +
            await db.IrrigationManagementPredictions.CountAsync(p => p.UserId == userId);

        var aquacultureCount =
            await db.FishDiseaseDetectionPredictions.CountAsync(p => p.UserId == userId) +
            await db.FishGrowthPredictionPredictions.CountAsync(p => p.UserId == userId) +
            await db.FishTypeDetectionPredictions.CountAsync(p => p.UserId == userId) +
            await db.ShrimpDiseaseDetectionPredictions.CountAsync(p => p.UserId == userId) +
            await db.WaterQualityPredictionPredictions.CountAsync(p => p.UserId == userId);

        var weatherCount =
            await db.DroughtRiskPredictionPredictions.CountAsync(p => p.UserId == userId) +
            await db.FloodProbabilityPredictionPredictions.CountAsync(p => p.UserId == userId) +
            await db.RainfallIntensityPredictionPredictions.CountAsync(p => p.UserId == userId) +
            await db.ShortTermWeatherPredictionPredictions.CountAsync(p => p.UserId == userId);

        var energyCount =
            await db.EnergyConsumptionPredictions.CountAsync(p => p.UserId == userId) +
            await db.SolarPowerForecastPredictions.CountAsync(p => p.UserId == userId);

        var conversationCount = await db.Conversations.CountAsync(p => p.UserId == userId);

        var stats = new
        {
            AgriculturePredictions = agricultureCount,
            AquaculturePredictions = aquacultureCount,
            WeatherPredictions = weatherCount,
            EnergyPredictions = energyCount,
            Conversations = conversationCount,
            TotalPredictions = agricultureCount + aquacultureCount + weatherCount + energyCount
        };

        return Ok(ApiResponse<object>.Ok(stats, "Stats retrieved"));
    }
}
