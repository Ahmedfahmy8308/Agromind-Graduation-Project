/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

namespace Agromind_Core_API.Modules.Aquaculture.DTOs;

public record FishGrowthPredictionHistoryDto(
    int Id,
    string AiResultJson,
    string? LlmEnhancement,
    string RequestJson,
    DateTime CreatedAt
);

public record FishGrowthPredictionHistoryPageDto(
    IEnumerable<FishGrowthPredictionHistoryDto> Items,
    int TotalCount,
    int Page,
    int PageSize
);

public record FishGrowthPredictionRequestDto(
    float Weight,
    float Length,
    float Temperature,
    float Do,
    float Ph,
    float Ammonia,
    float Nitrate,
    float FeedProvided
);
