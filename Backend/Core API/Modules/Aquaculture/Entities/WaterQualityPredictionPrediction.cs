/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Modules.Auth.Entities;
namespace Agromind_Core_API.Modules.Aquaculture.Entities;

public class WaterQualityPredictionPrediction
{
    public int Id { get; set; }
    public string UserId { get; set; } = string.Empty;
    public float Ph { get; set; }
    public float Temperature { get; set; }
    public float Turbidity { get; set; }
    public float Do { get; set; }
    public float Nh3 { get; set; }
    public float No2 { get; set; }
    public float No3 { get; set; }
    public string AiResultJson { get; set; } = string.Empty;
    public string? LlmEnhancement { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    public AppUser? User { get; set; }
}
