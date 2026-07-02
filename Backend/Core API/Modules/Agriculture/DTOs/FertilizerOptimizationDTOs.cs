/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

namespace Agromind_Core_API.Modules.Agriculture.DTOs;

public record FertilizerOptimizationHistoryDto(
    int Id,
    string AiResultJson,
    string? LlmEnhancement,
    string RequestJson,
    DateTime CreatedAt
);

public record FertilizerOptimizationHistoryPageDto(
    IEnumerable<FertilizerOptimizationHistoryDto> Items,
    int TotalCount,
    int Page,
    int PageSize
);

public record FertilizerOptimizationRequestDto(
    float Temperature,
    float Humidity,
    float Moisture,
    float SoilType,
    float CropType,
    float Nitrogen,
    float Potassium,
    float Phosphorous,
    float SoilPh,
    float OrganicCarbon,
    float CropGrowthStage
);
