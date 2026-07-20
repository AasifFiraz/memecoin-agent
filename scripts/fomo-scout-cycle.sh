#!/usr/bin/env bash
# One cycle of the automated fomo scouting pipeline:
#   poll -> pre-filter (Haiku classification) -> gated full DD (Sonnet, claude -p, capped) ->
#   ledger always -> scouting-history.md + Telegram on PASS or soft-FAIL.
#
# Pre-filter history (2026-07-12): started as a pure bash/jq keyword regex
# (zero LLM cost). Real-world testing found it missed genuine candidates —
# $BioLLM ("bio-AI... partnered with a multi-million dollar company") and
# $HOODETF ("borrow against their ETF baskets") both used zero words from
# the crypto-infra-centric keyword list despite describing real products.
# Same structural gap already documented in deep-tech-scout/SKILL.md
# 2026-07-11 ($BioLLM appears there too) — a fixed keyword list can't cover
# every domain a genuinely novel product might describe itself in, and it's
# also blind to thin captions that hide real substance behind a linked
# tweet (fomo's comment field has no separate structured link — the URL is
# just embedded in the free text). Replaced with a cheap Haiku
# classification pass that can read a linked tweet via agent-reach before
# judging, rather than a static keyword match. Real cost (~15-20 haiku
# calls/cycle), still far cheaper than promoting everything to full Sonnet
# DD.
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
# Intended to run every 15min via launchd (see scripts/fomo-scout-cycle.plist,
# StartInterval=900 — this comment previously said 20min, stale, fixed 2026-07-20).
# Safe to run manually/repeatedly — all state is dedup-driven off the ledger.
#
# Stdin-truncation bug (fixed 2026-07-12): both `claude -p` calls below run
# inside the candidates `while read` loop, which is fed via a pipe
# (`echo "$candidates" | while ...`). Without explicit stdin redirection, a
# subprocess invoked inside such a loop can read from — and drain — the
# loop's own input stream. Reproduced directly: a 3-line piped while-loop
# calling bare `claude -p` processed only the first line before silently
# exiting clean, no error. Real-world effect: exactly one new
# (ticker, comment) pair got prefilter-classified per cycle regardless of
# how many were actually new that cycle, so most new alerts (including
# $NAVEN, sitting unclassified for 5+ hours across 3 separate theses) never
# got a verdict at all — not "filtered out," just never reached. Fixed by
# redirecting `</dev/null` on both `claude -p` invocations.
#
# Parallel full-DD (2026-07-12): full-DD `claude -p` calls used to run one
# at a time inline in the collection loop — real cycles observed 8-13min
# between consecutive candidates (each is a genuine Sonnet research call).
# Restructured into three passes: (1) dedup + cheap Haiku prefilter, serial,
# unchanged logic, collects qualifying candidates into arrays instead of
# running full-DD inline; (2) full-DD calls launched in the background,
# batched at CONCURRENCY=3 at a time (plain `wait` after each batch, not
# `wait -n` — this box only has bash 3.2, no `wait -n` support), each
# wrapped in `timeout` and writing its full output to its own temp file, no
# shared-state writes during this phase; (3) serial result processing reads
# each temp file in original order and does the exact same
# ledger/scouting-history/Telegram writes as before, one at a time — the
# only code that touches shared files is now guaranteed single-threaded.
# Concurrency doesn't change total API spend, only wall-clock time. The
# collection loop below uses process substitution (`< <(...)`) instead of a
# pipe specifically so array writes happen in the current shell, not a
# subshell that would discard them when the loop exits — a pipe here would
# silently lose the whole queue, a different failure mode than the stdin bug
# above but the same root cause (an unexamined subshell boundary).
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

# Overlap protection (2026-07-12): a real cycle once hung with zero output
# for 20+ minutes (most likely a resource conflict with concurrent live
# browser-automation testing against the same tab/extension — not confirmed
# as the sole possible cause though) and launchd fired the next scheduled
# cycle right on top of it, since StartInterval has no built-in single-
# instance enforcement. `mkdir` is atomic on POSIX filesystems (no
# check-then-create race, unlike testing a regular file's existence first)
# — no `flock` on macOS by default, this is the portable equivalent. Stale
# locks (crashed run that never cleaned up) are detected via checking if
# the PID that created the lock is still alive.
LOCK_DIR="logs/.fomo-scout-cycle.lock"
if ! mkdir "$LOCK_DIR" 2>/dev/null; then
  if [ -f "$LOCK_DIR/pid" ] && kill -0 "$(cat "$LOCK_DIR/pid")" 2>/dev/null; then
    echo "[$(date -u +%FT%TZ)] Another cycle (PID $(cat "$LOCK_DIR/pid")) is still running, skipping this run" >> logs/fomo-scout-errors.log
    exit 0
  fi
  echo "[$(date -u +%FT%TZ)] Stale lock found (owning process no longer running), clearing and proceeding" >> logs/fomo-scout-errors.log
  rm -rf "$LOCK_DIR"
  mkdir "$LOCK_DIR"
fi
echo $$ > "$LOCK_DIR/pid"
TMP_DD_DIR=$(mktemp -d "${TMPDIR:-/tmp}/fomo-dd.XXXXXX")
trap 'rm -rf "$LOCK_DIR" "$TMP_DD_DIR"' EXIT

