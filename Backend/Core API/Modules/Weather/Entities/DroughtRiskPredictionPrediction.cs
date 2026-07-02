/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Modules.Auth.Entities;
namespace Agromind_Core_API.Modules.Weather.Entities;

public class DroughtRiskPredictionPrediction
{
    public int Id { get; set; }
    public string UserId { get; set; } = string.Empty;
    public float Rh2m { get; set; }
    public float T2mMax { get; set; }
    public float T2mMin { get; set; }
    public float T2m { get; set; }
    public float Ws2m { get; set; }
    public float AllskySfcSwDwn { get; set; }
    public float Prectotcorr { get; set; }
    public float Spei { get; set; }
    public float Latitude { get; set; }
    public float Longitude { get; set; }
    public int Month { get; set; }
    public string AiResultJson { get; set; } = string.Empty;
    public string? LlmEnhancement { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    public AppUser? User { get; set; }
}
