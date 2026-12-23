
# ==========================================
# STAGE 1: BUILD
# ==========================================

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

WORKDIR /src

# Copy project file
COPY dotnet-webapi-example.csproj .

# Restore NuGet dependencies
RUN dotnet restore

# Copy application source code
COPY . .

# Publish application
RUN dotnet publish -c Release -o /app


# ==========================================
# STAGE 2: RUNTIME
# ==========================================

FROM mcr.microsoft.com/dotnet/aspnet:10.0

WORKDIR /app

# Copy published application
COPY --from=build /app .

# Run as non-root user
USER 1654

# Start application
ENTRYPOINT ["dotnet", "dotnet-webapi-example.dll"]
