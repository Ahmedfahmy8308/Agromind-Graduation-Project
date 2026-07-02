/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

namespace Agromind_Core_API.Modules.Agriculture.DTOs;

public record CropRecommendationHistoryDto(
    int Id,
    string AiResultJson,
    string? LlmEnhancement,
    string RequestJson,
    DateTime CreatedAt
);

public record CropRecommendationHistoryPageDto(
    IEnumerable<CropRecommendationHistoryDto> Items,
    int TotalCount,
    int Page,
    int PageSize
);

public record CropRecommendationRequestDto(
    float N,
    float P,
    float K,
    float Temperature,
    float Humidity,
    float Ph,
    float Rainfall
);
