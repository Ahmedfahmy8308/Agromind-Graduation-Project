/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using System.Net;
using System.Net.Http.Headers;

namespace Agromind_Core_API.Common.Extensions;

/// <summary>
/// Named HttpClient registrations for AI API and LLM API with timeout and retry policy
/// </summary>
public static class HttpClientExtensions
{
    private const string AiApiClient = "AiApi";
    private const string LlmApiClient = "LlmApi";

    public static IServiceCollection AddExternalApiClients(
        this IServiceCollection services,
        IConfiguration configuration)
    {
        var aiApiBaseUrl = configuration["ExternalApis:AiApiBaseUrl"] ?? "http://localhost:5005";
        var llmApiBaseUrl = configuration["ExternalApis:LlmApiBaseUrl"] ?? "http://localhost:5010";
        var aiApiKey = configuration["ExternalApis:AiApiKey"];
        var llmApiKey = configuration["ExternalApis:LlmApiKey"];
        var aiTimeout = int.TryParse(configuration["ExternalApis:AiApiTimeoutSeconds"], out var at) ? at : 60;
        var llmTimeout = int.TryParse(configuration["ExternalApis:LlmApiTimeoutSeconds"], out var lt) ? lt : 90;

        // AI API client — handles ML/DL predictions (images + structured data + time series)
        services.AddHttpClient(AiApiClient, client =>
        {
            client.BaseAddress = new Uri(aiApiBaseUrl);
            client.Timeout = TimeSpan.FromSeconds(aiTimeout);
            client.DefaultRequestHeaders.Accept.Add(
                new MediaTypeWithQualityHeaderValue("application/json"));
            if (!string.IsNullOrWhiteSpace(aiApiKey))
            {
                client.DefaultRequestHeaders.Add("X-API-Key", aiApiKey);
            }
        })
        .AddHttpMessageHandler(() => new BaseAddressPathPreservingHandler(new Uri(aiApiBaseUrl)))
        .ConfigurePrimaryHttpMessageHandler(() => new SocketsHttpHandler
        {
            PooledConnectionLifetime = TimeSpan.FromMinutes(5),
            ConnectTimeout = TimeSpan.FromSeconds(10),
            AutomaticDecompression = DecompressionMethods.GZip | DecompressionMethods.Deflate
        });

        // LLM API client — handles chatbot / prompt routing / advisory (longer timeout for inference)
        services.AddHttpClient(LlmApiClient, client =>
        {
            client.BaseAddress = new Uri(llmApiBaseUrl);
            client.Timeout = TimeSpan.FromSeconds(llmTimeout);
            client.DefaultRequestHeaders.Accept.Add(
                new MediaTypeWithQualityHeaderValue("application/json"));
            if (!string.IsNullOrWhiteSpace(llmApiKey))
            {
                client.DefaultRequestHeaders.Add("X-API-Key", llmApiKey);
            }
        })
        .AddHttpMessageHandler(() => new BaseAddressPathPreservingHandler(new Uri(llmApiBaseUrl)))
        .ConfigurePrimaryHttpMessageHandler(() => new SocketsHttpHandler
        {
            PooledConnectionLifetime = TimeSpan.FromMinutes(5),
            ConnectTimeout = TimeSpan.FromSeconds(10)
        });

        return services;
    }

    /// <summary>Helper to resolve the named AI API HttpClient</summary>
    public static HttpClient CreateAiApiClient(this IHttpClientFactory factory)
        => factory.CreateClient(AiApiClient);

    /// <summary>Helper to resolve the named LLM API HttpClient</summary>
    public static HttpClient CreateLlmApiClient(this IHttpClientFactory factory)
        => factory.CreateClient(LlmApiClient);
}

/// <summary>
/// Custom DelegatingHandler to preserve subpaths (like /backend/ai/) when HttpClient uses absolute paths starting with '/'
/// </summary>
public class BaseAddressPathPreservingHandler : DelegatingHandler
{
    private readonly Uri _baseAddress;

    public BaseAddressPathPreservingHandler(Uri baseAddress)
    {
        _baseAddress = baseAddress;
    }

    protected override Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken)
    {
        if (request.RequestUri != null && _baseAddress != null && request.RequestUri.Host == _baseAddress.Host && _baseAddress.AbsolutePath.Length > 1)
        {
            var pathAndQuery = request.RequestUri.PathAndQuery;
            var queryIndex = pathAndQuery.IndexOf('?');
            var relPathOnly = queryIndex >= 0 ? pathAndQuery.Substring(0, queryIndex) : pathAndQuery;
            var queryOnly = queryIndex >= 0 ? pathAndQuery.Substring(queryIndex + 1) : "";

            if (relPathOnly.StartsWith("/"))
            {
                relPathOnly = relPathOnly.Substring(1);
            }

            var baseAbsolutePath = _baseAddress.AbsolutePath;
            if (!baseAbsolutePath.EndsWith("/"))
            {
                baseAbsolutePath += "/";
            }

            var targetBuilder = new UriBuilder(_baseAddress)
            {
                Path = baseAbsolutePath + relPathOnly,
                Query = queryOnly
            };
            request.RequestUri = targetBuilder.Uri;
        }

        return base.SendAsync(request, cancellationToken);
    }
}
