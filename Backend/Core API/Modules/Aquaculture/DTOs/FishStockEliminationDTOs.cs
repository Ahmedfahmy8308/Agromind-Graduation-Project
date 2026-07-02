/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
namespace Agromind_Core_API.Modules.Aquaculture.DTOs;

public record FishStockEliminationHistoryDto(
    int Id,
    string AiResultJson,
    string? LlmEnhancement,
    string RequestJson,
    string? ImageUrl,
    DateTime CreatedAt
);

public record FishStockEliminationHistoryPageDto(
    IEnumerable<FishStockEliminationHistoryDto> Items,
    int TotalCount,
    int Page,
    int PageSize
);
