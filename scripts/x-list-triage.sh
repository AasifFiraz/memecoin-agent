#!/usr/bin/env bash
# Triages raw `opencli twitter list-tweets -f json` pulls for token-scout's
# DEEP-HISTORY MODE, so ticker discovery doesn't rely on me manually
# grep-and-eyeball-judging tickers inside the conversation.
#
# Real failure this fixes (2026-07-13): a deep-history scan at --limit 2000
# surfaced 202 unique tickers. Manually reviewing them meant grepping each
# one and reading whichever tweet the grep happened to match first, then
# subjectively deciding "does this sound interesting enough to check the
# account." Two real tokens ($APIMART, $QUIVER) got wrongly screened out —
# their product descriptions were in their OWN ACCOUNT BIOS, not in the
# specific tweet grep matched first, and I never got that far because
# "sounds interesting" isn't a consistent rule. Separately, sorting tickers
# by mention *frequency* and reviewing only the top N (what I did first)
# actively selects against the goal — an early, real project gets 1-2
# mentions by definition; a hyped meme gets dozens. Both mistakes are fixed
# here by moving triage out of the conversation into a deterministic,
# zero-token-cost pass: aggregate ALL mentions per ticker (not first-match),
# apply a keyword utility-signal filter to every unique ticker (not a
# frequency-sorted top-N cut), and only the survivors ever enter Claude's
# context.
#
# Known accepted tradeoff, not silently hidden: a ticker whose ONLY mentions
# in the pulled window are pure hype/PnL text with zero utility-adjacent
# keyword will still get filtered out here before an account-check could
# have caught it (like $APIMART/$QUIVER did) — some cap on the automated
# pass is unavoidable or every one of 200+ tickers needs a manual account
# lookup every scan, which doesn't scale either. This narrows the miss
# surface, it doesn't close it to zero.
set -euo pipefail

usage() {
  echo "Usage: $0 <output_dir> <list1.json> [list2.json ...]" >&2
  exit 1
}

[ "$#" -ge 2 ] || usage

OUT_DIR="$1"; shift
mkdir -p "$OUT_DIR"

# Dedup ledger persists ACROSS scans (not just this run) — checked before
# the utility-keyword pass. Real, compounding savings the more scans get
# run on the same meta: CASHCAT/HOODRAT/JUGGERNAUT/WISHBONE etc. got
# manually re-triaged three separate times in one session before this
# existed. Deliberately NOT pre-seeded from memory of today's earlier
# manual judgments — those judgments are exactly what's being fixed here
# (that's how $APIMART/$QUIVER got wrongly screened), so backfilling them
# in would bake possibly-wrong priors into a "permanent" record. Starts
# empty, builds authoritatively from this point forward using the fixed
# process below.
DISMISSED_LEDGER="${DISMISSED_LEDGER:-logs/scouted-tickers-dismissed.jsonl}"
touch "$DISMISSED_LEDGER"

TICKER_RE='\$[A-Za-z][A-Za-z0-9_]{1,15}'

# 1. Extract (ticker, text) pairs for every $TICKER mention across all
#    input files combined, one pair per ticker-per-tweet (a tweet
#    mentioning 3 tickers contributes 3 pairs, correctly attributing its
#    text to each).
RAW_PAIRS="$OUT_DIR/raw_pairs.jsonl"
: > "$RAW_PAIRS"
for f in "$@"; do
  jq -r 'map(select(.text != null)) | .[].text' "$f" 2>/dev/null | while IFS= read -r line; do
    # `|| true` is load-bearing, not decorative: most tweets mention zero
    # tickers, so grep's normal "no match" exit (1) is the common case here
    # — under `set -o pipefail` that would otherwise kill the whole script
    # on the very first ticker-less line (confirmed via bash -x trace).
    tickers=$(printf '%s' "$line" | grep -oE "$TICKER_RE" | sed 's/^\$//' | tr '[:upper:]' '[:lower:]' | sort -u) || true
    for t in $tickers; do
      jq -cn --arg t "$t" --arg txt "$line" '{ticker: $t, text: $txt}'
    done
  done >> "$RAW_PAIRS"
