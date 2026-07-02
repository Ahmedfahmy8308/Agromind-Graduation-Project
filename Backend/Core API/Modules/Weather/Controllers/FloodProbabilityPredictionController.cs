/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using System.Security.Claims;
using System.Text.Json;
using Agromind_Core_API.Common.Helpers;
using Agromind_Core_API.Common.Services;
using Agromind_Core_API.Modules.Weather.DTOs;
using Agromind_Core_API.Modules.Weather.Entities;
using Agromind_Core_API.Modules.Weather.Services.Interfaces;
using Agromind_Core_API.Modules.Weather.DataAccess.Repositories.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace Agromind_Core_API.Modules.Weather.Controllers;

[ApiController]
[Route("api/weather/flood-probability")]
[Authorize]
[Produces("application/json")]
public class FloodProbabilityPredictionController : ControllerBase
{
    private readonly IFloodProbabilityPredictionService _ai;
    private readonly IFloodProbabilityPredictionRepository _repo;
    private readonly ILLMEnhancementService _llm;

    public FloodProbabilityPredictionController(IFloodProbabilityPredictionService ai, IFloodProbabilityPredictionRepository repo, ILLMEnhancementService llm)
    {
        _ai = ai; _repo = repo; _llm = llm;
    }

    private string UserId => User.FindFirstValue(ClaimTypes.NameIdentifier)!;

    [HttpPost("predict")]
    public async Task<IActionResult> Predict([FromBody] FloodProbabilityPredictionRequestDto request)
    {
        var result = await _ai.PredictAsync(request);
        var resultJson = JsonSerializer.Serialize(result);
        var llmText = await _llm.EnhanceAsync("weather", "flood-probability", resultJson);

        await _repo.AddAsync(new FloodProbabilityPredictionPrediction
        {
            UserId = UserId,
            AiResultJson = resultJson,
            LlmEnhancement = llmText,
            MonsoonIntensity = request.MonsoonIntensity,
            TopographyDrainage = request.TopographyDrainage,
            RiverManagement = request.RiverManagement,
            Deforestation = request.Deforestation,
            Urbanization = request.Urbanization,
            ClimateChange = request.ClimateChange,
            DamsQuality = request.DamsQuality,
            Siltation = request.Siltation,
            AgriculturalPractices = request.AgriculturalPractices,
            Encroachments = request.Encroachments,
            IneffectiveDisasterPreparedness = request.IneffectiveDisasterPreparedness,
            DrainageSystems = request.DrainageSystems,
            CoastalVulnerability = request.CoastalVulnerability,
            Landslides = request.Landslides,
            Watersheds = request.Watersheds,
            DeterioratingInfrastructure = request.DeterioratingInfrastructure,
            PopulationScore = request.PopulationScore,
            WetlandLoss = request.WetlandLoss,
            InadequatePlanning = request.InadequatePlanning,
            PoliticalFactors = request.PoliticalFactors,
            AspectRatio = request.AspectRatio,
        });

        return Ok(ApiResponse<object>.Ok(new { result, llmEnhancement = llmText }));
    }

    [HttpGet("history")]
    public async Task<IActionResult> History([FromQuery] int page = 1, [FromQuery] int pageSize = 20)
    {
        var total = await _repo.GetCountAsync(UserId);
        var items = await _repo.GetHistoryAsync(UserId, page, pageSize);
        var dtos = items.Select(p => new FloodProbabilityPredictionHistoryDto(
            p.Id,
            p.AiResultJson,
            p.LlmEnhancement,
            PredictionHistorySerializer.RequestJson(new
            {
                p.MonsoonIntensity,
                p.TopographyDrainage,
                p.RiverManagement,
                p.Deforestation,
                p.Urbanization,
                p.ClimateChange,
                p.DamsQuality,
                p.Siltation,
                p.AgriculturalPractices,
                p.Encroachments,
                p.IneffectiveDisasterPreparedness,
                p.DrainageSystems,
                p.CoastalVulnerability,
                p.Landslides,
                p.Watersheds,
                p.DeterioratingInfrastructure,
                p.PopulationScore,
                p.WetlandLoss,
                p.InadequatePlanning,
                p.PoliticalFactors,
                p.AspectRatio,
            }),
            p.CreatedAt));
        return Ok(ApiResponse<FloodProbabilityPredictionHistoryPageDto>.Ok(new FloodProbabilityPredictionHistoryPageDto(dtos, total, page, pageSize)));
    }
}
