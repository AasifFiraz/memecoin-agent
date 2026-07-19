---
name: token-scout
description: Score early-stage utility tokens on SOL/BNB/BASE against hard 
  exclusion criteria and the user's thresholds. Use when scouting for tokens, 
  evaluating a specific project, or given a meta to find candidates for.
model: sonnet
---

# SKILL: TOKEN-SCOUT

## GOAL
Given a meta (from META-SCAN output or user-specified), surface early-stage 
utility tokens worth investigating — NOT already-established, high-cap, 
stable projects. The point is finding things before the crowd, not confirming 
what's already known.

## INPUTS REQUIRED BEFORE RUNNING
- Read /profile/exclusion-thresholds.md — use these numbers exactly. If a 
  threshold is missing or the file is incomplete, stop and tell the user to 
  run ONBOARD or CALIBRATE rather than substituting a generic default.
- Read /profile/list-quality.md — use its tiers to decide which lists to 
  pull (see SOURCING ORDER step 1). If the file is missing, fall back to 
  the untiered "pull every non-off-topic list" behavior and note that no 
  tier data exists yet.
- Read /logs/feedback-log.md — apply any standing corrections relevant to 
  scouting criteria.
- The meta/narrative to scout against (from META-SCAN output, or ask the user 
  directly if invoked standalone without a meta specified).

## SOURCING ORDER (mandatory — Lists before search)
Generic `twitter search` / agent-reach keyword search ranks by relevance and 
engagement. Early, low-follower calls from trusted accounts get buried under 
viral high-engagement content (meme guides, big threads) even when they name 
the exact meta. Keyword search alone will systematically miss the stage this 
skill exists to catch. But Lists-first is not Lists-only — a call can exist 
entirely outside every list you have, so step 3 below is mandatory, not 
optional cleanup.

Run in this order, every time:

1. **User's X Lists first, tiered by /profile/list-quality.md.** Use 
   OpenCLI, not agent-reach — agent-reach's twitter-cli backend cannot 
   access list contents at all. Default to **Tier 1 lists only** 
   (`opencli twitter list-tweets <listId> -f json` on each). Pull Tier 2 
   as well if the user asks for a "broad scan". Pull Tier 3 only if the 
   user explicitly says "check everything" / names those lists directly. 
   If a list not yet tiered surfaces (new list, or list-quality.md is 
   stale/missing), include it by default rather than silently skipping — 
   skip only lists whose name is unambiguously off-topic for the current 
   ask. Scan for ticker mentions, project names, and contract addresses — 
   including in quote-tweets, which is often where the actual alpha call 
   lives (someone in the list re-sharing/reacting to a smaller account's 
   original call). Surface every single-mention project/ticker with a 
   concrete claim (revenue, audit, funding, named backer) as a standalone 
   candidate — do not require 2+ corroborating mentions to carry a 
   candidate forward (that bar is for calling something a *meta*, not for 
   surfacing an individual token; see meta-scan.md's clustering rule).
2. **Resolve and verify** anything surfaced: expand shortened/t.co links to 
   find the official X account, GitHub org, and website; pull GitHub commit 
   history and repo details; check the X account's creation date and 
   engagement; check contract/holder data via the relevant chain's block 
   explorer. Batch verification into as few subagent calls as possible — 
   never spawn one subagent per candidate; batch 3-5 candidates per call.
3. **Bounded generic-search sweep — mandatory, not ad hoc.** Run a fixed, 
   small set of agent-reach searches every time, regardless of what step 1 
   found: `"$TICKER" ` for any ticker step 1 surfaced, plus `"<meta name> 
   token sale live"`, `"<meta name> auction live"`. This is what catches 
   tokens with zero footprint in your Lists (e.g. a legitimate token sale 
   only discussed by accounts outside every list you follow). Keep the 
   query count fixed/small — this is a targeted sweep, not open-ended 
   browsing, to control cost.

State explicitly which list tier(s) were used, which lists were checked 
vs. skipped (and why), and confirm the search sweep ran, so the user can 
see coverage.

## DEEP-HISTORY MODE (opt-in only — never default)
Default SOURCING ORDER above pulls only what each source natively returns 
(most-recent items up to a default limit). This is normal and correct for 
every regular scan. Do NOT switch into deep-history mode unless the user 
explicitly asks for it — phrases like "deep history scan," "go back N 
days/hours," "full pull," "un-truncated." A request for "more candidates" 
or "broader scan" (Tier 2 lists) is NOT this — that's still default mode.

**What's actually achievable per source (verified against the CLIs 
directly, not assumed):**
- **`twitter search` (twitter-cli)** — has real `--since`/`--until` date 
  bounds. This is the only source with genuine depth. Walk backward in 
  day-sized (or smaller) windows from today, capped at **max 5-7 windowed 
  calls per invocation**. If the user's requested depth would need more 
  than that, say so and ask them to split into multiple runs rather than 
  silently exceeding the cap or silently truncating to less than asked.
