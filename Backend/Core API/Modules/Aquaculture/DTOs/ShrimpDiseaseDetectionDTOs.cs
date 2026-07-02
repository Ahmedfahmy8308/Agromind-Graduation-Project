/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

namespace Agromind_Core_API.Modules.Aquaculture.DTOs;

public record ShrimpDiseaseDetectionHistoryDto(
    int Id,
    string AiResultJson,
    string? LlmEnhancement,
    string RequestJson,
    string? ImageUrl,
    DateTime CreatedAt
);

public record ShrimpDiseaseDetectionHistoryPageDto(
    IEnumerable<ShrimpDiseaseDetectionHistoryDto> Items,
    int TotalCount,
    int Page,
    int PageSize
);