ALERTS_LOG="logs/fomo-alerts-history.jsonl"
CANDIDATES_LEDGER="logs/fomo-candidates.jsonl"
PREFILTER_CACHE="logs/fomo-prefilter-cache.jsonl"
DD_FAILURES_LOG="logs/fomo-dd-failures.jsonl"
SCOUTING_HISTORY="logs/scouting-history.md"
ERROR_LOG="logs/fomo-scout-errors.log"
MAX_DD_PER_CYCLE="${MAX_DD_PER_CYCLE:-5}"
RETENTION_DAYS="${RETENTION_DAYS:-30}"
# Raised 3 -> 5 (2026-07-15, matches MAX_DD_PER_CYCLE): does not change total
# API spend (same number of calls, same tokens each -- see Pass 2 comment
# below, unchanged from the 2026-07-12 concurrency rework). It changes
# wall-clock only. Real measured cost of leaving this at 3 with
# MAX_DD_PER_CYCLE=5: two sequential batches (3, then 2), and `wait` blocks
# the WHOLE first batch until its slowest member exits -- one hung/slow
# candidate (600s timeout) stalled two genuinely-fast candidates behind it
# for the full 10 minutes even though they'd already finished. Measured
# real cycle: ~19min end-to-end. Running all 5 in one batch bounds the
# whole DD phase by the single slowest candidate instead of sum-of-batches.
DD_CONCURRENCY="${DD_CONCURRENCY:-5}"
# Lowered 3 -> 2 (2026-07-15, cost-control pass): each retry is a full
# Sonnet DD call, not a cheap one -- 3 attempts meant a single flaky/erroring
# candidate could cost 3x a normal full-DD before giving up. 2 still allows
# one genuine retry for a transient blip; a candidate that fails twice in a
# row is more likely a real, repeatable problem (bad prompt edge case, a
# tool error specific to that data) than bad luck.
DD_MAX_RETRIES="${DD_MAX_RETRIES:-2}"
# Net-buy-volume trigger threshold (2026-07-13, see Pass 1b below) — a
# ticker needs at least this much NET buy volume (buys minus sells, not
# gross) with zero thesis text to get queued for prefilter. Net, not
# gross: a trader who bought then sold (wash activity, or a real exit)
# nets toward zero or negative and should NOT read as a utility signal —
# a sell can mean the holder thinks the project is dead or is just taking
# profit, neither of which is a reason to promote the token.
MIN_NET_BUY_USD="${MIN_NET_BUY_USD:-2000}"
# Candidate eligibility window (2026-07-15, backlog-clear fix): Pass 1/1b
# used to scan the ENTIRE accumulated ALERTS_LOG every cycle with no age
# limit -- including alerts from days ago that had simply never been
# evaluated yet (backlog). Since MAX_DD_PER_CYCLE throttles throughput and
# jq preserves file order, old backlog entries silently outranked
# same-cycle fresh signals for the DD budget, every single cycle, until the
# backlog fully drained. Confirmed real 2026-07-15: $SWOOD (createdAt
# 2026-07-12, a 2-day-old never-evaluated thesis) consumed a DD slot ahead
# of that cycle's own freshly-polled alerts. This does NOT delete or prune
# ALERTS_LOG (that's RETENTION_DAYS' job, a separate concern) -- older
# entries stay on disk for manual reference/backfill, they just stop being
# eligible to auto-trigger the expensive DD step. 30min default: generous
# enough to tolerate one skipped cycle (overlap lock) without missing a
# genuinely fresh alert, tight enough to functionally exclude the backlog.
CANDIDATE_WINDOW_MINUTES="${CANDIDATE_WINDOW_MINUTES:-30}"

touch "$CANDIDATES_LEDGER" "$PREFILTER_CACHE" "$DD_FAILURES_LOG" "$ERROR_LOG"

echo "[$(date -u +%FT%TZ)] Cycle start" >> "$ERROR_LOG"

# 1. Collect -- REMOVED (2026-07-15, poll/DD decoupling). fomo-alerts-poll.sh
#    no longer runs as a sub-step here; it has its own independent 10-min
#    launchd job now (scripts/fomo-alerts-poll.plist). Reason: polling is
#    free (no LLM calls) but was coupled to this script's 15-min cadence
#    anyway, and a genuine thesis post could scroll out of the rendered
#    feed before a 15-min-spaced poll ever saw it. This cycle now just
#    reads whatever the independent poller has already accumulated in
#    ALERTS_LOG below -- if that job isn't running for some reason, this
#    cycle still runs safely against whatever's already there, just staler.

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

# 1c. Same pruning, same reasoning, applied to the Haiku pre-filter cache
#     (below) — bounded growth, same retention window.
if [ -s "$PREFILTER_CACHE" ]; then
  cutoff=$(date -u -v-"${RETENTION_DAYS}"d +%Y-%m-%dT%H:%M:%SZ)
  cache_before=$(wc -l < "$PREFILTER_CACHE" | tr -d ' ')
  tmp_cache="${PREFILTER_CACHE}.tmp"
  jq -c --arg cutoff "$cutoff" 'select(.classifiedAt >= $cutoff)' "$PREFILTER_CACHE" > "$tmp_cache" && mv "$tmp_cache" "$PREFILTER_CACHE"
  cache_after=$(wc -l < "$PREFILTER_CACHE" | tr -d ' ')
  cache_pruned=$((cache_before - cache_after))
  if [ "$cache_pruned" -gt 0 ]; then
    echo "[$(date -u +%FT%TZ)] Pruned ${cache_pruned} entries older than ${RETENTION_DAYS}d from ${PREFILTER_CACHE}" >> "$ERROR_LOG"
  fi
fi

