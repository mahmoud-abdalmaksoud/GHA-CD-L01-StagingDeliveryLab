using System.Net;
using System.Net.Http.Json;
using Microsoft.AspNetCore.Mvc.Testing;
using TicketFlow.Api.Models;
using Xunit;

namespace TicketFlow.Api.Tests;

public class EventsEndpointTests : IClassFixture<WebApplicationFactory<Program>>
{
    private readonly HttpClient _client;

    public EventsEndpointTests(WebApplicationFactory<Program> factory)
    {
        _client = factory.CreateClient();
    }

    [Fact]
    public async Task GetEvents_ReturnsOkAndNonEmptyList()
    {
        var response = await _client.GetAsync("/api/events");

        Assert.Equal(HttpStatusCode.OK, response.StatusCode);
        var events = await response.Content.ReadFromJsonAsync<List<TicketEvent>>();
        Assert.NotNull(events);
        Assert.True(events.Count >= 3);
    }

    [Fact]
    public async Task GetVersion_ReturnsOkWithServiceName()
    {
        var response = await _client.GetAsync("/api/version");

        Assert.Equal(HttpStatusCode.OK, response.StatusCode);
        var version = await response.Content.ReadFromJsonAsync<VersionInfo>();
        Assert.NotNull(version);
        Assert.Equal("TicketFlow.Api", version.Service);
    }
}
