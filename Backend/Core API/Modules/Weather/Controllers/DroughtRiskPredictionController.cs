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
[Route("api/weather/drought-risk")]
[Authorize]
[Produces("application/json")]
public class DroughtRiskPredictionController : ControllerBase
{
    private readonly IDroughtRiskPredictionService _ai;
    private readonly IDroughtRiskPredictionRepository _repo;
    private readonly ILLMEnhancementService _llm;

    public DroughtRiskPredictionController(IDroughtRiskPredictionService ai, IDroughtRiskPredictionRepository repo, ILLMEnhancementService llm)
    {
        _ai = ai; _repo = repo; _llm = llm;
    }

    private string UserId => User.FindFirstValue(ClaimTypes.NameIdentifier)!;

    [HttpPost("predict")]
    public async Task<IActionResult> Predict([FromBody] DroughtRiskPredictionRequestDto request)
    {
        var result = await _ai.PredictAsync(request);
        var resultJson = JsonSerializer.Serialize(result);
        var llmText = await _llm.EnhanceAsync("weather", "drought-risk", resultJson);

        await _repo.AddAsync(new DroughtRiskPredictionPrediction
        {
            UserId = UserId,
            AiResultJson = resultJson,
            LlmEnhancement = llmText,
            Rh2m = request.Rh2m,
            T2mMax = request.T2mMax,
            T2mMin = request.T2mMin,
            T2m = request.T2m,
            Ws2m = request.Ws2m,
            AllskySfcSwDwn = request.AllskySfcSwDwn,
            Prectotcorr = request.Prectotcorr,
            Spei = request.Spei,
            Latitude = request.Latitude,
            Longitude = request.Longitude,
            Month = request.Month,
        });

        return Ok(ApiResponse<object>.Ok(new { result, llmEnhancement = llmText }));
    }

    [HttpGet("history")]
    public async Task<IActionResult> History([FromQuery] int page = 1, [FromQuery] int pageSize = 20)
    {
        var total = await _repo.GetCountAsync(UserId);
        var items = await _repo.GetHistoryAsync(UserId, page, pageSize);
        var dtos = items.Select(p => new DroughtRiskPredictionHistoryDto(
            p.Id,
            p.AiResultJson,
            p.LlmEnhancement,
            PredictionHistorySerializer.RequestJson(new
            {
                p.Rh2m,
                p.T2mMax,
                p.T2mMin,
                p.T2m,
                p.Ws2m,
                p.AllskySfcSwDwn,
                p.Prectotcorr,
                p.Spei,
                p.Latitude,
                p.Longitude,
                p.Month,
            }),
            p.CreatedAt));
        return Ok(ApiResponse<DroughtRiskPredictionHistoryPageDto>.Ok(new DroughtRiskPredictionHistoryPageDto(dtos, total, page, pageSize)));
    }
}
