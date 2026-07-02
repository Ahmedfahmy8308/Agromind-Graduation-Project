/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using System.Security.Claims;
using System.Text.Json;
using Agromind_Core_API.Common.Helpers;
using Agromind_Core_API.Common.Services;
using Agromind_Core_API.Modules.Aquaculture.DTOs;
using Agromind_Core_API.Modules.Aquaculture.Entities;
using Agromind_Core_API.Modules.Aquaculture.Services.Interfaces;
using Agromind_Core_API.Modules.Aquaculture.DataAccess.Repositories.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace Agromind_Core_API.Modules.Aquaculture.Controllers;

[ApiController]
[Route("api/aquaculture/water-quality")]
[Authorize]
[Produces("application/json")]
public class WaterQualityPredictionController : ControllerBase
{
    private readonly IWaterQualityPredictionService _ai;
    private readonly IWaterQualityPredictionRepository _repo;
    private readonly ILLMEnhancementService _llm;

    public WaterQualityPredictionController(IWaterQualityPredictionService ai, IWaterQualityPredictionRepository repo, ILLMEnhancementService llm)
    {
        _ai = ai; _repo = repo; _llm = llm;
    }

    private string UserId => User.FindFirstValue(ClaimTypes.NameIdentifier)!;

    [HttpPost("predict")]
    public async Task<IActionResult> Predict([FromBody] WaterQualityPredictionRequestDto request)
    {
        var result = await _ai.PredictAsync(request);
        var resultJson = JsonSerializer.Serialize(result);
        var llmText = await _llm.EnhanceAsync("aquaculture", "water-quality", resultJson);

        await _repo.AddAsync(new WaterQualityPredictionPrediction
        {
            UserId = UserId,
            AiResultJson = resultJson,
            LlmEnhancement = llmText,
            Ph = request.Ph,
            Temperature = request.Temperature,
            Turbidity = request.Turbidity,
            Do = request.Do,
            Nh3 = request.Nh3,
            No2 = request.No2,
            No3 = request.No3,
        });

        return Ok(ApiResponse<object>.Ok(new { result, llmEnhancement = llmText }));
    }

    [HttpGet("history")]
    public async Task<IActionResult> History([FromQuery] int page = 1, [FromQuery] int pageSize = 20)
    {
        var total = await _repo.GetCountAsync(UserId);
        var items = await _repo.GetHistoryAsync(UserId, page, pageSize);
        var dtos = items.Select(p => new WaterQualityPredictionHistoryDto(
            p.Id,
            p.AiResultJson,
            p.LlmEnhancement,
            PredictionHistorySerializer.RequestJson(new
            {
                p.Ph,
                p.Temperature,
                p.Turbidity,
                Do = p.Do,
                NH3 = p.Nh3,
                NO2 = p.No2,
                NO3 = p.No3,
            }),
            p.CreatedAt));
        return Ok(ApiResponse<WaterQualityPredictionHistoryPageDto>.Ok(new WaterQualityPredictionHistoryPageDto(dtos, total, page, pageSize)));
    }
}
