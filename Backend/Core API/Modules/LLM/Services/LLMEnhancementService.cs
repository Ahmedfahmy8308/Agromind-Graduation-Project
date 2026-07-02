/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using System;
using System.Collections.Generic;
using System.Net.Http.Json;
using System.Text.Json;
using Agromind_Core_API.Common.Extensions;
using Agromind_Core_API.Modules.LLM.Services.Interfaces;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Http;

namespace Agromind_Core_API.Modules.LLM.Services;

public class LLMEnhancementService : ILLMEnhancementService
{
    private readonly ILogger<LLMEnhancementService> _logger;
    private readonly IHttpClientFactory _httpClientFactory;
    private readonly IWebHostEnvironment _env;
    private readonly IHttpContextAccessor _httpContextAccessor;

    public LLMEnhancementService(
        ILogger<LLMEnhancementService> logger,
        IHttpClientFactory httpClientFactory,
        IWebHostEnvironment env,
        IHttpContextAccessor httpContextAccessor)
    {
        _logger = logger;
        _httpClientFactory = httpClientFactory;
        _env = env;
        _httpContextAccessor = httpContextAccessor;
    }

    public async Task<string?> EnhanceAsync(string moduleContext, string operation, string resultJson, string? userName = null)
    {
        var client = _httpClientFactory.CreateLlmApiClient();
        var endpoint = ResolveEndpoint(moduleContext);
        if (string.IsNullOrEmpty(userName))
        {
            var user = _httpContextAccessor.HttpContext?.User;
            userName = user?.FindFirst("full_name")?.Value ?? user?.FindFirst(System.Security.Claims.ClaimTypes.Name)?.Value;
        }

        // Dictionary keys must stay snake_case so the Python LLM API (Pydantic) binds fields reliably.
        var payload = new Dictionary<string, object?>
        {
            ["message"] = resultJson,
            ["source_module"] = moduleContext,
            ["ml_operation"] = operation,
            ["input_basis"] = "ml_result_only",
            ["max_new_tokens"] = 220,
            ["temperature"] = 0.35,
            ["top_p"] = 0.9,
            ["response_mode"] = "balanced",
            ["user_name"] = userName
        };

        try
        {
            var response = await client.PostAsJsonAsync(endpoint, payload);
            response.EnsureSuccessStatusCode();

            var body = await response.Content.ReadAsStringAsync();
            using var document = JsonDocument.Parse(body);
            return document.RootElement.GetProperty("response").GetString();
        }
        catch (Exception ex)
        {
            _logger.LogWarning(ex, "LLM enhancement failed for {ModuleContext}/{Operation}", moduleContext, operation);
            if (_env.IsDevelopment())
            {
                return "[Dev Stub] LLM enhancement is not available right now. Start the LLM API on port 5010 to get live human-style response text.";
            }
            return "LLM enhancement is not available right now.";
        }
    }

    private static string ResolveEndpoint(string moduleContext)
        => moduleContext.Trim().ToLowerInvariant() switch
        {
            "agriculture" => "/api/agriculture/",
            "aquaculture" => "/api/aquaculture/",
            "weather" => "/api/weather/",
            "energy" => "/api/energy/",
            _ => "/api/chat/",
        };
}
