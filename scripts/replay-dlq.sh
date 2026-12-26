#!/usr/bin/env bash
# Usage: scripts/replay-dlq.sh <queue>   e.g. scripts/replay-dlq.sh notification.video-events
set -euo pipefail

queue="${1:?informe a fila de origem, ex.: notification.video-events}"
api="${RABBITMQ_API:-http://localhost:15672/api}"
auth="${RABBITMQ_AUTH:-fiapx:fiapx}"

curl -fsS -u "$auth" -X PUT "$api/parameters/shovel/%2F/replay-${queue}" \
  -H 'content-type: application/json' \
  -d @- <<JSON
{
  "value": {
    "src-protocol": "amqp091", "src-uri": "amqp://", "src-queue": "${queue}.dlq",
    "dest-protocol": "amqp091", "dest-uri": "amqp://", "dest-queue": "${queue}",
    "src-delete-after": "queue-length"
  }
}
JSON
echo "Mensagens de ${queue}.dlq reenviadas para ${queue}."
