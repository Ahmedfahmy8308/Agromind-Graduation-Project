/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

namespace Agromind_Core_API.Modules.Weather.DTOs;

public record RainfallIntensityPredictionHistoryDto(
    int Id,
    string AiResultJson,
    string? LlmEnhancement,
    string RequestJson,
    DateTime CreatedAt
);

public record RainfallIntensityPredictionHistoryPageDto(
    IEnumerable<RainfallIntensityPredictionHistoryDto> Items,
    int TotalCount,
    int Page,
    int PageSize
);

public record RainfallIntensityPredictionRequestDto(
    int Year,
    int Month,
    int Day,
    float Temperature,
    float RelativeHumidity,
    float SpecificHumidity
);
