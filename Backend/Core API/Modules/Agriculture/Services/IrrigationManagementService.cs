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

public class IrrigationManagementService : IIrrigationManagementService
{
    private readonly HttpClient _http;
    private static readonly JsonSerializerOptions JsonOpts = AiInferenceJsonSerializerOptions.Instance;

    public IrrigationManagementService(IHttpClientFactory factory)
    {
        _http = factory.CreateAiApiClient();
    }

    public async Task<object> PredictAsync(IrrigationManagementRequestDto request)
    {
        var body = new
        {
            nitrogen = request.Nitrogen,
            phosphorus = request.Phosphorus,
            potassium = request.Potassium,
            temperature = request.Temperature,
            humidity = request.Humidity,
            ph = request.Ph,
            rainfall = request.Rainfall,
            crop = request.Crop,
        };
        var response = await _http.PostAsJsonAsync("/api/agriculture/irrigation/", body, JsonOpts);
        response.EnsureSuccessStatusCode();
        return JsonSerializer.Deserialize<object>(await response.Content.ReadAsStringAsync(), JsonOpts)!;
    }
}
