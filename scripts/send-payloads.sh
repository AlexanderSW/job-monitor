#!/usr/bin/env bash
# Надсилає всі tests/payloads/*.json на webhook jm-processor.
# Використання: JM_PROCESSOR_WEBHOOK_URL=... ./scripts/send-payloads.sh  (або значення з .env)
set -euo pipefail
cd "$(dirname "$0")/.."
[ -f .env ] && set -a && . ./.env && set +a
: "${JM_PROCESSOR_WEBHOOK_URL:?Set JM_PROCESSOR_WEBHOOK_URL in .env}"
for f in tests/payloads/*.json; do
  printf '%s -> ' "$f"
  curl -sS -X POST -H 'Content-Type: application/json' --data-binary "@$f" "$JM_PROCESSOR_WEBHOOK_URL"
  echo
done
