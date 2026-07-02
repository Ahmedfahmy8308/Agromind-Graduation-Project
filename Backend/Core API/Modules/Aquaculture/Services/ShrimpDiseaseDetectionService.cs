/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using System.Text.Json;
using System.Net.Http.Headers;
using System.Net.Http.Json;
using Agromind_Core_API.Common.Extensions;
using Agromind_Core_API.Common.Serialization;
using Agromind_Core_API.Modules.Aquaculture.DTOs;
using Agromind_Core_API.Modules.Aquaculture.Services.Interfaces;
using Microsoft.AspNetCore.Http;

namespace Agromind_Core_API.Modules.Aquaculture.Services;

public class ShrimpDiseaseDetectionService : IShrimpDiseaseDetectionService
{
    private readonly HttpClient _http;
    private static readonly JsonSerializerOptions JsonOpts = AiInferenceJsonSerializerOptions.Instance;

    public ShrimpDiseaseDetectionService(IHttpClientFactory factory)
    {
        _http = factory.CreateAiApiClient();
    }

    public async Task<object> PredictAsync(IFormFile image)
    {
        using var content = new MultipartFormDataContent();
        using var stream = image.OpenReadStream();
        using var streamContent = new StreamContent(stream);
        streamContent.Headers.ContentType = MediaTypeHeaderValue.Parse(image.ContentType ?? "application/octet-stream");
        content.Add(streamContent, "image", image.FileName);

        var response = await _http.PostAsync("/api/aquaculture/shrimp-disease-detection/predict", content);
        response.EnsureSuccessStatusCode();
        return JsonSerializer.Deserialize<object>(await response.Content.ReadAsStringAsync(), JsonOpts)!;
    }
}
