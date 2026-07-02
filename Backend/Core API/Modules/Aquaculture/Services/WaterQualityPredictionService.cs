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

public class WaterQualityPredictionService : IWaterQualityPredictionService
{
    private readonly HttpClient _http;
    private static readonly JsonSerializerOptions JsonOpts = AiInferenceJsonSerializerOptions.Instance;

    public WaterQualityPredictionService(IHttpClientFactory factory)
    {
        _http = factory.CreateAiApiClient();
    }

    public async Task<object> PredictAsync(WaterQualityPredictionRequestDto request)
    {
        // Use explicit JSON keys: System.Text.Json SnakeCaseLower maps H2S → "h2_s" but Pydantic expects "h2s".
        var body = new Dictionary<string, object?>
        {
            ["temperature"] = request.Temperature,
            ["turbidity"] = request.Turbidity,
            ["dissolved_oxygen"] = request.Do,
            ["bod"] = 5.0,
            ["co2"] = 8.0,
            ["ph"] = request.Ph,
            ["alkalinity"] = 120.0,
            ["hardness"] = 120.0,
            ["calcium"] = 40.0,
            ["ammonia"] = request.Nh3,
            ["nitrite"] = request.No2,
            ["phosphorus"] = request.No3,
            ["h2s"] = 0.01,
            ["plankton"] = 2500.0
        };
        var response = await _http.PostAsJsonAsync("/api/aquaculture/water-quality-prediction/predict", body, JsonOpts);
        response.EnsureSuccessStatusCode();
        return JsonSerializer.Deserialize<object>(await response.Content.ReadAsStringAsync(), JsonOpts)!;
    }
}
