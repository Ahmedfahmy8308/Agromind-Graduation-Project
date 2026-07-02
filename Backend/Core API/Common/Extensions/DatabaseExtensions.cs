/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Data;
using Microsoft.EntityFrameworkCore;
using Npgsql;

namespace Agromind_Core_API.Common.Extensions;

/// <summary>
/// EF Core / PostgreSQL database registration and automatic migration on startup
/// </summary>
public static class DatabaseExtensions
{
    public static IServiceCollection AddDatabase(
        this IServiceCollection services,
        IConfiguration configuration)
    {
        var connectionString = BuildConnectionString(configuration);

        services.AddDbContext<AppDbContext>(options =>
        {
            options.UseNpgsql(connectionString, npgsql =>
            {
                npgsql.MigrationsAssembly(typeof(AppDbContext).Assembly.FullName);
                npgsql.EnableRetryOnFailure(
                    maxRetryCount: 5,
                    maxRetryDelay: TimeSpan.FromSeconds(10),
                    errorCodesToAdd: null);
            });

            // Show SQL in development
            options.EnableSensitiveDataLogging(false);
            options.EnableDetailedErrors(false);
        });

        return services;
    }

    private static string BuildConnectionString(IConfiguration configuration)
    {
        var connectionString = configuration.GetConnectionString("DefaultConnection")
            ?? throw new InvalidOperationException("Connection string 'DefaultConnection' is not configured.");

        var builder = new Npgsql.NpgsqlConnectionStringBuilder(connectionString);

        var postgresPassword = configuration["POSTGRES_PASSWORD"] ?? configuration["PGPASSWORD"];
        if (!string.IsNullOrWhiteSpace(postgresPassword))
        {
            builder.Password = postgresPassword;
        }

        var postgresHost = configuration["POSTGRES_HOST"];
        if (!string.IsNullOrWhiteSpace(postgresHost))
        {
            builder.Host = postgresHost;
        }

        var postgresPort = configuration["POSTGRES_PORT"];
        if (int.TryParse(postgresPort, out var parsedPort))
        {
            builder.Port = parsedPort;
        }

        var postgresDatabase = configuration["POSTGRES_DB"];
        if (!string.IsNullOrWhiteSpace(postgresDatabase))
        {
            builder.Database = postgresDatabase;
        }

        var postgresUsername = configuration["POSTGRES_USER"];
        if (!string.IsNullOrWhiteSpace(postgresUsername))
        {
            builder.Username = postgresUsername;
        }

        return builder.ConnectionString;
    }

    /// <summary>
    /// Runs pending EF Core migrations automatically at startup.
    /// Safe to call in production — only applies new migrations, never drops the DB.
    /// </summary>
    public static async Task ApplyMigrationsAsync(this WebApplication app)
    {
        using var scope = app.Services.CreateScope();
        var dbContext = scope.ServiceProvider.GetRequiredService<AppDbContext>();
        var logger = scope.ServiceProvider.GetRequiredService<ILogger<AppDbContext>>();

        try
        {
            logger.LogInformation("Applying pending database migrations...");
            await EnsureDatabaseExistsAsync(configuration: scope.ServiceProvider.GetRequiredService<IConfiguration>(), logger);
            await dbContext.Database.MigrateAsync();
            logger.LogInformation("Database migrations applied successfully");
        }
        catch (Exception ex)
        {
            logger.LogError(ex, "Failed to apply database migrations");
            throw;
        }
    }

    private static async Task EnsureDatabaseExistsAsync(IConfiguration configuration, ILogger logger)
    {
        var connectionString = BuildConnectionString(configuration);
        var builder = new NpgsqlConnectionStringBuilder(connectionString);

        var targetDatabase = builder.Database;
        if (string.IsNullOrWhiteSpace(targetDatabase))
        {
            throw new InvalidOperationException("The connection string must specify a database name.");
        }

        var adminBuilder = new NpgsqlConnectionStringBuilder(connectionString)
        {
            Database = string.Equals(targetDatabase, "postgres", StringComparison.OrdinalIgnoreCase)
                ? "template1"
                : "postgres"
        };

        await using var adminConnection = new NpgsqlConnection(adminBuilder.ConnectionString);
        await adminConnection.OpenAsync();

        await using var existsCommand = new NpgsqlCommand("SELECT 1 FROM pg_database WHERE datname = @database", adminConnection);
        existsCommand.Parameters.AddWithValue("database", targetDatabase);
        var exists = await existsCommand.ExecuteScalarAsync();

        if (exists is null)
        {
            logger.LogInformation("Database '{Database}' was not found, creating it now.", targetDatabase);
            await using var createCommand = new NpgsqlCommand($"CREATE DATABASE \"{targetDatabase}\"", adminConnection);
            await createCommand.ExecuteNonQueryAsync();
            logger.LogInformation("Database '{Database}' created successfully.", targetDatabase);
        }
    }
}
