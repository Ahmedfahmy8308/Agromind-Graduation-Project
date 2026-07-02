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
[Route("api/weather/rainfall-intensity")]
[Authorize]
[Produces("application/json")]
public class RainfallIntensityPredictionController : ControllerBase
{
    private readonly IRainfallIntensityPredictionService _ai;
    private readonly IRainfallIntensityPredictionRepository _repo;
    private readonly ILLMEnhancementService _llm;

    public RainfallIntensityPredictionController(IRainfallIntensityPredictionService ai, IRainfallIntensityPredictionRepository repo, ILLMEnhancementService llm)
    {
        _ai = ai; _repo = repo; _llm = llm;
    }

    private string UserId => User.FindFirstValue(ClaimTypes.NameIdentifier)!;

    [HttpPost("predict")]
    public async Task<IActionResult> Predict([FromBody] RainfallIntensityPredictionRequestDto request)
    {
        var result = await _ai.PredictAsync(request);
        var resultJson = JsonSerializer.Serialize(result);
        var llmText = await _llm.EnhanceAsync("weather", "rainfall-intensity", resultJson);

        await _repo.AddAsync(new RainfallIntensityPredictionPrediction
        {
            UserId = UserId,
            AiResultJson = resultJson,
            LlmEnhancement = llmText,
            Year = request.Year,
            Month = request.Month,
            Day = request.Day,
            Temperature = request.Temperature,
            RelativeHumidity = request.RelativeHumidity,
            SpecificHumidity = request.SpecificHumidity,
        });

        return Ok(ApiResponse<object>.Ok(new { result, llmEnhancement = llmText }));
    }

    [HttpGet("history")]
    public async Task<IActionResult> History([FromQuery] int page = 1, [FromQuery] int pageSize = 20)
    {
        var total = await _repo.GetCountAsync(UserId);
        var items = await _repo.GetHistoryAsync(UserId, page, pageSize);
        var dtos = items.Select(p => new RainfallIntensityPredictionHistoryDto(
            p.Id,
            p.AiResultJson,
            p.LlmEnhancement,
            PredictionHistorySerializer.RequestJson(new
            {
                p.Year,
                p.Month,
                p.Day,
                p.Temperature,
                RelativeHumidity = p.RelativeHumidity,
                SpecificHumidity = p.SpecificHumidity,
            }),
            p.CreatedAt));
        return Ok(ApiResponse<RainfallIntensityPredictionHistoryPageDto>.Ok(new RainfallIntensityPredictionHistoryPageDto(dtos, total, page, pageSize)));
    }
}
