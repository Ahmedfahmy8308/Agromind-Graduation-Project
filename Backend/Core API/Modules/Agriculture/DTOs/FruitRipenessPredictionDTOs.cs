/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

namespace Agromind_Core_API.Modules.Agriculture.DTOs;

public record FruitRipenessPredictionHistoryDto(
    int Id,
    string AiResultJson,
    string? LlmEnhancement,
    string RequestJson,
    string? ImageUrl,
    DateTime CreatedAt
);

public record FruitRipenessPredictionHistoryPageDto(
    IEnumerable<FruitRipenessPredictionHistoryDto> Items,
    int TotalCount,
    int Page,
    int PageSize
);
