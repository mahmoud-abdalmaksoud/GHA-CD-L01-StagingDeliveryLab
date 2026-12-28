# LAB-GUIDE — Lesson 01: First Automated Deployment to Staging VPS

## Milestones Overview
1. **Milestone 1:** Harden Staging VPS (`deployer` user, Ed25519 key, `/opt/ticketflow`, Host Nginx) and complete `docs/RELEASE-PLAN.md`.
2. **Milestone 2:** Push code to a **Public Disposable GitHub Repo**, push tag `v1.0.0`, inspect the Draft Release created by `ci-baseline.yml`, and verify `release-manifest.json`.
3. **Milestone 3:** Complete `deploy/scripts/deploy-staging.sh` and `.github/workflows/cd-staging.yml`, publish the Release, and verify immutable digest deployment on Staging VPS.

## Experiments to Run
- **EXP-L01-01 (Build Once for Angular):** Edit `config.json` on Staging VPS, restart `ticketflow-web`, confirm `/assets/config.json` changes while `RepoDigest` stays identical.
- **EXP-L01-02 (Tag vs Immutable Digest):** Compare pulling by mutable tag vs `@sha256:` digest from `release-manifest.json`.

## Controlled Failures (Do with AI Tutor!)
- **FAIL-L01-01:** `release: [published]` does not trigger when release is published using `GITHUB_TOKEN`.
- **FAIL-L01-02:** SSH `Host key verification failed` (why `known_hosts` beats `StrictHostKeyChecking=no`).
- **FAIL-L01-03:** GHCR `denied` when pulling a private package without `read:packages` auth.
