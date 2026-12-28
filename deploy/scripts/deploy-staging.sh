#!/usr/bin/env bash
set -euo pipefail

# TODO (Milestone 3): Complete this deployment script executed on Staging VPS.
# Expected environment variables:
#   RELEASE_TAG, GIT_SHA, API_IMAGE, WEB_IMAGE, ENVIRONMENT_NAME, DEPLOYED_BY
# Expected layout:
#   /opt/ticketflow/releases/<RELEASE_TAG>/docker-compose.deploy.yml
#   /opt/ticketflow/releases/<RELEASE_TAG>/config/config.json
#   /opt/ticketflow/logs/deployments.log

RELEASE_DIR="/opt/ticketflow/releases/${RELEASE_TAG:?RELEASE_TAG is required}"
LOG_FILE="/opt/ticketflow/logs/deployments.log"
DEPLOYED_AT="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"

mkdir -p "$RELEASE_DIR" /opt/ticketflow/logs

echo "Deploying ${RELEASE_TAG} (${GIT_SHA:-unknown}) at ${DEPLOYED_AT}..."

# TODO 1: Pull the exact immutable images by digest (NEVER run `docker compose build`!)
# docker compose -f "$RELEASE_DIR/docker-compose.deploy.yml" pull

# TODO 2: Start containers with the required env vars exported
# export API_IMAGE WEB_IMAGE RELEASE_TAG GIT_SHA ENVIRONMENT_NAME DEPLOYED_AT
# docker compose -f "$RELEASE_DIR/docker-compose.deploy.yml" up -d --remove-orphans

# TODO 3: Quick smoke check against http://127.0.0.1:5001/api/version
# Verify the returned releaseTag matches ${RELEASE_TAG}

# TODO 4: Append an audit line to ${LOG_FILE} (CD Ch.10 p. 270: Log Deployment Activities)
# Format:
# <DEPLOYED_AT> | env=<ENV> | tag=<TAG> | sha=<SHA> | api=<API_IMAGE> | web=<WEB_IMAGE> | by=<DEPLOYED_BY>
echo "TODO: implement deploy-staging.sh steps 1-4"
exit 1
