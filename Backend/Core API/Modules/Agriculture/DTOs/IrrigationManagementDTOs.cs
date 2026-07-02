/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

namespace Agromind_Core_API.Modules.Agriculture.DTOs;

public record IrrigationManagementHistoryDto(
    int Id,
    string AiResultJson,
    string? LlmEnhancement,
    string RequestJson,
    DateTime CreatedAt
);

public record IrrigationManagementHistoryPageDto(
    IEnumerable<IrrigationManagementHistoryDto> Items,
    int TotalCount,
    int Page,
    int PageSize
);

public record IrrigationManagementRequestDto(
    float Nitrogen,
    float Phosphorus,
    float Potassium,
    float Temperature,
    float Humidity,
    float Ph,
    float Rainfall,
    string Crop
);
