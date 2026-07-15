#!/usr/bin/env bash
# Polls fomo.family's Alerts feed via a persistent, never-reloaded bound
# browser tab (opencli session "fomo") instead of a fresh REST snapshot per
# call.
#
# Why this replaced the old REST-intercept approach (2026-07-14): the old
# script did a hard `page.goto` reload every call (see git history). A hard
# reload is confirmed (~/.opencli/sites/fomo/notes.md, 2026-07-12 entries)
# to sometimes get a backend snapshot that silently omits real, recent
# items -- 3 independent CLI pulls minutes apart all missed the same 2 real
# trades, ruled out size-filter and pagination-cap explanations. The user
# independently reproduced the same class of loss by watching a token
# vanish from the live UI on a manual page refresh -- strong evidence the
# loss is tied to *reloading*, not to polling frequency or feed volume.
#
# Fix validated live before building this (2026-07-14): bound a tab, left
# it untouched (no scroll/reload/interaction) for 10 minutes, snapshotted
# the DOM before and after. Result: 51 -> 58 alert rows, zero drops, 5
# genuinely new trades appeared at the top on their own. Confirms both (a)
# the app itself keeps accumulating new alerts into an idle tab without any
# interaction, and (b) a fresh, independent `opencli browser fomo eval` call
# reliably reads that accumulated state -- session binding is owned by the
# always-on browser extension, not per-process state (no session file found
# on disk; a brand-new process resolved the same bound tab with no rebind).
#
# Side benefit: the old "hit the 50-item cap, may have missed items beyond
# it" coverage-gap risk (see prior COVERAGE_GAP_LOG logic, removed here) no
# longer applies -- there is no per-call cap in this model, the DOM holds
# everything accumulated since the tab was last bound.
#
# Network coverage fix (2026-07-15): the row selector originally only
# matched /tokens/robinhood/ and /tokens/solana/ hrefs -- confirmed live
# that the same Alerts panel also carries /tokens/base/ and
# /tokens/ethereum/ activity, silently dropped entirely since day one of
# this rewrite (real miss: a Base-network token's Thesis post the user
# found manually never reached the pipeline). Broadened to match any
# /tokens/<network>/ path; network is still read from the URL itself, not
# hardcoded, so this covers whatever networks the feed carries without
# needing another edit if fomo adds more chains later.
#
# Poll/DD decoupling (2026-07-15): this script used to run once per 15-min
# fomo-scout-cycle.sh invocation, coupled to the same cadence as the
# expensive Haiku-prefilter/Sonnet-DD steps. Real miss traced to this: a
# genuine thesis post can scroll out of whatever's currently rendered in a
# busy feed before a 15-min-spaced poll ever reads it -- polling itself is
# free (no LLM calls), so there's no cost reason to leave it coupled to the
# expensive steps' cadence. Now scheduled independently, every 10 minutes,
# via its own launchd job (scripts/fomo-alerts-poll.plist) -- see that
# file's header for why 10min, not tighter. fomo-scout-cycle.sh no longer
# calls this script itself; it just reads whatever this has already
# accumulated. Overlap-protected the same way fomo-scout-cycle.sh is (see
# LOCK_DIR below) since it now runs unattended on its own schedule instead
# of as a sub-step of an already-lock-protected parent.
#
# Filter-drift check (2026-07-15): this reads whatever the live UI's own
# "Filters >$X" control is currently set to -- since it's the same tab the
# user browses manually, a manual filter change (e.g. raised to >$10K to
# dig up older/thesis content) silently changes what this poll captures
# too, with no visible signal that anything changed. Logged as a warning
# below if it's not the pipeline's expected >$100 default, rather than
# auto-clicking to "fix" it -- no verified, safe click-path exists for the
# filter control, and CLAUDE.md's fomo-adapter guardrail is explicit about
# not proceeding with an unverified click path on this site.
#
# Known limitation, accepted for now (2026-07-14, see logs/feedback-log.md):
# if the Mac sleeps for a long stretch, the browser extension's live
# connection can drop and the bound tab goes stale. Handled below via a
# liveness check + auto-rebind, and treated as a soft-fail (log, skip this
# poll, exit 0) rather than crashing the whole scouting cycle -- same
# fail-soft posture as the retry-cap/UNRESOLVED handling in
# fomo-scout-cycle.sh. Temporary in practice: this pipeline's next step is
# moving to an always-on cloud host, which removes the sleep risk entirely.
#
# Thesis-row capture + composite dedupe key fix (2026-07-15): investigation
# triggered by the poll repeatedly reporting "+0 new" despite the live tab
# clearly accumulating fresh activity. Two distinct bugs found:
#
# 1. Thesis posts were never captured at all, at the selector level. They
#    render as `div[role="link"]` with NO href (confirmed live via DOM
#    inspection) -- the old `a[href*="/tokens/"]` selector simply never saw
#    them, so they never reached the loop below, not even the "no tradeId,
#    skip" path. Now selecting the shared `div.border-b` row wrapper (used
#    by both trade rows and thesis rows) and branching on whether an
#    `a[href*="/tokens/"]` exists inside it.
#
# 2. `tradeId` (the URL query param) is NOT a stable per-trade-event id --
#    confirmed live, 3x: the same tradeId reappeared later with a
#    different $ amount, different MC, and in one case a different
#    Buy/Sell direction, for the same trader+ticker+network combo. It
#    looks scoped to (trader, token) and gets reused across that trader's
#    later trades on the same token -- not a random UUID collision. Checked
#    the DOM for a better id (none -- no data-* beyond generic UI state)
#    and the network tab (no dedicated alerts/thesis endpoint -- this panel
#    appears to update over WebSocket, invisible to both opencli's
#    HTTP-only network capture and the Performance Resource Timing API
#    used to check). No cleaner id exists client-side.
#
#    Fix: dedupe key is now `(tradeId or "notid" for thesis rows) + "::" +
#    rowText with the ticking "Xs/Xm/Xh/Xd" elapsed-time token stripped`.
#    That token is the only part of rowText that changes for the SAME
#    underlying event (already identified as the reason plain rowText
#    hashing was rejected, above) -- everything else (handle, action,
#    ticker, $ amount, MC) is a real fingerprint of what happened. Stored
#    in `_dedupeKey` (field already existed, previously just a copy of
#    tradeId); `tradeId` itself is kept as-is for reference, now nullable.
#
#    Known residual gap: the "is up ... since buy" PnL-milestone rows (see
#    type=unknown handling below) don't have a Buy/Sell/Thesis prefix
#    before their own elapsed-time token, so it isn't stripped for those --
#    a repeat milestone notification could log as a "new" entry each poll.
#    Same accepted-imprecision tier as that row shape's other known issues;
#    unlike the two bugs above, this produces a harmless duplicate rather
#    than losing real content, so not blocking this fix.
set -euo pipefail