done

# 2. Aggregate: group by ticker, collect ALL of that ticker's mention texts
#    (deduped) — not just the first one a grep would have hit.
AGG="$OUT_DIR/ticker_aggregated.jsonl"
jq -s 'group_by(.ticker) | map({ticker: .[0].ticker, mentions: length, texts: ([.[].text] | unique)})' "$RAW_PAIRS" \
  | jq -c '.[]' > "$AGG"

total=$(wc -l < "$AGG" | tr -d ' ')

# 3. Known-generic majors (real tokens, but not what this scan is for —
#    they show up constantly in comparison/context, not as RH-meta
#    candidates) — excluded before the keyword pass, cheapest filter first.
GENERIC_MAJORS_RE='^(shib|doge|bonk|eth|sol|btc|usdc|usdt|aave|uni|arb|wif|toshi|zec|pepe|bome|wen|floki|meme)$'

# 4. Utility-signal keyword filter — same judgment call already used
#    manually per SKILL.md's FOMO PRE-FILTER (does this reference a
#    specific product/protocol/mechanism, vs. pure PnL/price talk),
#    applied here as a deterministic first pass across ALL of a ticker's
#    aggregated mentions, not the first one found.
UTILITY_RE='protocol|marketplace|infrastructure|platform|\bapi\b|agent|\bskill\b|\bsdk\b|dashboard|testnet|mainnet|integration|github\.com|whitepaper|litepaper|\.xyz|\.app|\.fun|\.bot|\.io|autonomous|automate|treasury|staking|liquidity|omnichain|bridge|oracle|governance'

SURVIVORS="$OUT_DIR/survivors.jsonl"
: > "$SURVIVORS"
SCREENED="$OUT_DIR/screened_out.jsonl"
: > "$SCREENED"

dismissed_lc=$(jq -r '.ticker' "$DISMISSED_LEDGER" 2>/dev/null | tr '[:upper:]' '[:lower:]' | sort -u)

# Tier-1-failed, low-mention tickers are held here for Tier 2, not logged
# to the dismissed ledger immediately — a mentions<=2 ticker failing the
# keyword filter on TEXT alone is exactly the $APIMART/$QUIVER shape (real
# product description lived in the account bio, never in the list text
# itself), so it deserves one more cheap check before being called noise.
# A ticker with >2 mentions and zero keyword hit across all of them is a
# much more confident dismissal — goes straight to the ledger, no Tier 2.
TIER2_CANDIDATES="$OUT_DIR/tier2_candidates.jsonl"
: > "$TIER2_CANDIDATES"

while IFS= read -r bundle; do
  ticker=$(jq -r '.ticker' <<< "$bundle")

  if [ -n "$dismissed_lc" ] && printf '%s\n' "$dismissed_lc" | grep -qxF "$ticker"; then
    continue
  fi
  if printf '%s' "$ticker" | grep -qE "$GENERIC_MAJORS_RE"; then
    continue
  fi

  combined_text=$(jq -r '.texts | join(" ||| ")' <<< "$bundle")
  mention_count=$(jq -r '.mentions' <<< "$bundle")
  if printf '%s' "$combined_text" | grep -qiE "$UTILITY_RE"; then
    echo "$bundle" >> "$SURVIVORS"
  elif [ "$mention_count" -le 2 ]; then
    echo "$bundle" >> "$TIER2_CANDIDATES"
  else
    echo "$bundle" >> "$SCREENED"
    jq -cn --arg t "$ticker" --arg ts "$(date -u +%FT%TZ)" \
      --arg r "keyword-filter: no utility-signal keyword across ${mention_count} aggregated mention(s)" \
      '{ticker: $t, dismissedAt: $ts, reason: $r}' >> "$DISMISSED_LEDGER"
  fi
done < "$AGG"

