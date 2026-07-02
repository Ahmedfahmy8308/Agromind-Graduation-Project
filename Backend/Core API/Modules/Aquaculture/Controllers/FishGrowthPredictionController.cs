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
[Route("api/aquaculture/fish-growth")]
[Authorize]
[Produces("application/json")]
public class FishGrowthPredictionController : ControllerBase
{
    private readonly IFishGrowthPredictionService _ai;
    private readonly IFishGrowthPredictionRepository _repo;
    private readonly ILLMEnhancementService _llm;

    public FishGrowthPredictionController(IFishGrowthPredictionService ai, IFishGrowthPredictionRepository repo, ILLMEnhancementService llm)
    {
        _ai = ai; _repo = repo; _llm = llm;
    }

    private string UserId => User.FindFirstValue(ClaimTypes.NameIdentifier)!;

    [HttpPost("predict")]
    public async Task<IActionResult> Predict([FromBody] FishGrowthPredictionRequestDto request)
    {
        var result = await _ai.PredictAsync(request);
        var resultJson = JsonSerializer.Serialize(result);
        var llmText = await _llm.EnhanceAsync("aquaculture", "fish-growth", resultJson);

        await _repo.AddAsync(new FishGrowthPredictionPrediction
        {
            UserId = UserId,
            AiResultJson = resultJson,
            LlmEnhancement = llmText,
            Weight = request.Weight,
            Length = request.Length,
            Temperature = request.Temperature,
            Do = request.Do,
            Ph = request.Ph,
            Ammonia = request.Ammonia,
            Nitrate = request.Nitrate,
            FeedProvided = request.FeedProvided,
        });

        return Ok(ApiResponse<object>.Ok(new { result, llmEnhancement = llmText }));
    }

    [HttpGet("history")]
    public async Task<IActionResult> History([FromQuery] int page = 1, [FromQuery] int pageSize = 20)
    {
        var total = await _repo.GetCountAsync(UserId);
        var items = await _repo.GetHistoryAsync(UserId, page, pageSize);
        var dtos = items.Select(p => new FishGrowthPredictionHistoryDto(
            p.Id,
            p.AiResultJson,
            p.LlmEnhancement,
            PredictionHistorySerializer.RequestJson(new
            {
                p.Weight,
                p.Length,
                p.Temperature,
                Do = p.Do,
                p.Ph,
                Ammonia = p.Ammonia,
                Nitrate = p.Nitrate,
                FeedProvided = p.FeedProvided,
            }),
            p.CreatedAt));
        return Ok(ApiResponse<FishGrowthPredictionHistoryPageDto>.Ok(new FishGrowthPredictionHistoryPageDto(dtos, total, page, pageSize)));
    }
}