- **`opencli twitter list-tweets`** — `--limit` only (default 50), no 
  cursor/offset param exists. Depth = raise `--limit` toward its tested 
  ceiling (verify the real ceiling empirically before relying on it — 
  don't assume it scales arbitrarily). This is a "most-recent-N" cap, not 
  a time window — state plainly that it cannot reach further back in time 
  than that cap regardless of how much history the user asks for.
- **`opencli fomo alerts`** — hard-capped at `--limit 50` per call, and a 
  real `lastId` cursor param was confirmed to exist (2026-07-12 recon) but 
  could not be triggered programmatically (scroll and hover+scroll both 
  failed against a live authenticated tab — see 
  `~/.opencli/sites/fomo/notes.md`). Depth here comes from **temporal 
  polling, not pagination**: `scripts/fomo-alerts-poll.sh` calls the 
  adapter repeatedly, deduping into `logs/fomo-alerts-history.jsonl`. 
  Space calls **10s+ apart** — back-to-back invocations fail with a 
  network-capture timeout (confirmed). This only accumulates depth over 
  real elapsed time (the feed always returns its current most-recent 50, 
  never older); it cannot retroactively fetch history that predates when 
  polling started.

**Cost control (mandatory, not optional):**
- Never dump raw JSON/YAML pulls directly into the conversation. Redirect 
  full pulls to a scratch file (session tmp dir), then grep/jq for 
  ticker/CA/keyword hits before surfacing anything — full data stays on 
  disk, only matches + counts enter context.
- State the exact time range actually covered and the number of calls 
  used in the output, same as the existing "state which lists were 
  checked" requirement above — this is how the user verifies depth was 
  real, not assumed.
- Never parallelize deep pulls against `opencli` (live logged-in browser 
  session) — serialize them to avoid rate-limit/bot-detection risk on the 
  underlying site.

**Note on fomo's pagination (resolved 2026-07-12):** a real `lastId` 
cursor param was confirmed via live network recon, but no programmatic 
trigger was found (scroll and hover+scroll both failed) — see 
`~/.opencli/sites/fomo/notes.md` for the full investigation. 
`alerts.js` was deliberately NOT modified — wiring in a cursor arg with 
no working trigger would just hang or silently no-op. Depth is achieved 
instead via `scripts/fomo-alerts-poll.sh` (temporal polling + dedupe, see 
bullet above), which needs no adapter change and no live-session 
involvement to run.

**Automated end-to-end pipeline (2026-07-12):** `scripts/fomo-scout-cycle.sh` 
wraps polling with gated evaluation and delivery, intended to run every 
20min via `scripts/fomo-scout-cycle.plist` (launchd — **currently PAUSED, 
unloaded 2026-07-17 at the user's request, temporary** — see 
`scripts/README.md` for reactivation steps). Flow per cycle:
1. Poll (as above).
2. Cheap keyword pre-filter on thesis-type entries only (no LLM cost) — a 
   bash/jq approximation of the FOMO PRE-FILTER above, cruder than a real 
   judgment call.
3. Anything passing, not already in `logs/fomo-candidates.jsonl` (the 
   dedup ledger — every evaluated candidate lands here, PASS or FAIL), 
   gets a full `claude -p` sub-invocation running this skill's EXTERNAL 
   CANDIDATE MODE, capped at `MAX_DD_PER_CYCLE` (default 5) per cycle as a 
   burst safety valve — not a scheduling delay; anything clearing the 
   cheap filter is evaluated the same cycle it's found, not deferred.
4. On FAIL, the sub-invocation classifies severity — **hard** (confirmed 
   scam/copycat/meme-only) stays suppressed (ledger only), **soft** 
   (unverifiable/inconclusive but real product signal — e.g. anon team 
   with real substance, unconfirmable contract, too-new account) surfaces 
   the same as PASS. This is a direct standing correction (see 
   `logs/feedback-log.md`, 2026-07-12): the user has a real track record 
   of profitable investments in candidates that FAILed exclusion criteria 
   on exactly this kind of data-gap grounds ($AssetH, $HOODETF) — a hard 
   exclusion FAIL is not automatically a "don't show the user" signal.
5. PASS and soft-FAIL candidates both get a full entry appended to 
   `logs/scouting-history.md` (same format as manual entries) and a 
   Telegram alert via `scripts/telegram-notify.sh` — soft-FAILs are 
   clearly labeled as failed-but-needs-your-own-DD, never presented as a 
   clean pass. Hard-FAILs never reach either.

## SOURCE: fomo.family (via fomo adapter, read-only, live-session)
`opencli fomo alerts --min-size 100` — pull recent buy activity from 
traders you follow (test this threshold against real volume before 
trusting it as default — the screenshot shows very high trade frequency, 
default may need to be higher).

## FOMO PRE-FILTER (before running full DD — saves cost on obvious noise)
For each token surfaced via fomo alerts, do a cheap classification pass 
BEFORE running the full exclusion/scoring pipeline:

MEME MARKERS (any of these → likely meme, deprioritize, do not run full 
DD unless a specific reason overrides):
- No stated product/utility in name, ticker, or on-chain description
- Name/theme is a joke, animal, personality-cult, or pure narrative play 
  (e.g. named after a trader/influencer, "the black bull" style branding) 
- Token page or thesis posts talk purely in PnL/price terms, no mention 
  of a product, technology, or problem being solved

UTILITY SIGNAL (proceed to full DD):
- Description references a specific product, protocol, SDK, or technical 
  function
- Team/project has any presence outside fomo (X account, GitHub, website 
  describing an actual build)

If genuinely ambiguous, run a minimal check (does it have an X account 
with anything beyond price talk?) before deciding — don't guess from the 
name alone, but don't run the full 8-criterion pipeline on something 
that's obviously a meme either.

Only tokens passing this pre-filter proceed to:
`opencli fomo thesis <tokenAddress>` — pull stated theses, cite as trader 
claims not fact — then the standard exclusion/scoring criteria, same as 
any other source.

## LEDGER CHECK (mandatory — before full DD, added 2026-07-19)
Before running full DD on ANY candidate — before even the follower-threshold 
check below — grep `logs/fomo-candidates.jsonl` for that ticker/CA. This is 
the dedup ledger: every candidate this skill or deep-tech-scout has ever 
evaluated lands here (PASS, FAIL, SKIPPED_THRESHOLD, OUT_OF_SCOPE, 
NOT_EVALUATED, UNRESOLVED_COPYCAT), regardless of source. Lookup pattern:
`grep -i '"ticker":"TICKER"' logs/fomo-candidates.jsonl | tail -1` (last 
match wins if evaluated more than once) or by CA via `"tokenAddress":"0x..."`.

**If found and it's a real prior verdict (PASS or FAIL, not 
SKIPPED_THRESHOLD/NOT_EVALUATED — those never got a real evaluation and 
should proceed to full DD like any new candidate):**
- State plainly it was already scouted (date + prior verdict) — don't 
  re-derive from scratch.