# --- Tier 2: bounded live account-check for low-mention keyword-filter
#     failures. Two calls per candidate (search to find a real account,
#     then a profile lookup for its bio — search results don't include
#     bio, confirmed empirically before writing this), capped hard so a
#     list with hundreds of one-off tickers can't turn into hundreds of
#     live network calls. TIER2_MAX default chosen the same way
#     MAX_DD_PER_CYCLE was in fomo-scout-cycle.sh — a burst safety valve,
#     not a scheduling delay. Anything beyond the cap is left UNLOGGED
#     (not written to the dismissed ledger as if checked) so a future scan
#     picks it up fresh rather than wrongly treating "never got to it" as
#     "confirmed noise."
TIER2_MAX="${TIER2_MAX:-25}"
tier2_total=$(wc -l < "$TIER2_CANDIDATES" | tr -d ' ')
tier2_checked=0
tier2_recovered=0

if [ "$tier2_total" -gt 0 ]; then
  head -n "$TIER2_MAX" "$TIER2_CANDIDATES" | while IFS= read -r bundle; do
    ticker=$(jq -r '.ticker' <<< "$bundle")

    # Best-effort account resolution. Real bug caught in testing: taking the
    # FIRST screenName in search results picked up whichever trader happened
    # to tweet about the ticker (e.g. @jeettowhale for $apimart), not the
    # project's own account (@TryAPIMart) — search results are ranked by
    # engagement/relevance, not "is this the project." Fixed by collecting
    # ALL distinct screenNames from the results and preferring one that
    # contains the ticker as a substring — true for every real find this
    # session except one (Rubicullus for $RHM has no ticker-name overlap at
    # all), so this is a real improvement, not a full fix. Falls back to
    # the first screenName if no substring match exists, same as before.
    # `|| true` guards: same set -o pipefail trap as the ticker-extraction
    # fix above — grep finding zero matches (no account exists / no bio
    # line found) is an expected, common outcome here, not a script error.
    all_handles=$( (twitter search "\$${ticker}" -n 5 2>/dev/null | grep 'screenName:' | sed -E 's/.*screenName: *//' | tr -d "'\"" | sort -u) || true )
    handle=$(printf '%s\n' "$all_handles" | grep -i "$ticker" | head -n1 || true)
    if [ -z "$handle" ]; then
      handle=$(printf '%s\n' "$all_handles" | head -n1)
    fi

    if [ -z "$handle" ]; then
      echo "$bundle" >> "$SCREENED"
      jq -cn --arg t "$ticker" --arg ts "$(date -u +%FT%TZ)" \
        --arg r "tier2: no account found via search" \
        '{ticker: $t, dismissedAt: $ts, reason: $r}' >> "$DISMISSED_LEDGER"
      continue
    fi

    bio=$( (twitter user "$handle" 2>/dev/null | grep -A3 '^  bio:' | tr '\n' ' ') || true )
    if [ -n "$bio" ] && printf '%s' "$bio" | grep -qiE "$UTILITY_RE"; then
      jq -cn --arg t "$ticker" --arg h "$handle" --arg b "$bio" \
        '{ticker: $t, mentions: 1, texts: ["[tier2, via @" + $h + " bio]: " + $b], tier2: true}' >> "$SURVIVORS"
    else
      echo "$bundle" >> "$SCREENED"
      jq -cn --arg t "$ticker" --arg h "$handle" --arg ts "$(date -u +%FT%TZ)" \
        --arg r "tier2: checked @${handle}'s bio, no utility-signal keyword" \
        '{ticker: $t, dismissedAt: $ts, reason: $r}' >> "$DISMISSED_LEDGER"
    fi
  done
fi

survivor_count=$(wc -l < "$SURVIVORS" | tr -d ' ')
screened_count=$(wc -l < "$SCREENED" | tr -d ' ')
tier2_deferred=$(( tier2_total > TIER2_MAX ? tier2_total - TIER2_MAX : 0 ))

echo "Triage complete: ${total} unique tickers -> ${survivor_count} survivors, ${screened_count} screened out (logged to ${DISMISSED_LEDGER})"
echo "Tier 2: ${tier2_total} low-mention candidates queued, checked up to ${TIER2_MAX}, ${tier2_deferred} deferred to a future scan (not logged as dismissed)"
echo "Survivors: ${SURVIVORS}"
