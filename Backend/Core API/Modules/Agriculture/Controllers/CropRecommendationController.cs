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
[Route("api/agriculture/crop-recommendation")]
[Authorize]
[Produces("application/json")]
public class CropRecommendationController : ControllerBase
{
    private readonly ICropRecommendationService _ai;
    private readonly ICropRecommendationRepository _repo;
    private readonly ILLMEnhancementService _llm;

    public CropRecommendationController(ICropRecommendationService ai, ICropRecommendationRepository repo, ILLMEnhancementService llm)
    {
        _ai = ai; _repo = repo; _llm = llm;
    }

    private string UserId => User.FindFirstValue(ClaimTypes.NameIdentifier)!;

    [HttpPost("predict")]
    public async Task<IActionResult> Predict([FromBody] CropRecommendationRequestDto request)
    {
        var result = await _ai.PredictAsync(request);
        var resultJson = JsonSerializer.Serialize(result);
        var llmText = await _llm.EnhanceAsync("agriculture", "crop-recommendation", resultJson);

        await _repo.AddAsync(new CropRecommendationPrediction
        {
            UserId = UserId,
            AiResultJson = resultJson,
            LlmEnhancement = llmText,
            N = request.N,
            P = request.P,
            K = request.K,
            Temperature = request.Temperature,
            Humidity = request.Humidity,
            Ph = request.Ph,
            Rainfall = request.Rainfall,
        });

        return Ok(ApiResponse<object>.Ok(new { result, llmEnhancement = llmText }));
    }

    [HttpGet("history")]
    public async Task<IActionResult> History([FromQuery] int page = 1, [FromQuery] int pageSize = 20)
    {
        var total = await _repo.GetCountAsync(UserId);
        var items = await _repo.GetHistoryAsync(UserId, page, pageSize);
        var dtos = items.Select(p => new CropRecommendationHistoryDto(
            p.Id,
            p.AiResultJson,
            p.LlmEnhancement,
            PredictionHistorySerializer.RequestJson(new { p.N, p.P, p.K, p.Temperature, p.Humidity, p.Ph, p.Rainfall }),
            p.CreatedAt));
        return Ok(ApiResponse<CropRecommendationHistoryPageDto>.Ok(new CropRecommendationHistoryPageDto(dtos, total, page, pageSize)));
    }
}
