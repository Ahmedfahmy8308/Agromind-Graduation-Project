/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using System.Text.Json;

namespace Agromind_Core_API.Common.Helpers;

/// <summary>Serializes stored request fields for prediction history (camelCase JSON).</summary>
public static class PredictionHistorySerializer
{
    private static readonly JsonSerializerOptions Options = new()
    {
        PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
        WriteIndented = false,
    };

    public static string RequestJson<T>(T payload) => JsonSerializer.Serialize(payload, Options);
}
