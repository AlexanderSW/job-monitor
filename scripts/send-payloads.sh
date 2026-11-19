#!/usr/bin/env bash
# Надсилає tests/payloads/*.json на webhook jm-processor.
# URL береться з .env (JM_PROCESSOR_WEBHOOK_URL) або зі змінної середовища.
#
# Використання:
#   ./scripts/send-payloads.sh                 # усі payload-и
#   ./scripts/send-payloads.sh 01 05           # лише вибрані (за префіксом імені файлу)
#   DELAY=5 ./scripts/send-payloads.sh         # пауза між запитами, с (типово 3)
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -f .env ]; then
  set -a; . ./.env; set +a
fi
: "${JM_PROCESSOR_WEBHOOK_URL:?Задайте JM_PROCESSOR_WEBHOOK_URL у .env}"
DELAY="${DELAY:-3}"

files=()
if [ "$#" -gt 0 ]; then
  for p in "$@"; do
    for f in tests/payloads/"$p"*.json; do
      [ -f "$f" ] && files+=("$f")
    done
  done
else
  files=(tests/payloads/*.json)
fi
[ "${#files[@]}" -gt 0 ] || { echo "Немає payload-ів для відправки" >&2; exit 1; }

fail=0
for i in "${!files[@]}"; do
  f="${files[$i]}"
  # Make повертає "Accepted" з кодом 200, якщо webhook прийняв дані.
  resp=$(curl -sS -w ' [HTTP %{http_code}]' -X POST \
    -H 'Content-Type: application/json' --data-binary "@$f" "$JM_PROCESSOR_WEBHOOK_URL") || resp="curl error"
  printf '%s -> %s\n' "$f" "$resp"
  case "$resp" in *"[HTTP 200]") ;; *) fail=1 ;; esac
  # Пауза, щоб виконання сценарію не накладались (важливо для дедуплікації 01/05).
  [ "$i" -lt $((${#files[@]} - 1)) ] && sleep "$DELAY"
done
exit "$fail"
