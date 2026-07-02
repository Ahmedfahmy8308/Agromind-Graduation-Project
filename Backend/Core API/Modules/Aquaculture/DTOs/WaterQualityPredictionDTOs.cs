/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

namespace Agromind_Core_API.Modules.Aquaculture.DTOs;

public record WaterQualityPredictionHistoryDto(
    int Id,
    string AiResultJson,
    string? LlmEnhancement,
    string RequestJson,
    DateTime CreatedAt
);

public record WaterQualityPredictionHistoryPageDto(
    IEnumerable<WaterQualityPredictionHistoryDto> Items,
    int TotalCount,
    int Page,
    int PageSize
);

public record WaterQualityPredictionRequestDto(
    float Ph,
    float Temperature,
    float Turbidity,
    float Do,
    float Nh3,
    float No2,
    float No3
);
