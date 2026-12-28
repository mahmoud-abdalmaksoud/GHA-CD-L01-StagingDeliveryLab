#!/usr/bin/env bash
set -euo pipefail

# Executed on Staging VPS to deploy an immutable TicketFlow release by digest.
# Expected environment variables:
#   RELEASE_TAG, GIT_SHA, API_IMAGE, WEB_IMAGE, ENVIRONMENT_NAME, DEPLOYED_BY
# Expected layout:
#   /opt/ticketflow/releases/<RELEASE_TAG>/docker-compose.deploy.yml
#   /opt/ticketflow/releases/<RELEASE_TAG>/config/config.json
#   /opt/ticketflow/logs/deployments.log

RELEASE_DIR="/opt/ticketflow/releases/${RELEASE_TAG:?RELEASE_TAG is required}"
COMPOSE_FILE="${RELEASE_DIR}/docker-compose.deploy.yml"
COMPOSE_PROJECT="ticketflow-staging"
LOG_FILE="/opt/ticketflow/logs/deployments.log"
DEPLOYED_AT="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
ENVIRONMENT_NAME="${ENVIRONMENT_NAME:-Staging}"
DEPLOYED_BY="${DEPLOYED_BY:-unknown}"

: "${GIT_SHA:?GIT_SHA is required}"
: "${API_IMAGE:?API_IMAGE is required}"
: "${WEB_IMAGE:?WEB_IMAGE is required}"

mkdir -p "$RELEASE_DIR" /opt/ticketflow/logs

echo "Deploying ${RELEASE_TAG} (${GIT_SHA}) to ${ENVIRONMENT_NAME} at ${DEPLOYED_AT}..."

# Export required vars for Docker Compose interpolation
export API_IMAGE WEB_IMAGE RELEASE_TAG GIT_SHA ENVIRONMENT_NAME DEPLOYED_AT

# 1. Pull exact immutable images by digest (NEVER run `docker compose build`!)
docker compose -p "$COMPOSE_PROJECT" -f "$COMPOSE_FILE" pull

# 2. Start/replace containers cleanly under fixed project name
docker compose -p "$COMPOSE_PROJECT" -f "$COMPOSE_FILE" up -d --remove-orphans

# 3. Quick smoke check against http://127.0.0.1:5001/api/version
echo "Running smoke check against http://127.0.0.1:5001/api/version..."
RESPONSE=""
ACTUAL_TAG=""
for i in $(seq 1 10); do
  if RESPONSE="$(curl -fsS --max-time 5 http://127.0.0.1:5001/api/version 2>/dev/null)"; then
    ACTUAL_TAG="$(echo "$RESPONSE" | jq -r '.releaseTag // empty')"
    if [ "$ACTUAL_TAG" = "$RELEASE_TAG" ]; then
      echo "Smoke check PASSED on attempt ${i}: ${RESPONSE}"
      break
    fi
    echo "Attempt ${i}: releaseTag mismatch (expected=${RELEASE_TAG}, actual=${ACTUAL_TAG})"
  else
    echo "Attempt ${i}: API not ready yet, retrying in 2s..."
  fi
  sleep 2
done

if [ "$ACTUAL_TAG" != "$RELEASE_TAG" ]; then
  echo "ERROR: Smoke check FAILED (expected releaseTag=${RELEASE_TAG}, actual=${ACTUAL_TAG})"
  exit 1
fi

# 4. Append immutable audit line to deployments.log (CD Ch.10 p. 270)
AUDIT_LINE="${DEPLOYED_AT} | env=${ENVIRONMENT_NAME} | tag=${RELEASE_TAG} | sha=${GIT_SHA} | api=${API_IMAGE} | web=${WEB_IMAGE} | by=${DEPLOYED_BY}"
echo "$AUDIT_LINE" >> "$LOG_FILE"
echo "Audit log appended to ${LOG_FILE}"
echo "Deployment of ${RELEASE_TAG} completed successfully."
