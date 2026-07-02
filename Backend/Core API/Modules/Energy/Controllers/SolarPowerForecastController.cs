/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using System.Security.Claims;
using System.Text.Json;
using Agromind_Core_API.Common.Helpers;
using Agromind_Core_API.Common.Services;
using Agromind_Core_API.Modules.Energy.DTOs;
using Agromind_Core_API.Modules.Energy.Entities;
using Agromind_Core_API.Modules.Energy.Services.Interfaces;
using Agromind_Core_API.Modules.Energy.DataAccess.Repositories.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace Agromind_Core_API.Modules.Energy.Controllers;

[ApiController]
[Route("api/energy/solar-power")]
[Authorize]
[Produces("application/json")]
public class SolarPowerForecastController : ControllerBase
{
    private readonly ISolarPowerForecastService _ai;
    private readonly ISolarPowerForecastRepository _repo;
    private readonly ILLMEnhancementService _llm;

    public SolarPowerForecastController(ISolarPowerForecastService ai, ISolarPowerForecastRepository repo, ILLMEnhancementService llm)
    {
        _ai = ai; _repo = repo; _llm = llm;
    }

    private string UserId => User.FindFirstValue(ClaimTypes.NameIdentifier)!;

    [HttpPost("predict")]
    public async Task<IActionResult> Predict([FromBody] object request)
    {
        var result = await _ai.PredictAsync(request);
        var resultJson = JsonSerializer.Serialize(result);
        var llmText = await _llm.EnhanceAsync("energy", "solar-power", resultJson);

        await _repo.AddAsync(new SolarPowerForecastPrediction
        {
            UserId = UserId,
            AiResultJson = resultJson,
            LlmEnhancement = llmText,
            InputJson = JsonSerializer.Serialize(request),
        });

        return Ok(ApiResponse<object>.Ok(new { result, llmEnhancement = llmText }));
    }

    [HttpGet("history")]
    public async Task<IActionResult> History([FromQuery] int page = 1, [FromQuery] int pageSize = 20)
    {
        var total = await _repo.GetCountAsync(UserId);
        var items = await _repo.GetHistoryAsync(UserId, page, pageSize);
        var dtos = items.Select(p => new SolarPowerForecastHistoryDto(p.Id, p.AiResultJson, p.LlmEnhancement, p.InputJson, p.CreatedAt));
        return Ok(ApiResponse<SolarPowerForecastHistoryPageDto>.Ok(new SolarPowerForecastHistoryPageDto(dtos, total, page, pageSize)));
    }
}
