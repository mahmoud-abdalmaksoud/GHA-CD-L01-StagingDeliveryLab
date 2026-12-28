# GHA-CD-L01-StagingDeliveryLab

Independent starter lab for **Lesson 01 – CD Mental Model, Release Strategy & First Automated Deployment to Staging VPS**.

## Stack
- **Backend:** `.NET 10` ASP.NET Core Web API (`src/TicketFlow.Api`)
- **Frontend:** `Angular 19` lightweight SPA (`src/ticketflow-web`) with **Build-Once runtime config** (`/assets/config.json`)
- **Tests:** `xUnit` (`tests/TicketFlow.Api.Tests`)
- **CI Baseline:** `.github/workflows/ci-baseline.yml` (ready — builds images, pushes to GHCR, creates Draft GitHub Release with `release-manifest.json`, `docker-compose.deploy.yml`, `SHA256SUMS.txt`)
- **CD Target (TODO):** `.github/workflows/cd-staging.yml` + `deploy/scripts/deploy-staging.sh` + `docs/RELEASE-PLAN.md`

## Quick Local Check
```powershell
dotnet test tests/TicketFlow.Api.Tests/TicketFlow.Api.Tests.csproj
```

To run locally with Docker Desktop (local dev only — never build on VPS!):
```powershell
docker compose -f deploy/docker-compose.local.yml up --build
```
- API: `http://localhost:5000/api/version` & `http://localhost:5000/api/events`
- Web: `http://localhost:4200`

See [LAB-GUIDE.md](LAB-GUIDE.md) and [PREREQUISITES.md](PREREQUISITES.md) to start.
