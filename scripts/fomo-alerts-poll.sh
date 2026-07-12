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
#
# Burst/coverage-gap detection (2026-07-12): --limit 50 is a hard client-side
# cap on the API call below. If the raw batch comes back at exactly 50, the
# feed had at least that many qualifying items and we can't tell if there
# were more beyond the cap — a real chance some got evicted before this poll
# ever saw them (no pagination trigger exists to page past this, see
# ~/.opencli/sites/fomo/notes.md). Getting fewer than 50 back means we
# genuinely got everything currently available, no ambiguity. Real measured
# baseline 2026-07-12: busiest observed 20min window all day was 17 items
# (34% of cap) — this flag exists to catch the day that assumption breaks,
# not because it's already happening.
set -euo pipefail

LOG_FILE="${FOMO_ALERTS_LOG:-logs/fomo-alerts-history.jsonl}"
COVERAGE_GAP_LOG="${FOMO_COVERAGE_GAP_LOG:-logs/fomo-coverage-gaps.log}"
MIN_SIZE="${1:-100}"
API_LIMIT=50

mkdir -p "$(dirname "$LOG_FILE")"
touch "$LOG_FILE" "$COVERAGE_GAP_LOG"

existing_keys=$(jq -r 'select(._dedupeKey != null) | ._dedupeKey' "$LOG_FILE" 2>/dev/null | sort -u || true)

new_batch=$(opencli fomo alerts --min-size "$MIN_SIZE" --limit "$API_LIMIT" -f json)
batch_size=$(jq 'length' <<< "$new_batch")
coverage_gap_note=""
if [ "$batch_size" -eq "$API_LIMIT" ]; then
  coverage_gap_note=" [POSSIBLE COVERAGE GAP: batch hit the ${API_LIMIT}-item cap exactly, may have missed items beyond it]"
  echo "[$(date -u +%FT%TZ)] Batch hit ${API_LIMIT}-item cap exactly — possible missed items beyond the cap this poll" >> "$COVERAGE_GAP_LOG"
fi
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
echo "Polled fomo alerts: +${added} new, ${total} total unique entries -> ${LOG_FILE}${coverage_gap_note}"
