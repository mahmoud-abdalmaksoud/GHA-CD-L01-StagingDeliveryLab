using TicketFlow.Api.Models;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddCors(options =>
{
    options.AddDefaultPolicy(policy =>
        policy.AllowAnyOrigin().AllowAnyHeader().AllowAnyMethod());
});

var app = builder.Build();

app.UseCors();

var events = new List<TicketEvent>
{
    new(1, "DevOps Summit Cairo 2026", "Conference", new DateOnly(2026, 11, 15), "Cairo International Convention Center", 450m, 120),
    new(2, ".NET Conf Live Workshop", "Workshop", new DateOnly(2026, 11, 22), "Alexandria Tech Hub", 150m, 45),
    new(3, "Cloud & Containers Night", "Meetup", new DateOnly(2026, 12, 05), "Smart Village Auditorium", 0m, 200),
    new(4, "Kubernetes & CD Architecture Day", "Conference", new DateOnly(2026, 12, 18), "New Capital Arena", 600m, 80)
};

app.MapGet("/", () => Results.Ok(new
{
    service = "TicketFlow.Api",
    status = "running",
    docs = new[] { "/api/events", "/api/version" }
}));

app.MapGet("/api/events", () => Results.Ok(events));

app.MapGet("/api/version", (IConfiguration config) =>
{
    var releaseTag = config["RELEASE_TAG"] ?? "dev-local";
    var gitSha = config["GIT_SHA"] ?? "unknown";
    var environmentName = config["ENVIRONMENT_NAME"] ?? app.Environment.EnvironmentName;
    var deployedAt = config["DEPLOYED_AT"] ?? "not-set";

    return Results.Ok(new VersionInfo(
        Service: "TicketFlow.Api",
        ReleaseTag: releaseTag,
        GitSha: gitSha,
        Environment: environmentName,
        DeployedAt: deployedAt,
        MachineName: Environment.MachineName
    ));
});

app.Run();

public partial class Program { }

namespace TicketFlow.Api.Models
{
    public record TicketEvent(
        int Id,
        string Title,
        string Category,
        DateOnly Date,
        string Venue,
        decimal PriceEgp,
        int AvailableTickets);

    public record VersionInfo(
        string Service,
        string ReleaseTag,
        string GitSha,
        string Environment,
        string DeployedAt,
        string MachineName);
}
