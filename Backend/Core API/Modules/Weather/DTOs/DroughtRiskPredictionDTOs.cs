/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

namespace Agromind_Core_API.Modules.Weather.DTOs;

public record DroughtRiskPredictionHistoryDto(
    int Id,
    string AiResultJson,
    string? LlmEnhancement,
    string RequestJson,
    DateTime CreatedAt
);

public record DroughtRiskPredictionHistoryPageDto(
    IEnumerable<DroughtRiskPredictionHistoryDto> Items,
    int TotalCount,
    int Page,
    int PageSize
);

public record DroughtRiskPredictionRequestDto(
    float Rh2m,
    float T2mMax,
    float T2mMin,
    float T2m,
    float Ws2m,
    float AllskySfcSwDwn,
    float Prectotcorr,
    float Spei,
    float Latitude,
    float Longitude,
    int Month
);
