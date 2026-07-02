/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using System.Security.Claims;
using System.Text.Json;
using Agromind_Core_API.Common.Helpers;
using Agromind_Core_API.Common.Services;
using Agromind_Core_API.Modules.Agriculture.DTOs;
using Agromind_Core_API.Modules.Agriculture.Entities;
using Agromind_Core_API.Modules.Agriculture.Services.Interfaces;
using Agromind_Core_API.Modules.Agriculture.DataAccess.Repositories.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace Agromind_Core_API.Modules.Agriculture.Controllers;

[ApiController]
[Route("api/agriculture/fertilizer-optimization")]
[Authorize]
[Produces("application/json")]
public class FertilizerOptimizationController : ControllerBase
{
    private readonly IFertilizerOptimizationService _ai;
    private readonly IFertilizerOptimizationRepository _repo;
    private readonly ILLMEnhancementService _llm;

    public FertilizerOptimizationController(IFertilizerOptimizationService ai, IFertilizerOptimizationRepository repo, ILLMEnhancementService llm)
    {
        _ai = ai; _repo = repo; _llm = llm;
    }

    private string UserId => User.FindFirstValue(ClaimTypes.NameIdentifier)!;

    [HttpPost("predict")]
    public async Task<IActionResult> Predict([FromBody] FertilizerOptimizationRequestDto request)
    {
        var result = await _ai.PredictAsync(request);
        var resultJson = JsonSerializer.Serialize(result);
        var llmText = await _llm.EnhanceAsync("agriculture", "fertilizer-optimization", resultJson);

        await _repo.AddAsync(new FertilizerOptimizationPrediction
        {
            UserId = UserId,
            AiResultJson = resultJson,
            LlmEnhancement = llmText,
            Temperature = request.Temperature,
            Humidity = request.Humidity,
            Moisture = request.Moisture,
            SoilType = request.SoilType,
            CropType = request.CropType,
            Nitrogen = request.Nitrogen,
            Potassium = request.Potassium,
            Phosphorous = request.Phosphorous,
            SoilPh = request.SoilPh,
            OrganicCarbon = request.OrganicCarbon,
            CropGrowthStage = request.CropGrowthStage,
        });

        return Ok(ApiResponse<object>.Ok(new { result, llmEnhancement = llmText }));
    }

    [HttpGet("history")]
    public async Task<IActionResult> History([FromQuery] int page = 1, [FromQuery] int pageSize = 20)
    {
        var total = await _repo.GetCountAsync(UserId);
        var items = await _repo.GetHistoryAsync(UserId, page, pageSize);
        var dtos = items.Select(p => new FertilizerOptimizationHistoryDto(
            p.Id,
            p.AiResultJson,
            p.LlmEnhancement,
            PredictionHistorySerializer.RequestJson(new
            {
                p.Temperature,
                p.Humidity,
                p.Moisture,
                p.SoilType,
                p.CropType,
                p.Nitrogen,
                p.Potassium,
                p.Phosphorous,
                p.SoilPh,
                p.OrganicCarbon,
                p.CropGrowthStage,
            }),
            p.CreatedAt));
        return Ok(ApiResponse<FertilizerOptimizationHistoryPageDto>.Ok(new FertilizerOptimizationHistoryPageDto(dtos, total, page, pageSize)));
    }
}