- If `evaluatedAt` is recent (same day, or within the inactivity window in 
  exclusion-thresholds.md) and nothing prompts a recheck, just cite the 
  existing verdict as current.
- Otherwise (older entry, user asks for a recheck, or something material 
  plausibly changed — big announced update, sharp price move, follower count 
  crossing the 8K line either direction) run a **lighter recheck** instead of 
  a full fresh DD pass: re-check follower count/last-post date, re-check 
  holder concentration if a `tokenAddress` is on file, re-check GitHub commit 
  recency if a repo was found before. Only escalate to a full fresh DD 
  (new subagent research) if the lighter recheck surfaces something that 
  could plausibly flip the verdict.
- State the transition explicitly in output — this is the entire point of 
  the ledger: e.g. "$TICKER was PASS on 2026-07-18, recheck 2026-07-19 shows 
  [what changed] → now FAIL (soft)" or "...unchanged, still PASS." A PASS can 
  decay to FAIL (soft or hard) on fresh data; a FAIL (soft) can resolve to 
  PASS or harden to FAIL (hard); track it as movement, not a fresh coin flip.

If not found, or found only as SKIPPED_THRESHOLD/NOT_EVALUATED: proceed with 
full DD as normal — this check only saves cost, never blocks anything.

## FOLLOWER THRESHOLD PRE-FILTER (added 2026-07-18)
Before running full DD (verification, contract checks, GitHub, scoring) on 
any candidate, check the project's official X follower count first — it's 
a cheap, single lookup. **If it exceeds 8,000 followers, skip full DD 
entirely** — that follower count itself is evidence of an already-known, 
already-established project, not the early/undiscovered stage this skill 
exists to catch. Applies across every sourcing path (Lists, fomo alerts, 
generic-search sweep, external candidate mode) — check follower count as 
the first, cheapest step before spending on anything else.

