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
[Route("api/agriculture/irrigation-management")]
[Authorize]
[Produces("application/json")]
public class IrrigationManagementController : ControllerBase
{
    private readonly IIrrigationManagementService _ai;
    private readonly IIrrigationManagementRepository _repo;
    private readonly ILLMEnhancementService _llm;

    public IrrigationManagementController(IIrrigationManagementService ai, IIrrigationManagementRepository repo, ILLMEnhancementService llm)
    {
        _ai = ai; _repo = repo; _llm = llm;
    }

    private string UserId => User.FindFirstValue(ClaimTypes.NameIdentifier)!;

    [HttpPost("predict")]
    public async Task<IActionResult> Predict([FromBody] IrrigationManagementRequestDto request)
    {
        var result = await _ai.PredictAsync(request);
        var resultJson = JsonSerializer.Serialize(result);
        var llmText = await _llm.EnhanceAsync("agriculture", "irrigation-management", resultJson);

        await _repo.AddAsync(new IrrigationManagementPrediction
        {
            UserId = UserId,
            AiResultJson = resultJson,
            LlmEnhancement = llmText,
            Nitrogen = request.Nitrogen,
            Phosphorus = request.Phosphorus,
            Potassium = request.Potassium,
            Temperature = request.Temperature,
            Humidity = request.Humidity,
            SoilPh = request.Ph,
            Rainfall = request.Rainfall,
            CropName = request.Crop,
        });

        return Ok(ApiResponse<object>.Ok(new { result, llmEnhancement = llmText }));
    }

    [HttpGet("history")]
    public async Task<IActionResult> History([FromQuery] int page = 1, [FromQuery] int pageSize = 20)
    {
        var total = await _repo.GetCountAsync(UserId);
        var items = await _repo.GetHistoryAsync(UserId, page, pageSize);
        var dtos = items.Select(p => new IrrigationManagementHistoryDto(
            p.Id,
            p.AiResultJson,
            p.LlmEnhancement,
            PredictionHistorySerializer.RequestJson(new
            {
                p.Nitrogen,
                p.Phosphorus,
                p.Potassium,
                p.Temperature,
                p.Humidity,
                p.SoilPh,
                p.Rainfall,
                crop = p.CropName,
            }),
            p.CreatedAt));
        return Ok(ApiResponse<IrrigationManagementHistoryPageDto>.Ok(new IrrigationManagementHistoryPageDto(dtos, total, page, pageSize)));
    }
}