LOG_FILE="${FOMO_ALERTS_LOG:-logs/fomo-alerts-history.jsonl}"
SESSION="${FOMO_BROWSER_SESSION:-fomo}"
EXPECTED_FILTER="${FOMO_EXPECTED_FILTER:->\$100}"

mkdir -p "$(dirname "$LOG_FILE")"
touch "$LOG_FILE"

# Overlap protection (2026-07-15): this now runs on its own 10-min launchd
# schedule instead of as a sub-step of the already-lock-protected
# fomo-scout-cycle.sh -- same mkdir-is-atomic pattern as that script's own
# LOCK_DIR, same reasoning (no flock on macOS by default; stale-lock
# detection via checking if the owning PID is still alive).
LOCK_DIR="logs/.fomo-alerts-poll.lock"
if ! mkdir "$LOCK_DIR" 2>/dev/null; then
  if [ -f "$LOCK_DIR/pid" ] && kill -0 "$(cat "$LOCK_DIR/pid")" 2>/dev/null; then
    echo "[$(date -u +%FT%TZ)] fomo-alerts-poll: another poll (PID $(cat "$LOCK_DIR/pid")) is still running, skipping this run" >&2
    exit 0
  fi
  rm -rf "$LOCK_DIR"
  mkdir "$LOCK_DIR"
