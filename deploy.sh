#!/usr/bin/env bash
# Build CSS and deploy the static Jolt marketing site via scp.
#
# Usage:
#   ./deploy.sh
#   DEPLOY_HOST=other@host ./deploy.sh
#
# Env:
#   DEPLOY_HOST  SSH target (default: deploy@example.com)
#   REMOTE_PATH  Destination dir (default: /var/data/compose/production/web/jolt/web)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

DEPLOY_HOST="${DEPLOY_HOST:-deploy@example.com}"
REMOTE_PATH="${REMOTE_PATH:-/var/data/compose/production/web/jolt/web}"

echo "==> Installing dependencies (if needed)"
if [[ ! -d node_modules ]]; then
  npm install
fi

echo "==> Building CSS"
npm run build

if [[ ! -f dist/output.css ]]; then
  echo "error: dist/output.css missing after build" >&2
  exit 1
fi

echo "==> Deploying to ${DEPLOY_HOST}:${REMOTE_PATH}"
scp index.html "${DEPLOY_HOST}:${REMOTE_PATH}/"
scp -r dist screenshots privacy support "${DEPLOY_HOST}:${REMOTE_PATH}/"

echo "==> Done"