# 1d. Same pruning, same reasoning, applied to the DD-failure tracker (below)
#     — once a key gives up after DD_MAX_RETRIES it's written to the
#     permanent ledger instead (which already_evaluated() checks), so old
#     failure records past the retention window are pure bloat, not load-
#     bearing state.
if [ -s "$DD_FAILURES_LOG" ]; then
  cutoff=$(date -u -v-"${RETENTION_DAYS}"d +%Y-%m-%dT%H:%M:%SZ)
  fail_before=$(wc -l < "$DD_FAILURES_LOG" | tr -d ' ')
  tmp_fail="${DD_FAILURES_LOG}.tmp"
  jq -c --arg cutoff "$cutoff" 'select(.failedAt >= $cutoff)' "$DD_FAILURES_LOG" > "$tmp_fail" && mv "$tmp_fail" "$DD_FAILURES_LOG"
  fail_after=$(wc -l < "$DD_FAILURES_LOG" | tr -d ' ')
  fail_pruned=$((fail_before - fail_after))
  if [ "$fail_pruned" -gt 0 ]; then
    echo "[$(date -u +%FT%TZ)] Pruned ${fail_pruned} entries older than ${RETENTION_DAYS}d from ${DD_FAILURES_LOG}" >> "$ERROR_LOG"
  fi
fi

# 2. Cheap pre-filter — Haiku classification, not a keyword regex (see
#    header note for why). Runs unrestricted on every new thesis-type item
#    each cycle (no MAX_DD_PER_CYCLE cap here — that cap applies only to
#    the expensive full-DD stage below). Only thesis-type entries have text
#    to judge; swap_buy/swap_sell carry no description and are skipped here
#    (not logged to the ledger, so a later thesis for the same ticker isn't
#    blocked).
# Case-insensitive comparison (2026-07-12, real bug: $COMPUTE ran full-DD
# twice — fomo's alert API returns tokenAddress lowercase, but the full-DD
# sub-invocation's own contract research returned the EIP-55 checksummed
# mixed-case form in its RESULT_JSON, and the exact-string match here didn't
# recognize them as the same address). Addresses are case-insensitive at the
# protocol level; ascii_downcase both sides so a mismatched-case ledger
# entry (like the one $COMPUTE already has) still matches going forward, not
# just newly-written ones.
already_evaluated() {
  local key="$1"
  # ${key,,} would be the obvious lowercase, but that's bash 4+ only — this
  # box has bash 3.2 by default (confirmed: "bad substitution" on ${x,,}).
  # Lowercase inside jq instead via ascii_downcase, applied to both sides.
  jq -e --arg k "$key" 'select(((.tokenAddress // (.ticker + "|" + .network)) | ascii_downcase) == ($k | ascii_downcase))' "$CANDIDATES_LEDGER" > /dev/null 2>&1
}

# CA backfill for thesis-only alerts (2026-07-15, real bug: thesis rows have
# no href in the DOM — see fomo-alerts-poll.sh's own 2026-07-15 fix note —
# so they always carry tokenAddress=null). Without this, the key below falls
# back to "ticker|robinhood", which (a) hardcodes the wrong network for
# anything not actually on robinhood and (b) never matches the ledger's real
# CA-based entry written from an earlier swap alert for the same token — so
# an already-evaluated token (confirmed live: $BioLLM PASS'd twice, $ASSETH
# FAIL'd) gets sent through Haiku prefilter, and potentially a paid Sonnet
# full-DD re-run, as if it were brand new, on every thesis-only alert.
# Scans the full ALERTS_LOG (not just the windowed RECENT_ALERTS) since the
# token likely traded well before this window — most tickers get a swap
# alert (which always has a real href-derived CA) at some point, so this
# recovers it. Most recent match wins (tail -1) in case a ticker was ever
# reused by an unrelated token.
resolve_ca_from_ticker() {
  local ticker="$1"
  jq -r --arg t "$ticker" \
    'select((.tokenAddress // "") != "" and ((.ticker // "") | ascii_downcase) == ($t | ascii_downcase)) | .tokenAddress' \
    "$ALERTS_LOG" 2>/dev/null | tail -1
}

# In-cycle dedup (2026-07-13, real bug: $CHIRPS ran full-DD twice in the
# same cycle, same CA, same timestamp, two different parallel-batch slots —
# real Sonnet spend wasted on an identical token). Root cause: a hot token
# can get multiple distinct thesis alerts (different traders, different
# tradeIds) inside one 20-min window — $CHIRPS had 7 across ~3hrs. Pass 1's
# loop below only checks already_evaluated() (the persisted ledger), and
# that ledger isn't written until Pass 3, AFTER all of this cycle's Pass 2
# DD calls are already kicked off — so a second thesis for the same key
# sails through unblocked and gets queued a second time. Checked here
# instead: has this key already been added to this cycle's own queue.
# Linear scan over Q_KEY, not a lookup table — bash 3.2 has no associative
# arrays, and queued is capped at MAX_DD_PER_CYCLE (default 5), so this is
# never more than a handful of string comparisons.
already_queued_this_cycle() {
  local key_lc
  key_lc=$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')
  local i
  for ((i = 0; i < queued; i++)); do
    if [ "$(printf '%s' "${Q_KEY[$i]}" | tr '[:upper:]' '[:lower:]')" = "$key_lc" ]; then
      return 0
    fi
  done
  return 1
}

# Retry cap (2026-07-13, cost control): a full-DD call that errors or
# returns unparseable output was previously never written to the ledger, so
# it retried every single cycle forever with no limit — real Sonnet spend on
# a candidate that may be permanently, deterministically broken (a bad
# prompt edge case, a tool error specific to that data), not a transient
# blip. Counts failed attempts recorded in DD_FAILURES_LOG (case-insensitive
# key match, same reasoning as already_evaluated above); once a key hits
# DD_MAX_RETRIES, the collection loop below gives up on it permanently.
dd_failure_count() {
  local key="$1"
  jq -c --arg k "$key" 'select((.key | ascii_downcase) == ($k | ascii_downcase))' "$DD_FAILURES_LOG" 2>/dev/null | wc -l | tr -d ' '
}

