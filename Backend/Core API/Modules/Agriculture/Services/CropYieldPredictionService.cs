/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using System.Text.Json;
using System.Net.Http.Json;
using Agromind_Core_API.Common.Extensions;
using Agromind_Core_API.Common.Serialization;
using Agromind_Core_API.Modules.Agriculture.DTOs;
using Agromind_Core_API.Modules.Agriculture.Services.Interfaces;
using Microsoft.AspNetCore.Http;

namespace Agromind_Core_API.Modules.Agriculture.Services;

public class CropYieldPredictionService : ICropYieldPredictionService
{
    private readonly HttpClient _http;
    private static readonly JsonSerializerOptions JsonOpts = AiInferenceJsonSerializerOptions.Instance;
    private sealed record CropYieldAiRequest(
        string Area,
        string Item,
        int Year,
        float AvgRainfall,
        float Pesticides,
        float AvgTemperature
    );

    public CropYieldPredictionService(IHttpClientFactory factory)
    {
        _http = factory.CreateAiApiClient();
    }

    public async Task<object> PredictAsync(CropYieldPredictionRequestDto request)
    {
        var parsedYear = int.TryParse(request.Season, out var y) ? y : DateTime.UtcNow.Year;
        // AI API expects snake_case crop-yield schema (area/item/year/avg_rainfall/...).
        var aiRequest = new CropYieldAiRequest(
            Area: request.StateName,
            Item: request.CropName,
            Year: parsedYear,
            AvgRainfall: request.SoilMoisture,
            Pesticides: request.Humidity,
            AvgTemperature: request.Temperature
        );
        var response = await _http.PostAsJsonAsync("/api/agriculture/crop-yield/", aiRequest, JsonOpts);
        response.EnsureSuccessStatusCode();
        return JsonSerializer.Deserialize<object>(await response.Content.ReadAsStringAsync(), JsonOpts)!;
    }
}
