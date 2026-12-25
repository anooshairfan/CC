#!/usr/bin/env bash

BACKENDS=(
  "web-1:10.0.10.240"
  "web-2:10.0.10.236"
  "web-3:10.0.10.231"
)

LOG_FILE="/tmp/backend_health.log"
INTERVAL=30

echo "$(date '+%Y-%m-%d %H:%M:%S') - Starting backend health monitor..." | tee -a "$LOG_FILE"

while true; do
  for entry in "${BACKENDS[@]}"; do
    name="${entry%%:*}"
    ip="${entry##*:}"
    status=$(curl -s -o /dev/null -w "%{http_code}" --max-time 3 "http://$ip/")

    if [ "$status" -eq 200 ]; then
      echo "$(date '+%Y-%m-%d %H:%M:%S') [OK] $name ($ip) HTTP $status" | tee -a "$LOG_FILE"
    else
      echo "$(date '+%Y-%m-%d %H:%M:%S') [ALERT] $name ($ip) UNHEALTHY (HTTP $status)" | tee -a "$LOG_FILE"
    fi
  done
  sleep "$INTERVAL"
done
