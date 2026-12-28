# TicketFlow Release Plan — Staging VPS (Lesson 01)

> **Reference:** *Continuous Delivery* (Humble & Farley, 2010), Ch. 10 — *Creating a Release Strategy / The Release Plan* (pp. 250–252).
> **TODO (Milestone 1):** Complete every section below before triggering your first deployment to Staging VPS.

## 1. Release Scope & Owner
- **Application / Services:** TODO (e.g., `TicketFlow.Api` + `ticketflow-web`)
- **Target Environment:** TODO (`Staging VPS`)
- **Release Owner:** TODO

## 2. Deployment Artifacts (Immutable Contract)
- **Source of Truth (GitHub Release):** TODO (What exact assets must exist?)
- **Image Identity Policy:** TODO (Tag vs `@sha256` Digest — why?)
- **Angular Build-Once Strategy:** TODO (How is environment config injected without rebuilding?)

## 3. Deployment Steps & Automation
- **Trigger Event:** TODO (`release: [published]` vs `workflow_dispatch`)
- **Transport Mechanism:** TODO (SSH + least-privilege `deployer` user + `known_hosts`)
- **Server Directory Layout:** TODO (`/opt/ticketflow/releases/<tag>/`)

## 4. Configuration & Secrets Inventory
| Name | Scope | Purpose | Secret? |
|---|---|---|---|
| `STAGING_VPS_HOST` | TODO | TODO | TODO |
| `STAGING_VPS_USER` | TODO | TODO | TODO |
| `STAGING_SSH_KEY` | TODO | TODO | TODO |
| `STAGING_SSH_KNOWN_HOSTS` | TODO | TODO | TODO |

## 5. Verification & Smoke Check Plan
- **Automated Check:** TODO (`/api/version`, `/api/events`, browser check)
- **Pass Criteria:** TODO (How do you prove the exact digest is running?)

## 6. Deployment Logging & Audit Trail
- **Log Location on VPS:** TODO (`/opt/ticketflow/logs/deployments.log`)
- **Fields Logged:** TODO (`timestamp`, `tag`, `sha`, `digests`, `actor`)

## 7. Rollback Plan (Initial)
- **How to revert if `v1.0.1` fails on Staging:** TODO (Redeploy previous good release tag `v1.0.0` via `workflow_dispatch`)
