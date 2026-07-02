/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

namespace Agromind_Core_API.Modules.Energy.DTOs;

public record EnergyConsumptionHistoryDto(
    int Id,
    string AiResultJson,
    string? LlmEnhancement,
    string RequestJson,
    DateTime CreatedAt
);

public record EnergyConsumptionHistoryPageDto(
    IEnumerable<EnergyConsumptionHistoryDto> Items,
    int TotalCount,
    int Page,
    int PageSize
);
