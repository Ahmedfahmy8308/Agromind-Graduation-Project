/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Modules.Auth.Entities;
namespace Agromind_Core_API.Modules.Agriculture.Entities;

public class IrrigationManagementPrediction
{
    public int Id { get; set; }
    public string UserId { get; set; } = string.Empty;
    public float Nitrogen { get; set; }
    public float Phosphorus { get; set; }
    public float Potassium { get; set; }
    public float Temperature { get; set; }
    public float Humidity { get; set; }
    public float SoilPh { get; set; }
    public float Rainfall { get; set; }
    public string CropName { get; set; } = string.Empty;
    public string AiResultJson { get; set; } = string.Empty;
    public string? LlmEnhancement { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    public AppUser? User { get; set; }
}
