/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Modules.Auth.Entities;
namespace Agromind_Core_API.Modules.Weather.Entities;

public class FloodProbabilityPredictionPrediction
{
    public int Id { get; set; }
    public string UserId { get; set; } = string.Empty;
    public float MonsoonIntensity { get; set; }
    public float TopographyDrainage { get; set; }
    public float RiverManagement { get; set; }
    public float Deforestation { get; set; }
    public float Urbanization { get; set; }
    public float ClimateChange { get; set; }
    public float DamsQuality { get; set; }
    public float Siltation { get; set; }
    public float AgriculturalPractices { get; set; }
    public float Encroachments { get; set; }
    public float IneffectiveDisasterPreparedness { get; set; }
    public float DrainageSystems { get; set; }
    public float CoastalVulnerability { get; set; }
    public float Landslides { get; set; }
    public float Watersheds { get; set; }
    public float DeterioratingInfrastructure { get; set; }
    public float PopulationScore { get; set; }
    public float WetlandLoss { get; set; }
    public float InadequatePlanning { get; set; }
    public float PoliticalFactors { get; set; }
    public float AspectRatio { get; set; }
    public string AiResultJson { get; set; } = string.Empty;
    public string? LlmEnhancement { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    public AppUser? User { get; set; }
}