fi
echo $$ > "$LOCK_DIR/pid"
trap 'rm -rf "$LOCK_DIR"' EXIT

# Liveness + auto-rebind. A stale/missing session must not take down the
# whole cycle (fomo-scout-cycle.sh calls this under `set -euo pipefail` with
# no error handling of its own around this call) -- log clearly and exit 0
# with zero new items instead.
if ! opencli browser "$SESSION" eval "1" > /dev/null 2>&1; then
  if ! opencli browser "$SESSION" bind > /dev/null 2>&1; then
    echo "[$(date -u +%FT%TZ)] fomo-alerts-poll: no bindable '${SESSION}' tab found (browser closed, tab closed, or Mac was asleep) -- skipping this poll, 0 new items" >&2
    echo "Polled fomo alerts: +0 new (session unavailable, see stderr) -> ${LOG_FILE}"
    exit 0
  fi
  echo "[$(date -u +%FT%TZ)] fomo-alerts-poll: session was stale, re-bound to current tab" >&2
fi

# Scope to the Alerts sidebar by anchoring on the fixed 'Traders' label
# (unique to this panel -- same known-text anchoring technique used to fix
# a real footer-widget false-positive when this adapter was first built,
# see notes.md 2026-07-11/12 entries), 6 levels up to the panel container
# (verified 2026-07-14 against the live DOM). Each row's `tradeId` comes
# from a real UUID embedded in the row's own href query param -- confirmed
# live, a far more reliable identity key than hashing the display text
# (which changes every poll as the "Xm ago" label ticks upward for the SAME
# underlying event -- two rows with identical trader/ticker/amount but
# different tradeIds are genuinely different trades, not a dedup bug).
RAW=$(opencli browser "$SESSION" eval "(() => {
  const traders = Array.from(document.querySelectorAll('*')).find(el => el.children.length === 0 && el.textContent.trim() === 'Traders');
  if (!traders) return {rows: [], filter: null};
  let c = traders;
  for (let i = 0; i < 6; i++) { c = c.parentElement; if (!c) return {rows: [], filter: null}; }
  // Scoped to the scroll container's DIRECT children only (2026-07-15 fix
  // -- a plain c.querySelectorAll('div.border-b') also matches nested
  // sub-elements inside each row that happen to reuse the same generic
  // Tailwind class for an internal divider, producing duplicate/truncated
  // fragment "rows" alongside the real ones. Confirmed live: direct
  // children of .overflow-y-auto gives exactly one clean row per real
  // alert, with no fragments.
  const scroller = c.querySelector('.overflow-y-auto');
  const rowEls = scroller ? Array.from(scroller.children) : [];
  const filterEl = Array.from(document.querySelectorAll('*')).find(e => e.children.length === 0 && /^>\\\$/.test(e.textContent.trim()));
  return {
    filter: filterEl ? filterEl.textContent.trim() : null,
    rows: rowEls.map(row => {
      const link = row.querySelector('a[href*=\"/tokens/\"]');
      let tradeId = null, network = null, tokenAddress = null;
      if (link) {
        const href = link.getAttribute('href') || '';
        const url = new URL(href, 'https://fomo.family');
        const parts = url.pathname.split('/').filter(Boolean);
        tradeId = url.searchParams.get('tradeId');
        network = parts[1] || null;
        tokenAddress = parts[2] || null;
      }
      // Collapse embedded whitespace, including literal newlines that show
      // up in multi-line thesis posts (reply-citation lines like
      // \"@handle's post\") -- confirmed live these break JSON parsing of
      // the whole RAW payload otherwise (control character in a JSON
      // string), silently zeroing out the entire poll, not just the one
      // offending row.
      return { tradeId, network, tokenAddress, rowText: row.textContent.trim().replace(/\\s+/g, ' ') };
    })
  };
})()" 2>/dev/null) || RAW='{"rows":[],"filter":null}'

