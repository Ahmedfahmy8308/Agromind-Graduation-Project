/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Modules.Auth.Entities;
namespace Agromind_Core_API.Modules.Weather.Entities;

public class RainfallIntensityPredictionPrediction
{
    public int Id { get; set; }
    public string UserId { get; set; } = string.Empty;
    public int Year { get; set; }
    public int Month { get; set; }
    public int Day { get; set; }
    public float Temperature { get; set; }
    public float RelativeHumidity { get; set; }
    public float SpecificHumidity { get; set; }
    public string AiResultJson { get; set; } = string.Empty;
    public string? LlmEnhancement { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    public AppUser? User { get; set; }
}
