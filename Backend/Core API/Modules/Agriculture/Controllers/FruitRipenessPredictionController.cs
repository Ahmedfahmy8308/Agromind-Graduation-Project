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
[Route("api/agriculture/fruit-ripeness")]
[Authorize]
[Produces("application/json")]
public class FruitRipenessPredictionController : ControllerBase
{
    private readonly IFruitRipenessPredictionService _ai;
    private readonly IFruitRipenessPredictionRepository _repo;
    private readonly ILLMEnhancementService _llm;
    private readonly IFileUploadService _fileUpload;

    public FruitRipenessPredictionController(IFruitRipenessPredictionService ai, IFruitRipenessPredictionRepository repo, ILLMEnhancementService llm, IFileUploadService fileUpload)
    {
        _ai = ai; _repo = repo; _llm = llm;
        _fileUpload = fileUpload;
    }

    private string UserId => User.FindFirstValue(ClaimTypes.NameIdentifier)!;

    [HttpPost("predict")]
    [Consumes("multipart/form-data")]
    public async Task<IActionResult> Predict(IFormFile image)
    {
        var imageUrl = await _fileUpload.SaveImageAsync(image, "agriculture", "fruit-ripeness");
        var result = await _ai.PredictAsync(image);
        var resultJson = JsonSerializer.Serialize(result);
        var llmText = await _llm.EnhanceAsync("agriculture", "fruit-ripeness", resultJson);

        await _repo.AddAsync(new FruitRipenessPredictionPrediction
        {
            UserId = UserId,
            AiResultJson = resultJson,
            LlmEnhancement = llmText,
            ImageUrl = imageUrl
        });

        return Ok(ApiResponse<object>.Ok(new { result, llmEnhancement = llmText, imageUrl }));
    }

    [HttpGet("history")]
    public async Task<IActionResult> History([FromQuery] int page = 1, [FromQuery] int pageSize = 20)
    {
        var total = await _repo.GetCountAsync(UserId);
        var items = await _repo.GetHistoryAsync(UserId, page, pageSize);
        var dtos = items.Select(p => new FruitRipenessPredictionHistoryDto(
            p.Id,
            p.AiResultJson,
            p.LlmEnhancement,
            PredictionHistorySerializer.RequestJson(new { imageUrl = p.ImageUrl }),
            p.ImageUrl,
            p.CreatedAt));
        return Ok(ApiResponse<FruitRipenessPredictionHistoryPageDto>.Ok(new FruitRipenessPredictionHistoryPageDto(dtos, total, page, pageSize)));
    }
}
