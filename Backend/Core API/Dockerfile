# Build Stage
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

# Copy csproj and restore dependencies
COPY ["Agromind Core API.csproj", "./"]
RUN dotnet restore "Agromind Core API.csproj"

# Copy the rest of the source code
COPY . .
RUN dotnet publish "Agromind Core API.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Runtime Stage
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app
COPY --from=build /app/publish .

# Ensure uploads directory is created and has correct permissions for writing
RUN mkdir -p wwwroot/uploads && chmod -R 755 wwwroot/uploads

ENV ASPNETCORE_URLS=http://+:5000
ENV ASPNETCORE_ENVIRONMENT=Production
EXPOSE 5000

ENTRYPOINT ["dotnet", "Agromind Core API.dll"]
