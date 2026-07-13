#!/usr/bin/env bash
# On-demand cost/volume summary for the fomo scouting pipeline (2026-07-13).
# Counts API CALLS, not exact dollar cost — claude -p's current invocation
# in fomo-scout-cycle.sh doesn't request/parse structured cost telemetry
# (would require --output-format json and a parser change touching the
# RESULT_JSON extraction this pipeline already depends on; out of scope for
# this pass, call-count is a real, low-risk proxy for spend since each call
# type has a roughly consistent cost).
#
# Full-DD (Sonnet, multi-tool-call agentic research) is the dominant cost
# driver by a wide margin — one call is a real research task (SKILL.md read,
# X/GitHub/block-explorer checks), not a single completion. Prefilter
# (Haiku) calls are comparatively cheap classification-only calls.
#
# Total full-DD calls = ledger entries with a real verdict (PASS/FAIL, one
# call each) + every entry in fomo-dd-failures.jsonl (one call per failed
# attempt, including ones that eventually gave up as UNRESOLVED — that
# ledger entry itself represents DD_MAX_RETRIES calls, not one, so it's
# deliberately not double-counted here: UNRESOLVED entries contribute 0 to
# the ledger-side count, their calls are already fully captured via the
# failures log).
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

CANDIDATES_LEDGER="logs/fomo-candidates.jsonl"
PREFILTER_CACHE="logs/fomo-prefilter-cache.jsonl"
DD_FAILURES_LOG="logs/fomo-dd-failures.jsonl"

touch "$CANDIDATES_LEDGER" "$PREFILTER_CACHE" "$DD_FAILURES_LOG"

today_cutoff=$(date -u -v-1d +%Y-%m-%dT%H:%M:%SZ)
week_cutoff=$(date -u -v-7d +%Y-%m-%dT%H:%M:%SZ)

count_since() {
  local file="$1" field="$2" cutoff="$3"
  jq -r --arg c "$cutoff" --arg f "$field" 'select(.[$f] >= $c)' "$file" 2>/dev/null | jq -s 'length' 2>/dev/null || echo 0
}

ledger_verdicts_total=$(jq -r 'select(.exclusionStatus == "PASS" or .exclusionStatus == "FAIL")' "$CANDIDATES_LEDGER" 2>/dev/null | jq -s 'length' 2>/dev/null || echo 0)
ledger_verdicts_today=$(jq -r --arg c "$today_cutoff" 'select((.exclusionStatus == "PASS" or .exclusionStatus == "FAIL") and .evaluatedAt >= $c)' "$CANDIDATES_LEDGER" 2>/dev/null | jq -s 'length' 2>/dev/null || echo 0)
ledger_verdicts_week=$(jq -r --arg c "$week_cutoff" 'select((.exclusionStatus == "PASS" or .exclusionStatus == "FAIL") and .evaluatedAt >= $c)' "$CANDIDATES_LEDGER" 2>/dev/null | jq -s 'length' 2>/dev/null || echo 0)

fail_calls_total=$(wc -l < "$DD_FAILURES_LOG" | tr -d ' ')
fail_calls_today=$(count_since "$DD_FAILURES_LOG" "failedAt" "$today_cutoff")
fail_calls_week=$(count_since "$DD_FAILURES_LOG" "failedAt" "$week_cutoff")

dd_total=$((ledger_verdicts_total + fail_calls_total))
dd_today=$((ledger_verdicts_today + fail_calls_today))
dd_week=$((ledger_verdicts_week + fail_calls_week))

prefilter_total=$(wc -l < "$PREFILTER_CACHE" | tr -d ' ')
prefilter_today=$(count_since "$PREFILTER_CACHE" "classifiedAt" "$today_cutoff")
prefilter_week=$(count_since "$PREFILTER_CACHE" "classifiedAt" "$week_cutoff")

pass_count=$(jq -r 'select(.exclusionStatus == "PASS")' "$CANDIDATES_LEDGER" 2>/dev/null | jq -s 'length' 2>/dev/null || echo 0)
fail_soft_count=$(jq -r 'select(.exclusionStatus == "FAIL" and .failSeverity == "soft")' "$CANDIDATES_LEDGER" 2>/dev/null | jq -s 'length' 2>/dev/null || echo 0)
fail_hard_count=$(jq -r 'select(.exclusionStatus == "FAIL" and .failSeverity == "hard")' "$CANDIDATES_LEDGER" 2>/dev/null | jq -s 'length' 2>/dev/null || echo 0)
unresolved_count=$(jq -r 'select(.exclusionStatus == "UNRESOLVED")' "$CANDIDATES_LEDGER" 2>/dev/null | jq -s 'length' 2>/dev/null || echo 0)

echo "=== Fomo Scouting Pipeline — Cost Report ==="
echo "Generated: $(date -u +%FT%TZ)"
echo ""
echo "Full-DD (Sonnet, expensive — real multi-tool-call research per call):"
echo "  Today (24h):  ${dd_today} calls"
echo "  Last 7 days:  ${dd_week} calls"
echo "  All-time:     ${dd_total} calls"
echo ""
echo "  Breakdown (all-time, by outcome):"
echo "    PASS:                        ${pass_count}"
echo "    FAIL (soft, still surfaced):  ${fail_soft_count}"
echo "    FAIL (hard, suppressed):      ${fail_hard_count}"
echo "    UNRESOLVED (gave up, tooling failure not a verdict): ${unresolved_count}"
echo "    Failed attempts (any reason, incl. ones that succeeded on retry): ${fail_calls_total}"
echo ""
echo "Prefilter (Haiku, cheap — classification only):"
echo "  Today (24h):  ${prefilter_today} calls"
echo "  Last 7 days:  ${prefilter_week} calls"
echo "  All-time:     ${prefilter_total} calls"
echo ""
echo "Note: counts API calls, not exact \$ cost — full-DD (Sonnet, agentic"
echo "research) is the dominant cost driver by a wide margin over prefilter"
echo "(Haiku, single classification)."
