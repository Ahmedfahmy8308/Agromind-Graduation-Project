/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

namespace Agromind_Core_API.Modules.Weather.DTOs;

public record FloodProbabilityPredictionHistoryDto(
    int Id,
    string AiResultJson,
    string? LlmEnhancement,
    string RequestJson,
    DateTime CreatedAt
);

public record FloodProbabilityPredictionHistoryPageDto(
    IEnumerable<FloodProbabilityPredictionHistoryDto> Items,
    int TotalCount,
    int Page,
    int PageSize
);

public record FloodProbabilityPredictionRequestDto(
    float MonsoonIntensity,
    float TopographyDrainage,
    float RiverManagement,
    float Deforestation,
    float Urbanization,
    float ClimateChange,
    float DamsQuality,
    float Siltation,
    float AgriculturalPractices,
    float Encroachments,
    float IneffectiveDisasterPreparedness,
    float DrainageSystems,
    float CoastalVulnerability,
    float Landslides,
    float Watersheds,
    float DeterioratingInfrastructure,
    float PopulationScore,
    float WetlandLoss,
    float InadequatePlanning,
    float PoliticalFactors,
    float AspectRatio
);