if ! jq -e . <<< "$RAW" > /dev/null 2>&1; then
  echo "[$(date -u +%FT%TZ)] fomo-alerts-poll: eval returned unparseable output -- skipping this poll" >&2
  echo "Polled fomo alerts: +0 new (parse error) -> ${LOG_FILE}"
  exit 0
fi

# Filter-drift warning, not a fix (see header comment for why no auto-click).
current_filter=$(jq -r '.filter // "not found"' <<< "$RAW")
if [ "$current_filter" != "$EXPECTED_FILTER" ]; then
  echo "[$(date -u +%FT%TZ)] fomo-alerts-poll: WARNING -- live filter is '${current_filter}', expected '${EXPECTED_FILTER}'. Someone changed it on the shared tab (manual browsing shares state with this poll) -- what gets captured no longer matches the pipeline's intended default until it's changed back." >&2
fi

# K/M/B-suffixed dollar strings ("1.3K", "2.8M") -> plain numbers, since
# downstream (fomo-scout-cycle.sh Pass 1b) sums .usdAmount arithmetically.
parse_usd() {
  local raw="${1//,/}" num suffix
  if [[ "$raw" =~ ^([0-9.]+)([KMB]?)$ ]]; then
    num="${BASH_REMATCH[1]}"; suffix="${BASH_REMATCH[2]}"
    case "$suffix" in
      K) awk -v n="$num" 'BEGIN{printf "%.2f", n*1000}' ;;
      M) awk -v n="$num" 'BEGIN{printf "%.2f", n*1000000}' ;;
      B) awk -v n="$num" 'BEGIN{printf "%.2f", n*1000000000}' ;;
      *) echo "$num" ;;
    esac
  else
    echo "0"
  fi
}

existing_ids=$(jq -r 'select(._dedupeKey != null) | ._dedupeKey' "$LOG_FILE" 2>/dev/null | sort -u || true)
added=0
now_ts="$(date -u +%FT%TZ)"

