# PREREQUISITES — Lesson 01

## Local Machine
- Windows + PowerShell + Git
- `.NET 10 SDK`
- `Node.js` (20/22 LTS)
- `Docker Desktop` (optional for local compose)
- `GitHub CLI (gh)`

## Staging VPS (Ubuntu 22.04 / 24.04)
1. Install Docker Engine + Docker Compose v2 + Nginx:
   ```bash
   sudo apt update && sudo apt install -y nginx jq curl
   # Docker Engine: https://docs.docker.com/engine/install/ubuntu/
   ```
2. Create least-privilege deploy user (DO NOT use `root` in workflows!):
   ```bash
   sudo adduser --disabled-password --gecos "" deployer
   sudo usermod -aG docker deployer
   sudo mkdir -p /opt/ticketflow/releases /opt/ticketflow/logs
   sudo chown -R deployer:deployer /opt/ticketflow
   ```
3. Generate dedicated SSH key pair locally (NEVER commit private key!):
   ```powershell
   ssh-keygen -t ed25519 -C "gha-l01-staging" -f "$env:USERPROFILE\.ssh\deploy_staging_ed25519"
   ```
   Copy `.pub` into `/home/deployer/.ssh/authorized_keys` (`chmod 700 ~/.ssh`, `chmod 600 ~/.ssh/authorized_keys`).
4. Capture host key for `STAGING_SSH_KNOWN_HOSTS`:
   ```bash
   ssh-keyscan -H <STAGING_VPS_IP>
   ```
5. Install Host Nginx template:
   Copy `deploy/nginx-staging.conf` to `/etc/nginx/sites-available/ticketflow-staging`, symlink into `sites-enabled/`, disable default site if conflicting, then:
   ```bash
   sudo nginx -t && sudo systemctl reload nginx
   ```

## GitHub Repository Secrets (Public Disposable Repo!)
- `STAGING_VPS_HOST` — IP or hostname of Staging VPS
- `STAGING_VPS_USER` — `deployer`
- `STAGING_SSH_KEY` — contents of `deploy_staging_ed25519` (private key)
- `STAGING_SSH_KNOWN_HOSTS` — output of `ssh-keyscan -H <STAGING_VPS_IP>`

> **Note:** Make sure GHCR packages (`ticketflow-api` & `ticketflow-web`) are set to **Public** OR provide a read-only package token when pulling on the VPS.
