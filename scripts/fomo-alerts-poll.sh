#!/usr/bin/env bash
# Polls fomo.family's Alerts feed (opencli fomo alerts) and accumulates new,
# deduped items into a local JSONL log — builds depth over time via repeated
# polling since the feed itself has no working pagination trigger (see
# ~/.opencli/sites/fomo/notes.md, 2026-07-12 entry).
#
# Space calls out (~10s+ apart) — back-to-back invocations with no gap fail
# with a network-capture timeout (each call opens its own tab/navigation via
# the adapter's mount-race technique; racing two in a row against each other
# doesn't work). Confirmed 2026-07-12: 0s gap failed, 10s gap succeeded.
set -euo pipefail

LOG_FILE="${FOMO_ALERTS_LOG:-logs/fomo-alerts-history.jsonl}"
MIN_SIZE="${1:-100}"

mkdir -p "$(dirname "$LOG_FILE")"
touch "$LOG_FILE"

existing_keys=$(jq -r 'select(._dedupeKey != null) | ._dedupeKey' "$LOG_FILE" 2>/dev/null | sort -u || true)

new_batch=$(opencli fomo alerts --min-size "$MIN_SIZE" --limit 50 -f json)
added=0

while IFS= read -r item; do
  [ -z "$item" ] && continue
  key=$(jq -r '(.tradeId // "null") + "|" + (.type // "null") + "|" + (.createdAt // "null")' <<< "$item")
  if ! grep -qxF "$key" <<< "$existing_keys"; then
    jq -c --arg k "$key" '. + {_dedupeKey: $k}' <<< "$item" >> "$LOG_FILE"
    existing_keys="${existing_keys}"$'\n'"$key"
    added=$((added + 1))
  fi
done < <(jq -c '.[]' <<< "$new_batch")

total=$(wc -l < "$LOG_FILE" | tr -d ' ')
echo "Polled fomo alerts: +${added} new, ${total} total unique entries -> ${LOG_FILE}"