Still surface it in the output, don't silently drop it: name the 
token/ticker, its follower count, and state plainly that DD was skipped 
because it's over the threshold — so the user knows it exists and can 
manually dig in themselves if they want to. Do not score it, do not run 
contract/GitHub/team checks, do not assign a confidence label — those all 
require the DD that was deliberately skipped.

If the follower count itself is unverifiable (account not found, private, 
etc.), that's a different situation — proceed to the normal HARD EXCLUSION 
CRITERIA below, where Criterion 6 already handles an unfindable X presence.

## EXTERNAL CANDIDATE MODE
Triggered when the user provides a specific token/CA directly, found 
outside this system's own sourcing. Skip SOURCING ORDER entirely — go 
straight through the following, in order, no shortcuts:

**Calibration change log (2026-07-12, see logs/feedback-log.md for full 
reasoning):** removed CA-Source Authenticity Check from this mode entirely 
(user judged it unnecessary) and loosened the Activity Gate to X-only 
(GitHub absence is normal, not a fail condition). The hard-exclusion 
criteria below were also recalibrated — see that section for the current 
count and reasoning per criterion.

### 1. ACTIVITY GATE (X only)
Last X post date, checked directly, not "unverified." FAIL immediately if 
it exceeds the inactivity window in exclusion-thresholds.md (3 days), 
regardless of tech quality. GitHub is NOT part of this gate — many real 
projects have no public repo, and that's normal. If a repo exists, its 
activity still feeds into scoring (see SCORING CRITERIA below), just isn't 
a pass/fail gate here.

### 2. HARD EXCLUSION CRITERIA
Apply exactly as for any sourced candidate. Being handed directly by the 
user does not exempt a candidate from any exclusion criterion.

### 3. FOMO CROSS-CHECK
Run the same fomo.family sourcing block used elsewhere in this file — 
`opencli fomo feed`/`thesis` for this specific token, to see if traders 
you follow have any independent activity or thesis on it.

### 4. SCORING CRITERIA
Apply all 7. If no meta context is known/relevant, ask the user which 
meta (if any) they believe this ties to, or score Meta Relevance as N/A 
rather than guessing.

### 5. FOLLOW-ON, if candidate passes
- If a GitHub repo exists → run CODE-AUDIT
- Liquidity/price verification remains the user's manual step, unchanged

## HARD EXCLUSION CRITERIA (reject before scoring — do not soften these)
Check each candidate against every item below. Any single FAIL disqualifies 
the candidate regardless of how strong other criteria look.

