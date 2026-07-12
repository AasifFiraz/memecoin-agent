#!/usr/bin/env bash
# One cycle of the automated fomo scouting pipeline:
#   poll -> pre-filter (cheap, no LLM) -> gated full DD (claude -p, capped) ->
#   ledger always -> scouting-history.md + Telegram on PASS or soft-FAIL.
#
# Soft vs hard FAIL (2026-07-12, see logs/feedback-log.md): the user has a
# real track record of profitable investments in candidates that FAILed
# hard-exclusion criteria on unverifiable/inconclusive grounds ($AssetH,
# $HOODETF) rather than confirmed-bad grounds. A FAIL is only suppressed
# from scouting-history.md/Telegram when failSeverity is "hard" (proven
# scam/copycat/meme-only) — "soft" FAILs (data gap, too-early, real product
# signal) surface just like PASS, clearly labeled as needing the user's own
# DD rather than presented as a clean pass.
#
# Intended to run every 20min via launchd (see scripts/fomo-scout-cycle.plist).
# Safe to run manually/repeatedly — all state is dedup-driven off the ledger.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

ALERTS_LOG="logs/fomo-alerts-history.jsonl"
CANDIDATES_LEDGER="logs/fomo-candidates.jsonl"
SCOUTING_HISTORY="logs/scouting-history.md"
ERROR_LOG="logs/fomo-scout-errors.log"
MAX_DD_PER_CYCLE="${MAX_DD_PER_CYCLE:-5}"
RETENTION_DAYS="${RETENTION_DAYS:-30}"

touch "$CANDIDATES_LEDGER" "$ERROR_LOG"

echo "[$(date -u +%FT%TZ)] Cycle start" >> "$ERROR_LOG"

# 1. Collect (Phase 1 — unchanged, standalone script)
./scripts/fomo-alerts-poll.sh

# 1b. Prune fomo-alerts-history.jsonl only — not the candidates ledger (dedup
#     state must persist indefinitely, pruning it would cause re-evaluation
#     and waste real claude -p cost) and not scouting-history.md (permanent
#     curated record). The alerts log's only job is supplying "what's new
#     since last check" to the pre-filter below; an entry's text never
#     changes, so once it's past the retention window it's pure bloat, not
#     lost signal. macOS `date -v` syntax (this pipeline is macOS-only, per
#     launchd usage — no GNU-date fallback needed).
if [ -s "$ALERTS_LOG" ]; then
  cutoff=$(date -u -v-"${RETENTION_DAYS}"d +%Y-%m-%dT%H:%M:%SZ)
  before=$(wc -l < "$ALERTS_LOG" | tr -d ' ')
  tmp_alerts="${ALERTS_LOG}.tmp"
  jq -c --arg cutoff "$cutoff" 'select(.createdAt >= $cutoff)' "$ALERTS_LOG" > "$tmp_alerts" && mv "$tmp_alerts" "$ALERTS_LOG"
  after=$(wc -l < "$ALERTS_LOG" | tr -d ' ')
  pruned=$((before - after))
  if [ "$pruned" -gt 0 ]; then
    echo "[$(date -u +%FT%TZ)] Pruned ${pruned} entries older than ${RETENTION_DAYS}d from ${ALERTS_LOG}" >> "$ERROR_LOG"
  fi
fi

# 2. Cheap pre-filter (no LLM cost) — token-scout's FOMO PRE-FILTER heuristic,
#    approximated via keyword matching since this runs in plain bash, not an
#    agent. Cruder than a real judgment call — genuine borderline cases may
#    slip through in either direction. Only thesis-type entries have text to
#    judge; swap_buy/swap_sell carry no description and are skipped here
#    (not logged to the ledger, so a later thesis for the same ticker isn't
#    blocked).
UTILITY_PATTERN='protocol|infrastructure|SDK|API|platform|integration|settlement|oracle|compliance|custody|verifiable|authorization|x402|github|open.source|smart contract|on-chain|framework|launchpad|treasury|RWA|tokeniz|agent payments|repo\b'

already_evaluated() {
  local key="$1"
  jq -e --arg k "$key" 'select((.tokenAddress // (.ticker + "|" + .network)) == $k)' "$CANDIDATES_LEDGER" > /dev/null 2>&1
}

candidates=$(jq -c 'select(.type == "thesis" and (.comment // "") != "")' "$ALERTS_LOG" 2>/dev/null || true)

processed=0
echo "$candidates" | while IFS= read -r item; do
  [ -z "$item" ] && continue
  ticker=$(jq -r '.ticker // "unknown"' <<< "$item")
  ca=$(jq -r '.tokenAddress // ""' <<< "$item")
  comment=$(jq -r '.comment // ""' <<< "$item")
  key="${ca:-${ticker}|robinhood}"

  if already_evaluated "$key"; then
    continue
  fi

  if ! grep -qEi "$UTILITY_PATTERN" <<< "$comment"; then
    continue
  fi

  if [ "$processed" -ge "$MAX_DD_PER_CYCLE" ]; then
    echo "[$(date -u +%FT%TZ)] Cap hit (${MAX_DD_PER_CYCLE}/cycle) — deferring ${ticker} to next cycle" >> "$ERROR_LOG"
    continue
  fi

  userHandle=$(jq -r '.userHandle // "unknown"' <<< "$item")
  network="robinhood"

  prompt="You are running token-scout in EXTERNAL CANDIDATE MODE for a token surfaced from an automated fomo.family alert. Read /Users/aasifnawaz/Documents/CT-intelligent/memecoin-agent/.claude/skills/token-scout/SKILL.md and follow it exactly for EXTERNAL CANDIDATE MODE.

