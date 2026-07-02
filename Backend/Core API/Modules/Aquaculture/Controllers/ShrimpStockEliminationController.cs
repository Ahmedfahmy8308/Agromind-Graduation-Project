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
[Route("api/aquaculture/shrimp-stock-elimination")]
[Authorize]
[Produces("application/json")]
public class ShrimpStockEliminationController : ControllerBase
{
    private readonly IShrimpStockEliminationService _ai;
    private readonly IShrimpStockEliminationRepository _repo;
    private readonly ILLMEnhancementService _llm;
    private readonly IFileUploadService _fileUpload;

    public ShrimpStockEliminationController(IShrimpStockEliminationService ai, IShrimpStockEliminationRepository repo, ILLMEnhancementService llm, IFileUploadService fileUpload)
    {
        _ai = ai; _repo = repo; _llm = llm;
        _fileUpload = fileUpload;
    }

    private string UserId => User.FindFirstValue(ClaimTypes.NameIdentifier)!;

    [HttpPost("predict")]
    [Consumes("multipart/form-data")]
    public async Task<IActionResult> Predict(IFormFile image)
    {
        if (image == null || image.Length == 0) return BadRequest(ApiResponse<object>.Fail("Image is required."));
        var imageUrl = await _fileUpload.SaveImageAsync(image, "aquaculture", "shrimp-stock");
        var result = await _ai.PredictAsync(image);
        var resultJson = JsonSerializer.Serialize(result);
        var llmText = await _llm.EnhanceAsync("aquaculture", "shrimp-stock-elimination", resultJson);

        await _repo.AddAsync(new ShrimpStockEliminationPrediction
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
        var (items, total) = await _repo.GetByUserIdAsync(UserId, page, pageSize);
        var dtos = items.Select(p => new ShrimpStockEliminationHistoryDto(
            p.Id,
            p.AiResultJson,
            p.LlmEnhancement,
            PredictionHistorySerializer.RequestJson(new { imageUrl = p.ImageUrl }),
            p.ImageUrl,
            p.CreatedAt));
        return Ok(ApiResponse<ShrimpStockEliminationHistoryPageDto>.Ok(new ShrimpStockEliminationHistoryPageDto(dtos, total, page, pageSize)));
    }
}
