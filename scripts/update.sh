#!/bin/sh
# Pull latest images and recreate containers.
# Runs daily at 09:00 (Asia/Tokyo) via OpenCode automation.
set -eu
cd "$(dirname "$0")/.."

docker compose pull
docker compose up -d
