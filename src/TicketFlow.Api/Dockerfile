# Multi-stage build for TicketFlow.Api (.NET 10)
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

COPY src/TicketFlow.Api/TicketFlow.Api.csproj src/TicketFlow.Api/
RUN dotnet restore src/TicketFlow.Api/TicketFlow.Api.csproj

COPY src/TicketFlow.Api/ src/TicketFlow.Api/
RUN dotnet publish src/TicketFlow.Api/TicketFlow.Api.csproj -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS runtime
WORKDIR /app

# Run as built-in non-root user provided by .NET runtime images ($APP_UID / app)
USER $APP_UID

COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080

# Exec form so SIGTERM reaches dotnet directly (PID 1)
ENTRYPOINT ["dotnet", "TicketFlow.Api.dll"]
