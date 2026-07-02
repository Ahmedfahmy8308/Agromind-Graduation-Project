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

public class FertilizerOptimizationService : IFertilizerOptimizationService
{
    private readonly HttpClient _http;
    private static readonly JsonSerializerOptions JsonOpts = AiInferenceJsonSerializerOptions.Instance;

    public FertilizerOptimizationService(IHttpClientFactory factory)
    {
        _http = factory.CreateAiApiClient();
    }

    public async Task<object> PredictAsync(FertilizerOptimizationRequestDto request)
    {
        var body = new
        {
            soil_type = request.SoilType,
            soil_ph = request.SoilPh,
            soil_moisture = request.Moisture,
            organic_carbon = request.OrganicCarbon,
            nitrogen = request.Nitrogen,
            phosphorus = request.Phosphorous,
            potassium = request.Potassium,
            crop_type = request.CropType,
            crop_growth_stage = request.CropGrowthStage,
        };
        var response = await _http.PostAsJsonAsync("/api/agriculture/fertilizer/", body, JsonOpts);
        response.EnsureSuccessStatusCode();
        return JsonSerializer.Deserialize<object>(await response.Content.ReadAsStringAsync(), JsonOpts)!;
    }
}
