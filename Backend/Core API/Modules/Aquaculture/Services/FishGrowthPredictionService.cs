/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using System.Text.Json;
using System.Net.Http.Json;
using Agromind_Core_API.Common.Extensions;
using Agromind_Core_API.Common.Serialization;
using Agromind_Core_API.Modules.Aquaculture.DTOs;
using Agromind_Core_API.Modules.Aquaculture.Services.Interfaces;
using Microsoft.AspNetCore.Http;

namespace Agromind_Core_API.Modules.Aquaculture.Services;

public class FishGrowthPredictionService : IFishGrowthPredictionService
{
    private readonly HttpClient _http;
    private static readonly JsonSerializerOptions JsonOpts = AiInferenceJsonSerializerOptions.Instance;
    private sealed record FishGrowthAiRequest(
        float Length1,
        float Length2,
        float Length3,
        float Height,
        float Width,
        string? Species
    );

    public FishGrowthPredictionService(IHttpClientFactory factory)
    {
        _http = factory.CreateAiApiClient();
    }

    public async Task<object> PredictAsync(FishGrowthPredictionRequestDto request)
    {
        // AI API expects morphometric fields: length1/length2/length3/height/width (+ optional species).
        var aiRequest = new FishGrowthAiRequest(
            Length1: request.Weight,
            Length2: request.Length,
            Length3: request.Temperature,
            Height: request.Do,
            Width: request.Ph,
            Species: null
        );
        var response = await _http.PostAsJsonAsync("/api/aquaculture/fish-growth-prediction/predict", aiRequest, JsonOpts);
        response.EnsureSuccessStatusCode();
        return JsonSerializer.Deserialize<object>(await response.Content.ReadAsStringAsync(), JsonOpts)!;
    }
}
