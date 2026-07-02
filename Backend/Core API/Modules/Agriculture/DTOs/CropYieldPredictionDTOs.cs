/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

namespace Agromind_Core_API.Modules.Agriculture.DTOs;

public record CropYieldPredictionHistoryDto(
    int Id,
    string AiResultJson,
    string? LlmEnhancement,
    string RequestJson,
    DateTime CreatedAt
);

public record CropYieldPredictionHistoryPageDto(
    IEnumerable<CropYieldPredictionHistoryDto> Items,
    int TotalCount,
    int Page,
    int PageSize
);

public record CropYieldPredictionRequestDto(
    string StateName,
    string CropName,
    string Season,
    float Temperature,
    float Humidity,
    float SoilMoisture,
    float Area
);
