/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using System.Text.Json;
using System.Net.Http.Json;
using Agromind_Core_API.Common.Extensions;
using Agromind_Core_API.Common.Serialization;
using Agromind_Core_API.Modules.Weather.DTOs;
using Agromind_Core_API.Modules.Weather.Services.Interfaces;
using Microsoft.AspNetCore.Http;

namespace Agromind_Core_API.Modules.Weather.Services;

public class RainfallIntensityPredictionService : IRainfallIntensityPredictionService
{
    private readonly HttpClient _http;
    private static readonly JsonSerializerOptions JsonOpts = AiInferenceJsonSerializerOptions.Instance;

    public RainfallIntensityPredictionService(IHttpClientFactory factory)
    {
        _http = factory.CreateAiApiClient();
    }

    public async Task<object> PredictAsync(RainfallIntensityPredictionRequestDto request)
    {
        var response = await _http.PostAsJsonAsync("/api/weather/rainfall-intensity-prediction/predict", request, JsonOpts);
        response.EnsureSuccessStatusCode();
        return JsonSerializer.Deserialize<object>(await response.Content.ReadAsStringAsync(), JsonOpts)!;
    }
}