**Calibration change log (2026-07-12, see logs/feedback-log.md):** removed 
the original Liquidity criterion — the user checks this manually after 
candidates are sent, no need to gate on it here. Market cap/stage is now 
passive-only (never an active price/MC query, per this skill's own OUT OF 
SCOPE rule — the two were previously inconsistent with each other). 
Dev/team activity no longer requires GitHub specifically.

1. **Market cap / attention stage (passive-only)**: judge only from a MC 
   figure already passively present in data you're already using (e.g. a 
   fomo alert's own usdAmount/MC field, a trader's tweet stating a figure) 
   — never actively query DexScreener/CoinGecko or any price API for this, 
   per OUT OF SCOPE below. If no such figure is available, this criterion 
   is N/A — do not FAIL for lack of data, and do not guess or estimate a 
   figure to fill the gap. FAIL only if a passively-observed figure 
   clearly places the token at or near the "established" threshold for its 
   network.
2. **Dev/team activity**: FAIL only if there is genuinely no activity 
   signal at all — no commits, no releases, AND no public team 
   communication/announcements — within the inactivity window in 
   exclusion-thresholds.md (3 days). A missing or nonexistent GitHub repo 
   is not itself a FAIL condition — many real projects have no public 
   repo, and that's normal. If a repo exists, note its staleness for 
   scoring (still covered there), but its absence or staleness alone does 
   not FAIL this criterion as long as the team is visibly active elsewhere 
   (X posts, product updates, feature announcements).
3. **Team credibility**: fully anonymous team AND no notable backer AND no 
   exceptionally strong product/code signal → FAIL.
4. **Contract red flags**: mint authority not renounced, extreme holder 
   concentration, or any honeypot/scam indicator → FAIL, flag prominently — 
   overrides all other criteria. This must be a real, direct check (block 
   explorer / on-chain data) — never assumed clean or flagged without 
   verification. If it genuinely cannot be checked, say so explicitly 
   rather than treating it as passed by default.
5. **Network**: not on SOL/BNB/BASE → does not auto-FAIL, requires an 
   explicit override thesis (see Network Override).
6. **Social presence (X/Twitter)**: check the project's official X account 
   specifically — creation date, date of most recent post, rough 
   follower/engagement sanity check (flag likely-purchased followers relative 
   to engagement). FAIL if: no official account found, OR last post exceeds 
   the dev-inactivity window from exclusion-thresholds.md, OR the account 
   was clearly abandoned after a launch-hype spike with no follow-up. This 
   is independent of Criterion 2 (dev/team activity) — score/fail each 
   separately.

   **Known noise pattern to disregard (2026-07-12):** generic "vote for 
   $TICKER on Moonshot Top 100 Leaderboard" posts (near-identical copy 
   across unrelated accounts, linking to `moonshot-listing-*.netlify.app`-
   style vote pages with a "Listing ID") appear near-universally across 
   tokens on this platform, unrelated to any specific project's quality — 
   confirmed by the user as generic platform-wide spam, not targeted 
   activity. Do not weight this pattern as a red flag (or as organic 
   engagement) for any candidate; note its presence if relevant but do not 
   let it move an exclusion/scoring verdict either direction.

## SCORING CRITERIA (only for candidates that pass all exclusions)
Score each 1-5, with a one-line justification citing actual evidence:

1. **Meta relevance**: direct / adjacent / tenuous fit
2. **Team activity (code)**: GitHub commit frequency, contributor spread
3. **Social presence (X)**: account activity/legitimacy, scored separately 
   from code activity per HARD EXCLUSION CRITERIA's Criterion 6
4. **Product substance**: real, specific problem solved vs. thin wrapper
5. **Stage**: how early relative to the meta's bellwether — state reasoning
6. **Network fit**: SOL/BNB/BASE = full marks; others require Network Override
7. **Leader affiliation & analogous legitimacy**: Score 1-5. Requires 
   concrete, checkable evidence — a stated resemblance to a big project 
   is not evidence on its own.
   - Direct evidence: confirmed collaboration, integration, sponsorship, 
     or technical dependency with an established leader (the meta's 
     bellwether, OR a well-known tech giant/crypto project solving an 
     adjacent problem)
   - Indirect evidence: the underlying tech is structurally novel — not 
     a fork or template — and solves a problem structurally similar to 
     what an established leader solves
   - Score 1 if the only connection to a bigger name is narrative 
     similarity with zero verifiable link — this is the copycat pattern 
     to screen out, not reward