Candidate:
- Ticker: ${ticker}
- Token address (if known): ${ca:-not provided}
- Network: ${network} (Base perps, fomo.family networkId=4663) — confirm/correct if evidence says otherwise
- Source thesis (fomo.family Alerts feed, trader @${userHandle}): \"${comment}\"

Run the full EXTERNAL CANDIDATE MODE pipeline: CA-source authenticity check, activity gate, all 7 hard exclusion criteria, fomo cross-check, and all 7 scoring criteria if it passes exclusion.

If the candidate FAILs, classify the failure severity:
- \"hard\" — confirmed bad: proven scam markers (mint authority not renounced, honeypot, extreme holder concentration), a proven copycat/impersonation pattern (riding a real project's name with zero verifiable affiliation), or the candidate is meme-only with no real product/technical signal at all.
- \"soft\" — inconclusive, not confirmed-bad: anonymous team but real product/technical signal present, contract or liquidity that could not be verified (not confirmed malicious, just unconfirmable), an X account too new to fully assess, or dev activity borderline-stale but otherwise real. The user has a track record of profitable investments in exactly this category — do not default to \"hard\" just because a hard-exclusion criterion technically tripped; classify by whether the underlying evidence suggests something is actually wrong versus simply unverified.
Omit failSeverity (use null) if exclusionStatus is PASS.

After your normal narrative output, end with EXACTLY one line starting with 'RESULT_JSON: ' followed by a single-line JSON object with this schema (use null where genuinely unverifiable, never guess):
{\"ticker\":\"...\",\"tokenAddress\":\"...\",\"network\":\"...\",\"exclusionStatus\":\"PASS or FAIL\",\"failReason\":\"...\",\"failSeverity\":\"hard or soft or null\",\"overallScore\":number or null,\"confidence\":\"Strong or Emerging or Speculative or null\",\"oneLineThesis\":\"...\"}"

  echo "[$(date -u +%FT%TZ)] Running full DD on ${ticker} (${key})" >> "$ERROR_LOG"

  # Scoped to exactly this invocation via --allowedTools (not global config,
  # not --dangerously-skip-permissions — see scripts/README.md). Research
  # tools only; no Write/Edit since this sub-invocation only prints results,
  # the parent script owns all actual file writes.
  full_output=$(claude -p "$prompt" --allowedTools "Bash WebFetch Read Grep Skill" 2>> "$ERROR_LOG") || {
    echo "[$(date -u +%FT%TZ)] claude -p failed for ${ticker}" >> "$ERROR_LOG"
    continue
  }

  result_line=$(grep '^RESULT_JSON: ' <<< "$full_output" | tail -1 | sed 's/^RESULT_JSON: //')

  if [ -z "$result_line" ] || ! jq -e . <<< "$result_line" > /dev/null 2>&1; then
    echo "[$(date -u +%FT%TZ)] Unparseable RESULT_JSON for ${ticker} — logged raw output, not counted as evaluated (will retry next cycle)" >> "$ERROR_LOG"
    echo "$full_output" >> "$ERROR_LOG"
    continue
  fi

  jq -c --arg ts "$(date -u +%FT%TZ)" '. + {evaluatedAt: $ts, source: "fomo-alerts-poll"}' <<< "$result_line" >> "$CANDIDATES_LEDGER"

  status=$(jq -r '.exclusionStatus' <<< "$result_line")
  severity=$(jq -r '.failSeverity // "null"' <<< "$result_line")

  # Surface PASS and soft-FAIL alike (see header note) — suppress only
  # hard-FAIL (confirmed bad, no point surfacing).
  if [ "$status" = "PASS" ] || { [ "$status" = "FAIL" ] && [ "$severity" = "soft" ]; }; then
    if [ "$status" = "PASS" ]; then
      heading_label="auto-scouted via fomo alerts poll"
      tg_label="🎯 *Token-scout PASS*"
    else
      heading_label="auto-scouted via fomo alerts poll — FAILED exclusion criteria (soft/inconclusive), needs your own DD"
      tg_label="⚠️ *Failed exclusion (soft) — needs your own DD*"
    fi

    {
      echo ""
      echo "## $(date -u +%F) — \$${ticker} (${heading_label})"
      echo ""
      echo "$full_output" | sed '/^RESULT_JSON: /d'
    } >> "$SCOUTING_HISTORY"

    score=$(jq -r '.overallScore // "n/a"' <<< "$result_line")
    confidence=$(jq -r '.confidence // "n/a"' <<< "$result_line")
    thesis=$(jq -r '.oneLineThesis // "no thesis"' <<< "$result_line")
    failReason=$(jq -r '.failReason // ""' <<< "$result_line")
    tg_message="${tg_label}: \$${ticker}
Network: ${network} | Score: ${score} | Confidence: ${confidence}
${thesis}"
    if [ "$status" = "FAIL" ]; then
      tg_message="${tg_message}
Why it failed: ${failReason}"
    fi
    tg_message="${tg_message}
CA: \`${ca:-unknown}\`"

    ./scripts/telegram-notify.sh "$tg_message" >> "$ERROR_LOG" 2>&1 || echo "[$(date -u +%FT%TZ)] Telegram notify failed for ${ticker}" >> "$ERROR_LOG"
  fi

  processed=$((processed + 1))
done

echo "[$(date -u +%FT%TZ)] Cycle end" >> "$ERROR_LOG"
