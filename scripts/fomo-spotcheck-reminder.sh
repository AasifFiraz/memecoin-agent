#!/usr/bin/env bash
# Weekly reminder to spot-check an automated fomo-scout-cycle result against
# a manual token-scout/deep-tech-scout pass — see logs/feedback-log.md
# 2026-07-12 for why: automated single-shot runs lack the pushback loop and
# cross-candidate pattern accumulation a live manual session has, so the
# only real audit mechanism is periodically comparing depth by hand.
#
# Picks a real, specific candidate from the last 7 days of
# scouting-history.md (not a generic "go check something" nag) so there's
# no friction figuring out what to look at.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

SCOUTING_HISTORY="logs/scouting-history.md"
LOOKBACK_DAYS="${LOOKBACK_DAYS:-7}"

if [ ! -f "$SCOUTING_HISTORY" ]; then
  echo "No scouting-history.md found, nothing to spot-check."
  exit 0
fi

cutoff=$(date -u -v-"${LOOKBACK_DAYS}"d +%Y-%m-%d)

# Match headings like: ## 2026-07-12 — $Yarrow (auto-scouted via fomo alerts poll...)
candidates=$(grep -oE '^## [0-9]{4}-[0-9]{2}-[0-9]{2} — \$[A-Za-z0-9_]+ \(auto-scouted via fomo alerts poll' "$SCOUTING_HISTORY" | while IFS= read -r line; do
  entry_date=$(echo "$line" | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}')
  if [[ "$entry_date" > "$cutoff" || "$entry_date" == "$cutoff" ]]; then
    ticker=$(echo "$line" | grep -oE '\$[A-Za-z0-9_]+')
    echo "${entry_date}|${ticker}"
  fi
done)

if [ -z "$candidates" ]; then
  echo "No automated results in the last ${LOOKBACK_DAYS} days — nothing to spot-check, skipping reminder."
  exit 0
fi

# Pick one at random for variety across weeks. Pure bash (no `shuf` —
# not available on macOS by default, confirmed 2026-07-12).
total_count=$(echo "$candidates" | wc -l | tr -d ' ')
random_line=$(( (RANDOM % total_count) + 1 ))
picked=$(echo "$candidates" | sed -n "${random_line}p")
picked_date="${picked%%|*}"
picked_ticker="${picked##*|}"

message="🔍 *Weekly spot-check reminder*
${total_count} automated result(s) from fomo-scout-cycle in the last ${LOOKBACK_DAYS} days.
Suggested pick: ${picked_ticker} (${picked_date})
Ask me to manually re-run token-scout/deep-tech-scout on it and compare depth against the automated verdict."

./scripts/telegram-notify.sh "$message"
echo "Sent spot-check reminder for ${picked_ticker} (${total_count} candidates in window)"