while IFS= read -r item; do
  [ -z "$item" ] && continue
  tid=$(jq -r '.tradeId // empty' <<< "$item")
  row=$(jq -r '.rowText' <<< "$item")
  [ -z "$row" ] && continue   # nothing to key off at all, skip

  # See "Thesis-row capture + composite dedupe key fix" in the header for
  # why this isn't just `.tradeId` anymore.
  stable_text=$(sed -E 's/(Buy|Sell|Thesis)[0-9]+[smhd]/\1/' <<< "$row")
  dedupe_key="${tid:-notid}::${stable_text}"

  if grep -qxF "$dedupe_key" <<< "$existing_ids"; then
    continue
  fi

  # Best-effort structured parse of the concatenated row text (no separators
  # in the raw DOM text between trader/action/time/ticker/amount/MC). A
  # multi-word ticker (e.g. "VIBE CAT") or a leading '?' glyph (an
  # unverified-token icon's alt-text artifact, not part of the real ticker)
  # are handled below; parse failures fall back to "unknown"/empty rather
  # than dropping the item -- downstream reads free text anyway (Haiku
  # prefilter, full-DD), so an imperfect parse degrades gracefully instead
  # of losing the alert entirely.
  #
  # Known edge case, not fully solved (2026-07-14): a PnL-milestone-style
  # card ("... is up +$31,111.68 ... since buy") contains the literal
  # substring "buy" from unrelated phrasing and will misclassify as
  # swap_buy here. Bounded impact (at most one redundant Haiku call per
  # occurrence via the volume-trigger path in fomo-scout-cycle.sh), not
  # revisited yet -- same class of accepted imprecision as other
  # documented tradeoffs in this pipeline (e.g. x-list-triage.sh's
  # ticker-frequency tradeoff).
  # "is up ... since buy" PnL-milestone posts contain the literal substring
  # "buy" from unrelated phrasing (not a real trade action) -- checked
  # before the Buy/Sell keyword match below so they route to "unknown"
  # instead of a false swap_buy classification (found live 2026-07-14
  # testing this script: $CASHCAT/$PONS/$meow milestone posts all matched
  # "buy" via "since buy" wording).
  if grep -qi 'is up' <<< "$row" && grep -qi 'since buy' <<< "$row"; then
    type="unknown"
  elif grep -qi 'thesis' <<< "$row"; then
    type="thesis"
  elif grep -qi 'buy' <<< "$row"; then
    type="swap_buy"
  elif grep -qi 'sell' <<< "$row"; then
    type="swap_sell"
  else
    type="unknown"
  fi

  userHandle=$(sed -E 's/(Buy|Sell|Thesis).*//' <<< "$row" | xargs 2>/dev/null || echo "unknown")
  [ -z "$userHandle" ] && userHandle="unknown"

  # Ticker sits between the action+elapsed-time marker (e.g. "Buy4m") and
  # the '$' that opens the dollar amount -- anchoring there (not a generic
  # "word before $" scan) is what keeps this from swallowing the handle and
  # action words too, which the first version of this script did (caught in
  # live testing 2026-07-14: "0xdetweilerBuy1mUP" instead of "UP").
  ticker=$(sed -E 's/.*(Buy|Sell|Thesis)[0-9]+[smhd]([^$]*)\$.*/\2/' <<< "$row" | sed -E 's/^\?//' | xargs 2>/dev/null || echo "")
  # Two row shapes don't match the pattern above at all (aggregated
  # "N traders Buy $X 53m TICKER at ..." rows, where the $ amount comes
  # BEFORE the elapsed time; and the PnL-milestone rows above) -- sed
  # echoes the input unchanged when nothing matches, so a non-match must be
  # detected explicitly (still contains '$', or implausibly long for a
  # ticker) rather than trusted as a real value.
  if [ -z "$ticker" ] || [[ "$ticker" == *'$'* ]] || [ "${#ticker}" -gt 24 ]; then
    ticker="unknown"
  fi

  usd_raw=$(grep -oE '\$[0-9,.]+[KMB]?' <<< "$row" | head -1 | tr -d '$')
  usd_num=$(parse_usd "${usd_raw:-0}")

  # No hardcoded network fallback -- a real href-based row always carries
  # its network from the URL path already; only a hrefless thesis row
  # reaches this default, and defaulting it to "robinhood" would be a
  # fabricated guess. Left null (see fix note in header) rather than assumed.
  network=$(jq -r '.network // ""' <<< "$item")
  ca=$(jq -r '.tokenAddress // ""' <<< "$item")

  entry=$(jq -cn \
    --arg tid "$tid" --arg net "$network" --arg ca "$ca" \
    --arg type "$type" --arg ticker "$ticker" --arg userHandle "$userHandle" \
    --argjson usd "$usd_num" --arg row "$row" --arg ts "$now_ts" \
    --arg dkey "$dedupe_key" \
    '{tradeId: (if $tid == "" then null else $tid end),
      network: (if $net == "" then null else $net end),
      tokenAddress: (if $ca == "" then null else $ca end),
      type: $type, ticker: $ticker,
      comment: (if $type == "thesis" then $row else "" end),
      userHandle: $userHandle, usdAmount: $usd, rawRowText: $row,
      createdAt: $ts, polledAt: $ts, _dedupeKey: $dkey}')
  echo "$entry" >> "$LOG_FILE"
  existing_ids="${existing_ids}"$'\n'"${dedupe_key}"
  added=$((added + 1))
done < <(jq -c '.rows[]' <<< "$RAW")

total=$(wc -l < "$LOG_FILE" | tr -d ' ')
echo "Polled fomo alerts (persistent-session mode): +${added} new, ${total} total unique entries -> ${LOG_FILE}"
