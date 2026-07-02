/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
namespace Agromind_Core_API.Modules.LLM.Services.Interfaces;

public interface ILLMEnhancementService
{
    Task<string?> EnhanceAsync(string moduleContext, string operation, string resultJson, string? userName = null);
}