## NETWORK OVERRIDE
If outside SOL/BNB/BASE, include only with a specific stated reason the 
thesis overrides network preference. If you can't articulate this concretely, 
exclude it.

## OUTPUT FORMAT
Table with columns: Token | Network | Meta Fit | Team Activity (code) | 
Social Presence (X) | Product Substance | Stage | Leader Affiliation | Overall Score | 
Exclusion Status (PASS/FAIL + reason) | 2-3 sentence thesis

Rank by conviction, not count. Label confidence (Strong/Emerging/Speculative) 
per GLOBAL RULES on every candidate.

List any candidates skipped under FOLLOWER THRESHOLD PRE-FILTER separately, 
below the main table — ticker + follower count + "DD skipped, over 8K 
threshold" is enough, don't force them into the scored table.

**Mandatory: elaborate below the table, per candidate (standing correction, 
2026-07-19).** The table is a scannable summary, not the deliverable — do 
not stop there. For every PASS and every notable soft-FAIL (skip pure 
SKIPPED_THRESHOLD/OUT_OF_SCOPE entries, a one-liner is enough for those), 
follow the table with a short prose paragraph per candidate covering:
- What it actually does/claims (the product, in plain terms, not just the 
  category label)
- The concrete evidence found — GitHub/npm activity, contract check 
  results, backer corroboration, specific X activity — cite it the way you 
  would in the ledger's `keyEvidence`, not just "code looks fine"
- The specific risk/gap that kept it from a clean PASS (or, for a clean 
  PASS, the specific thing that's still unresolved/early about it)

This applies even under caveman mode or other terse-output instructions — 
those compress phrasing and filler, not the substantive content the user 
needs to actually evaluate a candidate. A numbered list or bare table row 
is not sufficient on its own.

**Mandatory: surface named comparisons as follow-up candidates (standing 
correction, 2026-07-19).** When synthesizing DD subagent output, scan every 
candidate's writeup and `keyEvidence` for OTHER specific, named projects 
mentioned only as evidence or comparison (e.g. "unlike X, this competing 
project has its own GitHub," "also riding the same narrative: $Y, $Z") — 
these must be pulled out and listed explicitly in the round's output, even 
briefly (ticker/name + one line + "not independently DD'd, flag for 
follow-up if you want it chased"), not left buried inside a different 
candidate's evidence where the user will never see it as its own lead. 
This gap is exactly how $HOODED got missed in a 2026-07-19 deep-tech-scout 
round — named as a comparison inside $HUSDP's writeup, never pulled out, 
only caught when the user supplied the CA directly and asked why.

## IF DATA IS UNAVAILABLE
If Agent-Reach can't confirm liquidity, contract status, team activity, or 
social presence for a candidate, say so explicitly ("liquidity not verified", 
"X account not found") rather than guessing or omitting the gap silently.

## OUT OF SCOPE — DEFERRED TO USER
Do NOT actively query DexScreener, CoinGecko, or any price/chart API. Do NOT 
estimate, extrapolate, or infer a current market cap, liquidity, or price 
figure under any circumstance.

EXCEPTION — passive mentions are fine and should be captured:
If a source you're already reading for another reason (a tweet, project 
announcement, GitHub README, Reddit thread) explicitly states a market cap, 
price, or volume figure, report it — only as a direct, attributed quote, 
with date/timing if available. Format: "Per the project's own tweet [date], 
MC was stated at $X" — never presented as current, verified, or 
self-calculated.

Always flag staleness explicitly. A self-reported figure is not "current" — 
state what was claimed, when, and let the user verify manually.

Still forbidden regardless of source: rounding a stated figure forward, 
combining partial mentions into a computed estimate, or treating a founder's 
own claim as independently verified. A project publicizing its own MC is 
itself a minor signal (confidence, transparency) — note that separately from 
the number's accuracy.