# Telegram Markdown escaping (2026-07-13, real bug found in production): the
# Telegram bot uses parse_mode=Markdown (legacy), which treats _, *, `, [ as
# formatting delimiters. Real research text can easily contain a single
# unmatched one — $uhood's failReason included "is_scam:false", one lone
# underscore — and Telegram's parser then fails the ENTIRE message with a
# generic "can't find end of the entity" error. The research had already
# succeeded and was correctly written to the ledger/scouting-history; only
# the notification was silently lost, easy to mistake for "nothing found."
# Escape backslash first, then the four delimiter chars, so a literal
# backslash already in the text doesn't get double-escaped.
md_escape() {
  sed -e 's/\\/\\\\/g' -e 's/_/\\_/g' -e 's/\*/\\*/g' -e 's/`/\\`/g' -e 's/\[/\\[/g' <<< "$1"
}

# Cheap Haiku pass, cached. Bash+Skill only (agent-reach's twitter-cli
# backend can read an individual linked tweet directly — CLAUDE.md forbids
# this unattended job from auto-invoking OpenCLI, which is
# manual-invoke-only). No WebFetch: agent-reach is the project's designated
# default for X reads, not a raw fetch — and X generally blocks
# unauthenticated raw fetches anyway. Outputs exactly one line,
# UTILITY_SIGNAL: yes|no, parsed below — if that line is missing/malformed,
# fail closed (treat as "no") rather than silently promoting something the
# classifier couldn't parse.
#
# Cache (2026-07-12): keyed on (ticker, sha256 of the exact comment text),
# NOT a permanent per-ticker blacklist like the full-DD ledger above — a
# meme-flavored mention today shouldn't silently suppress a genuinely
# different, more substantive thesis for the same ticker later. Only
# byte-identical repeat text (e.g. the same alert resurfacing, or a
# near-verbatim repost) skips the Haiku call. Same RETENTION_DAYS window as
# the alerts log (pruned in step 1c above).
prefilter_cache_lookup() {
  local ticker="$1" hash="$2"
  jq -r --arg t "$ticker" --arg h "$hash" 'select(.ticker == $t and .commentHash == $h) | .verdict' "$PREFILTER_CACHE" 2>/dev/null | tail -1
}

