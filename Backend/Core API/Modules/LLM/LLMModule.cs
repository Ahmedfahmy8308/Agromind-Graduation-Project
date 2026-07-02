/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
using Agromind_Core_API.Modules.LLM.Services;
using Agromind_Core_API.Modules.LLM.Services.Interfaces;

namespace Agromind_Core_API.Modules.LLM;

public static class LLMModule
{
    public static IServiceCollection AddLLMModule(this IServiceCollection services)
    {
        services.AddScoped<IConversationService, ConversationService>();
        services.AddScoped<ILLMService, LLMService>();
        return services;
    }
}
