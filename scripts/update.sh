#!/bin/sh
# Pull latest images and recreate containers.
# Runs daily at 09:00 (Asia/Tokyo) via OpenCode automation.
# OrbStack の docker は /usr/local/bin にあり、非対話シェルの PATH から外れている
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"

set -eu
cd "$(dirname "$0")/.."

# Renovate の digest 更新 PR が GitHub でマージされても、ローカルの compose.yaml は
# pull しないと変わらない。cron 実行ではローカルに誰も pull しないため、ここで更新する
git pull --ff-only

docker compose pull
docker compose up -d