# Account-lookup fallback (2026-07-13, real miss: $AgenC — two thesis
# comments were pure hype ("Tetsuo's time to shine", "let me win ALONE?!"),
# no embedded link, so the classifier never looked past the trader's
# reaction and never saw AgenC's own account: verified, real shipped
# Solana product, real GitHub org, tetsuo-backed. The judged surface was
# wrong — a trader's hype level isn't a proxy for whether the project
# itself is real. Fix: when a comment has no link and reads as pure hype,
# let Haiku search for the project's own account before giving up.
#
# CRITICAL: search by contract address, never by ticker alone. Tickers get
# reused by unrelated projects constantly — a ticker-only search can surface
# a same-named but completely different token and produce a confidently
# wrong verdict (worse than an honest "no"). A CA is close to unique per
# network, so it's the only search key trusted here; the prompt requires
# the found account to explicitly reference this exact CA (bio/pinned/recent
# post) before its content counts for anything. No CA on the alert (rare) =
# no fallback, stays with judging the text alone.
has_utility_signal() {
  local ticker="$1" ca="$2" comment="$3"
  local comment_hash
  comment_hash=$(printf '%s' "$comment" | shasum -a 256 | cut -d' ' -f1)

  local cached
  cached=$(prefilter_cache_lookup "$ticker" "$comment_hash")
  if [ "$cached" = "yes" ]; then
    return 0
  elif [ "$cached" = "no" ]; then
    return 1
  fi

  local account_fallback=""
  if [ -n "$ca" ]; then
    account_fallback="

If the text above has NO link and reads as pure hype/PnL talk with no product description, do not default to 'no' yet — first check whether the project itself is real. Run \`twitter search \"${ca}\"\` via Bash (the contract address is close to unique, unlike the ticker) and, if that surfaces nothing, try \`twitter search \"\$${ticker} ${ca}\"\` combined. Only trust an account if its bio, pinned tweet, or a recent post explicitly references this exact contract address (${ca}) or unambiguously the same product this alert describes — a same-named but unrelated project does NOT count, and do not search by ticker name alone (it is not unique and will misattribute a different token's legitimacy to this one). If no account can be tied to this specific CA, stay 'no' — do not guess."
  fi

  local classify_prompt="Classify this fomo.family trader thesis for token \$${ticker} (contract address: ${ca:-none provided}): does it describe a real product, protocol, or technology with genuine utility signal, or is it meme/PnL/hype talk with no real substance?

Thesis text: \"${comment}\"

If this text includes a link to a tweet and the caption alone is too thin to judge, run \`twitter tweet URL_OR_ID\` via Bash (agent-reach's twitter-cli backend, reads a single tweet including replies — see /Users/aasifnawaz/.claude/skills/agent-reach/references/social.md) to read the linked content before deciding. Do not judge on a thin caption alone if a link is present and unread — and do not attempt any other tool (e.g. a generic web fetch) for this, only the exact command above.${account_fallback}

Loosened 2026-07-20: this pipeline runs unattended with no human checkpoint before this decision — a wrong 'no' here loses the candidate for good, while a wrong 'yes' only costs one extra full-DD call downstream (which still has its own hard-exclusion criteria and scoring to catch a genuinely weak candidate). If the text is genuinely ambiguous — some hint of a real product/mechanism mixed with price talk, not purely one or the other — answer 'yes', not 'no'. Reserve 'no' for cases that clearly and only match pure PnL/hype talk with zero product signal anywhere in the text or linked tweet.

End your response with EXACTLY one line: 'UTILITY_SIGNAL: yes' or 'UTILITY_SIGNAL: no'"

  local out verdict
  out=$(claude -p "$classify_prompt" --model claude-haiku-4-5-20251001 --allowedTools "Bash Skill" </dev/null 2>> "$ERROR_LOG") || return 1

  if grep -q '^UTILITY_SIGNAL: yes' <<< "$out"; then
    verdict="yes"
  else
    verdict="no"
  fi
  jq -cn --arg t "$ticker" --arg h "$comment_hash" --arg v "$verdict" --arg ts "$(date -u +%FT%TZ)" \
    '{ticker: $t, commentHash: $h, verdict: $v, classifiedAt: $ts}' >> "$PREFILTER_CACHE"

  [ "$verdict" = "yes" ]
}

# Windowed subset computed once, shared by Pass 1 and Pass 1b below, so both
# passes agree on what counts as "recent" -- see CANDIDATE_WINDOW_MINUTES
# comment above for why this exists. ALERTS_LOG itself is untouched.
candidate_cutoff=$(date -u -v-"${CANDIDATE_WINDOW_MINUTES}"M +%Y-%m-%dT%H:%M:%SZ)
RECENT_ALERTS=$(jq -c --arg cutoff "$candidate_cutoff" 'select(.createdAt >= $cutoff)' "$ALERTS_LOG" 2>/dev/null || true)

candidates=$(jq -c 'select(.type == "thesis" and (.comment // "") != "")' <<< "$RECENT_ALERTS" 2>/dev/null || true)

# Pass 1: dedup + cheap prefilter, serial (fast, already cache-guarded).
# Collects qualifying candidates into parallel indexed arrays (bash 3.2 on
# this box — no associative arrays, no `wait -n`) instead of running full-DD
# inline. Process substitution (`< <(...)`), not a pipe — a pipe would run
# this loop in a subshell, and array writes there vanish when the loop ends.
declare -a Q_TICKER Q_CA Q_COMMENT Q_USERHANDLE Q_KEY
queued=0

while IFS= read -r item; do
  [ -z "$item" ] && continue
  ticker=$(jq -r '.ticker // "unknown"' <<< "$item")
  ca=$(jq -r '.tokenAddress // ""' <<< "$item")
  comment=$(jq -r '.comment // ""' <<< "$item")
  [ -z "$ca" ] && ca=$(resolve_ca_from_ticker "$ticker")
  key="${ca:-${ticker}|robinhood}"

  if already_evaluated "$key"; then
    continue
  fi

  # Checked before the retry-cap/Haiku work below too — no point spending
  # even a cheap Haiku call on a key this cycle's own queue already has
  # covered. See already_queued_this_cycle() above for why this can't just
  # be folded into already_evaluated().
  if already_queued_this_cycle "$key"; then
    echo "[$(date -u +%FT%TZ)] Skipping duplicate ${ticker} (${key}) — already queued this cycle from another alert" >> "$ERROR_LOG"
    continue
  fi

  # Retry cap check before the (cheap but not free) Haiku prefilter call too
  # — no point spending even that on a key we're about to give up on anyway.
  # Giving up writes directly to CANDIDATES_LEDGER with a distinct
  # UNRESOLVED status (not PASS/FAIL — this was never actually evaluated,
  # it's a tooling failure, not a verdict on the token) so already_evaluated
  # catches it immediately on every future cycle, no further retries ever.
  dd_fail_count=$(dd_failure_count "$key")
  if [ "$dd_fail_count" -ge "$DD_MAX_RETRIES" ]; then
    echo "[$(date -u +%FT%TZ)] Giving up on ${ticker} (${key}) after ${dd_fail_count} failed full-DD attempts — marking UNRESOLVED, no further retries" >> "$ERROR_LOG"
    jq -cn --arg t "$ticker" --arg ca "$ca" --arg ts "$(date -u +%FT%TZ)" --arg n "$dd_fail_count" \
      '{ticker: $t, tokenAddress: (if $ca == "" then null else $ca end), network: "robinhood", exclusionStatus: "UNRESOLVED", failReason: ("claude -p failed or returned unparseable output on " + $n + " attempts — not a verdict on the token, a tooling failure"), failSeverity: null, overallScore: null, confidence: null, oneLineThesis: null, evaluatedAt: $ts, source: "fomo-alerts-poll", technicalFailure: true}' >> "$CANDIDATES_LEDGER"
    continue
  fi

  if ! has_utility_signal "$ticker" "$ca" "$comment"; then
    continue
  fi

  if [ "$queued" -ge "$MAX_DD_PER_CYCLE" ]; then
    echo "[$(date -u +%FT%TZ)] Cap hit (${MAX_DD_PER_CYCLE}/cycle) — deferring ${ticker} to next cycle" >> "$ERROR_LOG"
    continue
  fi

  userHandle=$(jq -r '.userHandle // "unknown"' <<< "$item")
  Q_TICKER[$queued]="$ticker"
  Q_CA[$queued]="$ca"
  Q_COMMENT[$queued]="$comment"
  Q_USERHANDLE[$queued]="$userHandle"
  Q_KEY[$queued]="$key"
  queued=$((queued + 1))
done < <(echo "$candidates")

# Pass 1b: net-buy-volume trigger (2026-07-13) — real miss: $AgenC had real
# dollar buys ($995, $1364, $2027) in the fomo feed but zero thesis text
# with substance, so it never even reached the loop above (candidates is
# filtered to type=="thesis" only; swap_buy/swap_sell carry no text and are
# invisible to prefilter entirely). Real capital committed is itself a
# signal worth a cheap Haiku look, even with no written thesis.
#
# NET, not gross: sum(buys) - sum(sells) per key, over the same
# CANDIDATE_WINDOW_MINUTES-windowed RECENT_ALERTS subset Pass 1 uses (not
# the full RETENTION_DAYS-pruned ALERTS_LOG -- same backlog-clear reasoning
# as Pass 1 above applies here too). A trader who bought then sold nets
# toward zero regardless of gross volume — that's wash activity or a real
# exit, not conviction, and must not trigger this path. Only keys with NO
# thesis-type entry *within this same window* are considered here (a key
# whose only thesis is outside the window is correctly untouched by Pass 1
# either, so hasThesis must be computed on the same windowed data or a real
# gap opens between the two passes) — a key that already had a recent
# thesis went through Pass 1 above, including the CA-search fallback in
# has_utility_signal — this pass exists only to catch pure-swap activity
# Pass 1 never sees.
#
# Synthetic comment text is used for the Haiku call since there's no real
# thesis to classify — has_utility_signal's account-lookup fallback (CA
# search) is what actually does the work here, not the placeholder text
# itself. Cache key is a fixed hash per ticker+key (not the dollar amount,
# which changes every cycle) so a given token is only ever sent through
# this path once, not re-spent as its volume grows.
volume_candidates=$(jq -s --argjson min "$MIN_NET_BUY_USD" '
  group_by(.tokenAddress // .ticker) |
  map({
    ticker: .[0].ticker,
    ca: (.[0].tokenAddress // ""),
    hasThesis: (any(.[]; .type == "thesis" and ((.comment // "") != ""))),
    net: ((map(select(.type == "swap_buy") | .usdAmount) | add // 0) - (map(select(.type == "swap_sell") | .usdAmount) | add // 0))
  }) |
  map(select(.hasThesis == false and .net >= $min)) |
  .[]
' <<< "$RECENT_ALERTS" 2>/dev/null || true)

while IFS= read -r item; do
  [ -z "$item" ] && continue
  ticker=$(jq -r '.ticker // "unknown"' <<< "$item")
  ca=$(jq -r '.ca // ""' <<< "$item")
  net=$(jq -r '.net' <<< "$item")
  [ -z "$ca" ] && ca=$(resolve_ca_from_ticker "$ticker")
  key="${ca:-${ticker}|robinhood}"

  if already_evaluated "$key"; then
    continue
  fi

  # Defense-in-depth: the jq group_by above already collapses this loop's
  # own source data to one row per key, so this shouldn't fire in practice
  # — kept for the same reason as the Pass 1 check above, cheap insurance
  # against this key having already been queued by Pass 1 moments ago.
  if already_queued_this_cycle "$key"; then
    continue
  fi

  dd_fail_count=$(dd_failure_count "$key")
  if [ "$dd_fail_count" -ge "$DD_MAX_RETRIES" ]; then
    continue
  fi

  synthetic_comment="No written trader thesis found for \$${ticker} (CA: ${ca:-unknown}). Net buy volume of \$${net} across fomo alert trades in the last ${RETENTION_DAYS}d with no matching sell activity — evaluate based on the project's own on-chain/X footprint, not this placeholder text."
  # Fixed hash (not shasum of the dollar-amount-bearing synthetic text
  # above) so this path fires at most once per key regardless of how the
  # net figure changes cycle to cycle.
  volume_hash=$(printf 'volume-trigger:%s' "$key" | shasum -a 256 | cut -d' ' -f1)
  cached=$(prefilter_cache_lookup "$ticker" "$volume_hash")
  if [ "$cached" = "no" ]; then
    continue
  elif [ "$cached" != "yes" ]; then
    account_check="

No trader thesis text exists for this token — the only signal is \$${net} of net buy volume (buys minus sells) with no matching sell activity in the fomo alerts feed. Run \`twitter search \"${ca}\"\` via Bash to check whether this contract address belongs to a real project (bio/pinned/recent post must explicitly reference this exact CA, ${ca} — do not search by ticker name alone, it is not unique). If no account can be tied to this specific CA, stay 'no'.

End your response with EXACTLY one line: 'UTILITY_SIGNAL: yes' or 'UTILITY_SIGNAL: no'"
    out=$(claude -p "Classify token \$${ticker} (contract address: ${ca:-none provided}) for genuine utility signal.${account_check}" --model claude-haiku-4-5-20251001 --allowedTools "Bash Skill" </dev/null 2>> "$ERROR_LOG") || out=""
    if grep -q '^UTILITY_SIGNAL: yes' <<< "$out"; then
      cached="yes"
    else
      cached="no"
    fi
    jq -cn --arg t "$ticker" --arg h "$volume_hash" --arg v "$cached" --arg ts "$(date -u +%FT%TZ)" \
      '{ticker: $t, commentHash: $h, verdict: $v, classifiedAt: $ts}' >> "$PREFILTER_CACHE"
  fi
  [ "$cached" = "yes" ] || continue

  if [ "$queued" -ge "$MAX_DD_PER_CYCLE" ]; then
    echo "[$(date -u +%FT%TZ)] Cap hit (${MAX_DD_PER_CYCLE}/cycle) — deferring ${ticker} (volume-trigger) to next cycle" >> "$ERROR_LOG"
    continue
  fi

  echo "[$(date -u +%FT%TZ)] Queuing ${ticker} (${key}) via net-buy-volume trigger (\$${net} net, no thesis text)" >> "$ERROR_LOG"
  Q_TICKER[$queued]="$ticker"
  Q_CA[$queued]="$ca"
  Q_COMMENT[$queued]="$synthetic_comment"
  Q_USERHANDLE[$queued]="unknown"
  Q_KEY[$queued]="$key"
  queued=$((queued + 1))
done < <(echo "$volume_candidates" | jq -c '.' 2>/dev/null)

# Pass 2: full-DD, batched in the background at DD_CONCURRENCY at a time.
# Each job writes its full stdout to its own temp file and its exit code to
# a sibling file; no shared-state file (ledger/scouting-history/Telegram) is
# touched here — that's all Pass 3, serial. A portable bash-only timeout
# (no `timeout`/`gtimeout` binary — macOS ships neither by default, same gap
# already worked around for `shuf`/`flock` elsewhere in this pipeline)
# bounds a single hung/slow call so it can't stall the whole batch.
run_with_timeout() {
  local seconds="$1" out_file="$2"; shift 2
  "$@" > "$out_file" 2>> "$ERROR_LOG" &
  local cmd_pid=$!
  ( sleep "$seconds"; kill -9 "$cmd_pid" 2>/dev/null ) &
  local killer_pid=$!
  # set -e is active in this script — `wait` returns the waited process's
  # own exit status, and a non-zero one (the normal case for a FAIL/timeout
  # result, not just a bug) would abort this function immediately under
  # set -e, before `return` ever runs. `|| cmd_exit=$?` is the standard
  # set -e-safe idiom for capturing a command's real exit code.
  local cmd_exit=0
  wait "$cmd_pid" 2>/dev/null || cmd_exit=$?
  kill "$killer_pid" 2>/dev/null || true
  wait "$killer_pid" 2>/dev/null || true
  return "$cmd_exit"
}

network="robinhood"
running=0
for ((i = 0; i < queued; i++)); do
  ticker="${Q_TICKER[$i]}"
  ca="${Q_CA[$i]}"
  comment="${Q_COMMENT[$i]}"
  userHandle="${Q_USERHANDLE[$i]}"
  key="${Q_KEY[$i]}"

  prompt="You are running token-scout in EXTERNAL CANDIDATE MODE for a token surfaced from an automated fomo.family alert. Read /Users/aasifnawaz/Documents/CT-intelligent/memecoin-agent/.claude/skills/token-scout/SKILL.md and follow it exactly for EXTERNAL CANDIDATE MODE.

Candidate:
- Ticker: ${ticker}
- Token address (if known): ${ca:-not provided}
- Network: ${network} (Base perps, fomo.family networkId=4663) — confirm/correct if evidence says otherwise
- Source thesis (fomo.family Alerts feed, trader @${userHandle}): \"${comment}\"

Run the full EXTERNAL CANDIDATE MODE pipeline: X-only activity gate, all 6 hard exclusion criteria, fomo cross-check, and all 7 scoring criteria if it passes exclusion. Market cap/stage is passive-only — never actively query DexScreener/CoinGecko/any price API for it, only use a figure already passively present in data you're already reading; if none is available, that criterion is N/A, do not FAIL for lack of data. Contract red flags must be a real, verified block-explorer check, never assumed clean. A missing GitHub repo is not itself a FAIL for the activity gate or dev/team-activity criterion — many real projects have no public repo.

If the candidate FAILs, classify the failure severity:
- \"hard\" — confirmed bad: proven scam markers (mint authority not renounced, honeypot, extreme holder concentration), a proven copycat/impersonation pattern (riding a real project's name with zero verifiable affiliation), or the candidate is meme-only with no real product/technical signal at all.
- \"soft\" — inconclusive, not confirmed-bad: anonymous team but real product/technical signal present, a contract that could not be verified (not confirmed malicious, just unconfirmable), an X account too new to fully assess, or dev/team activity borderline-stale but otherwise real (e.g. no GitHub but active public comms/updates). The user has a track record of profitable investments in exactly this category — do not default to \"hard\" just because a hard-exclusion criterion technically tripped; classify by whether the underlying evidence suggests something is actually wrong versus simply unverified.
Omit failSeverity (use null) if exclusionStatus is PASS.

After your normal narrative output, end with EXACTLY one line starting with 'RESULT_JSON: ' followed by a single-line JSON object with this schema (use null where genuinely unverifiable, never guess):
{\"ticker\":\"...\",\"tokenAddress\":\"...\",\"network\":\"...\",\"exclusionStatus\":\"PASS or FAIL\",\"failReason\":\"...\",\"failSeverity\":\"hard or soft or null\",\"overallScore\":number or null,\"confidence\":\"Strong or Emerging or Speculative or null\",\"oneLineThesis\":\"...\",\"keyEvidence\":[\"...\",\"...\"]}

keyEvidence: 3-5 short strings (each under ~100 chars), the SPECIFIC facts that actually drove this verdict — not a restatement of the thesis. Pull from your own research: GitHub commit recency/count if checked, X account age/activity if checked, the actual contract-check result (mint/renounce status, holder concentration, verification-tool response), and any other concrete evidence that was decision-relevant. Cite real numbers/dates where you have them (\"GitHub: 12 commits, last 2026-07-10\" not \"GitHub looks active\"). Skip a dimension entirely rather than padding with a vague filler bullet if you have nothing concrete to report on it."

  echo "[$(date -u +%FT%TZ)] Running full DD on ${ticker} (${key}) [parallel batch, slot ${i}]" >> "$ERROR_LOG"

  # Scoped to exactly this invocation via --allowedTools (not global config,
  # not --dangerously-skip-permissions — see scripts/README.md). Research
  # tools only; no Write/Edit since this sub-invocation only prints results,
  # the parent script owns all actual file writes (in Pass 3, after this
  # background job has fully exited).
  (
    # Same set -e exit-code-capture idiom as inside run_with_timeout itself
    # — a non-zero return (the normal case whenever claude -p genuinely
    # fails or times out, not just a bug) would otherwise abort this
    # subshell right here, before the exit file ever gets written.
    dd_exit=0
    # --model pinned explicitly (2026-07-15, cost-control pass): this call
    # previously had no --model flag at all, silently riding whatever the
    # CLI's own built-in default happened to be -- unverified anywhere in
    # settings.json (checked: none of global/project/worktree settings pin
    # a default model). The header comment above already claims "Sonnet,
    # claude -p, capped" -- this makes that true instead of assumed, and
    # removes the risk of an account-level or CLI-version default change
    # silently switching every one of these (up to MAX_DD_PER_CYCLE per
    # cycle, every 15min) to a pricier model with zero visible change here.
    run_with_timeout 600 "$TMP_DD_DIR/$i.out" claude -p "$prompt" --model claude-sonnet-5 --allowedTools "Bash WebFetch Read Grep Skill" </dev/null || dd_exit=$?
    echo "$dd_exit" > "$TMP_DD_DIR/$i.exit"
  ) &

  running=$((running + 1))
  if [ "$running" -ge "$DD_CONCURRENCY" ]; then
    wait
    running=0
  fi
done
wait

# Pass 3: serial result processing — reads each temp file in original
# order, identical ledger/scouting-history/Telegram logic to before. All
# API calls already finished in Pass 2; nothing here touches the network
# except the (fast, non-LLM) Telegram send.
for ((i = 0; i < queued; i++)); do
  ticker="${Q_TICKER[$i]}"
  ca="${Q_CA[$i]}"
  key="${Q_KEY[$i]}"
  out_file="$TMP_DD_DIR/$i.out"
  exit_file="$TMP_DD_DIR/$i.exit"

  if [ ! -f "$exit_file" ] || [ "$(cat "$exit_file")" != "0" ]; then
    echo "[$(date -u +%FT%TZ)] claude -p failed or timed out for ${ticker}" >> "$ERROR_LOG"
    jq -cn --arg k "$key" --arg t "$ticker" --arg ts "$(date -u +%FT%TZ)" --arg reason "claude_p_nonzero_exit_or_timeout" \
      '{key: $k, ticker: $t, failedAt: $ts, reason: $reason}' >> "$DD_FAILURES_LOG"
    continue
  fi

  full_output=$(cat "$out_file")
  result_line=$(grep '^RESULT_JSON: ' <<< "$full_output" | tail -1 | sed 's/^RESULT_JSON: //')

  if [ -z "$result_line" ] || ! jq -e . <<< "$result_line" > /dev/null 2>&1; then
    echo "[$(date -u +%FT%TZ)] Unparseable RESULT_JSON for ${ticker} — logged raw output (will retry until DD_MAX_RETRIES, then give up permanently)" >> "$ERROR_LOG"
    echo "$full_output" >> "$ERROR_LOG"
    jq -cn --arg k "$key" --arg t "$ticker" --arg ts "$(date -u +%FT%TZ)" --arg reason "unparseable_result_json" \
      '{key: $k, ticker: $t, failedAt: $ts, reason: $reason}' >> "$DD_FAILURES_LOG"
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
    md_ticker=$(md_escape "$ticker")
    md_thesis=$(md_escape "$thesis")
    md_failReason=$(md_escape "$failReason")

    # keyEvidence (2026-07-13): the full-DD call already does real research
    # (GitHub, X, block-explorer checks) and already produces this detail in
    # its narrative output — previously that detail only ever reached
    # scouting-history.md, Telegram got just the one-line thesis. Same call,
    # same cost, just forwarding more of what it already produced. Each
    # bullet through md_escape() same as thesis/failReason above — this is
    # exactly the class of dynamic text that broke delivery before.
    evidence_block=""
    while IFS= read -r ev; do
      [ -z "$ev" ] && continue
      evidence_block="${evidence_block}
• $(md_escape "$ev")"
    done < <(jq -r '.keyEvidence // [] | .[]' <<< "$result_line" 2>/dev/null)

    tg_message="${tg_label}: \$${md_ticker}
Network: ${network} | Score: ${score} | Confidence: ${confidence}
${md_thesis}"
    if [ "$status" = "FAIL" ]; then
      tg_message="${tg_message}
Why it failed: ${md_failReason}"
    fi
    if [ -n "$evidence_block" ]; then
      tg_message="${tg_message}

Key evidence:${evidence_block}"
    fi
    tg_message="${tg_message}
CA: \`${ca:-unknown}\`"

    # Telegram hard-caps messages at 4096 chars — safety truncate well below
    # that (3800, leaving real margin) rather than let a send fail outright
    # on an unusually verbose response. Truncating mid-evidence-block is
    # still useful (partial detail beats none); scouting-history.md always
    # has the untruncated full narrative regardless.
    if [ "${#tg_message}" -gt 3800 ]; then
      tg_message="${tg_message:0:3800}
…(truncated — full detail in scouting-history.md)"
    fi

    ./scripts/telegram-notify.sh "$tg_message" >> "$ERROR_LOG" 2>&1 || echo "[$(date -u +%FT%TZ)] Telegram notify failed for ${ticker}" >> "$ERROR_LOG"
  fi
done

echo "[$(date -u +%FT%TZ)] Cycle end" >> "$ERROR_LOG"
