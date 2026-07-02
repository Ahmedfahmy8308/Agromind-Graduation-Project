/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using System.Text.Json;

namespace Agromind_Core_API.Common.Serialization;

/// <summary>
/// JSON options for outbound calls to the Python AI API (Pydantic models use snake_case fields).
/// </summary>
public static class AiInferenceJsonSerializerOptions
{
    public static readonly JsonSerializerOptions Instance = new()
    {
        PropertyNamingPolicy = JsonNamingPolicy.SnakeCaseLower,
        PropertyNameCaseInsensitive = true,
    };
}
