# TROUBLESHOOTING — Lesson 01

## 1. Nginx returns `502 Bad Gateway`
- Expected before first deployment! After deploying, verify containers are bound to `127.0.0.1:5001` and `127.0.0.1:5101`:
  ```bash
  docker ps
  curl -i http://127.0.0.1:5001/api/version
  curl -i http://127.0.0.1:5101/
  ```

## 2. `gh release download` fails with HTTP 403 / 404
- Check `permissions: contents: read` in `cd-staging.yml`.
- Check that the release is **published** (not Draft) when triggered by `release: [published]`.

## 3. Angular shows `LOCAL` badge instead of `STAGING`
- Verify `/opt/ticketflow/releases/<TAG>/config/config.json` exists and is mounted at `/usr/share/nginx/html/assets:ro`.
- Hard-refresh browser (`Ctrl+Shift+R`) and inspect `/assets/config.json`.

## 4. `sha256sum -c SHA256SUMS.txt` reports missing path
- Notice `ci-baseline.yml` hashed `deploy/docker-compose.deploy.yml`, whereas `gh release download` places assets flat into the target folder by default. Inspect `SHA256SUMS.txt` carefully when checking checksums!
