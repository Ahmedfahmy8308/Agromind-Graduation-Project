/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using Agromind_Core_API.Modules.Agriculture.DTOs;
using Microsoft.AspNetCore.Http;
namespace Agromind_Core_API.Modules.Agriculture.Services.Interfaces;

public interface IFertilizerOptimizationService
{
    Task<object> PredictAsync(FertilizerOptimizationRequestDto request);
}
