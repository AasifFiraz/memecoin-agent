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
   (`opencli twitter list-tweets <listId> -f json --limit 200` on each — 
   default pull limit raised 2026-07-20 from OpenCLI's own 50 default to 
   200; see PULL LIMIT & COVERAGE CHECK below for why and how to verify 
   it's enough). Pull Tier 2 as well if the user asks for a "broad scan". 
   Pull Tier 3 only if the user explicitly says "check everything" / 
   names those lists directly. If a list not yet tiered surfaces (new 
   list, or list-quality.md is stale/missing), include it by default 
   rather than silently skipping — skip only lists whose name is 
   unambiguously off-topic for the current ask. Scan for ticker mentions, 
   project names, and contract addresses — including in quote-tweets, 
   which is often where the actual alpha call lives (someone in the list 
   re-sharing/reacting to a smaller account's original call). Surface 
   every single-mention project/ticker with a concrete claim (revenue, 
   audit, funding, named backer) as a standalone candidate — do not 
   require 2+ corroborating mentions to carry a candidate forward (that 
   bar is for calling something a *meta*, not for surfacing an individual 
   token; see meta-scan.md's clustering rule).

   **PULL LIMIT & COVERAGE CHECK (added 2026-07-20).** 200 is a default, 
   not a fixed number to trust blindly — list posting frequency varies a 
   lot, so the same limit can mean 4 days of coverage on a quiet list and 
   under a day on a busy one (confirmed empirically: a high-frequency list 
   cleared only ~22h at limit 200, needed 350 to clear 24h). After each 
   pull, check the actual span (newest tweet timestamp minus oldest) — if 
   it falls short of a 24h floor (or whatever floor the user specified), 
   bump that list's limit and re-pull rather than accepting short 
   coverage silently. Don't guess a single number for every list; check 
   and adjust per-list. This is disk-side cost (raw pulls go to a scratch 
   file per the cost-control rule below, never dumped into the 
   conversation), not conversation-token cost, and downstream DD spend is 
   separately gated by the CANDIDATE PREVIEW checkpoint — so a bigger pull 
   here doesn't automatically mean a bigger DD bill. The real ceiling to 
   watch is OpenCLI's live-session rate-limit/bot-detection risk, not 
   cost: 350 has been used successfully, nothing higher has been tested 
   yet — don't silently escalate past what's actually been verified to 
   work without watching for slowdowns/errors first.
2. **Resolve and verify** anything surfaced: expand shortened/t.co links to 
   find the official X account, GitHub org, and website; pull GitHub commit 
   history and repo details; check the X account's creation date and 
   engagement; check contract/holder data via the relevant chain's block 
   explorer. Batch verification into as few subagent calls as possible — 
   never spawn one subagent per candidate; batch 3-5 candidates per call.

   **Commit authorship (added 2026-07-26):** when checking GitHub, note WHO 
   authored the commits, not just recency/count. A repo whose commits are 
   attributed to an AI coding agent (e.g. "Replit Agent", "Copilot 
   Workspace") rather than a named human is a distinct, real signal — fast, 
   AI-scaffolded, likely single-operator — worth stating explicitly, 
   separate from "no GitHub" or "stale GitHub" (confirmed on USDAX's 
   `interface` repo: 69 of 69 commits authored by "Replit Agent" in a 
   13-hour window).

   **Verify specific X-claimed GitHub stats (added 2026-07-26):** if an X 
   post makes a checkable claim about a project's GitHub (contributor 
   count, stars, commit volume — e.g. "GitHub has 3 contributors, 2 with 
   1k+ contributions"), check it against the actual repo/org data before 
   repeating it. Don't take specific numeric claims at face value just 
   because they sound corroborating — one such claim about USDAX didn't 
   match the real contributor count (claimed 3, actual 1).
3. **Bounded generic-search sweep — mandatory, not ad hoc.** Run a fixed, 
   small set of agent-reach searches every time, regardless of what step 1 
   found: `"$TICKER" ` for any ticker step 1 surfaced, plus `"<meta name> 
   token sale live"`, `"<meta name> auction live"`. This is what catches 
   tokens with zero footprint in your Lists (e.g. a legitimate token sale 
   only discussed by accounts outside every list you follow). Keep the 
   query count fixed/small — this is a targeted sweep, not open-ended 
   browsing, to control cost. Since this step's queries are seeded by 
   tickers step 1 surfaced, it runs against whatever the running candidate 
   set looks like at the point it fires — see INCREMENTAL REPORTING below, 
   this isn't a frozen final list.

**INCREMENTAL REPORTING (added 2026-07-20).** List pulls stay serial (the 
existing OpenCLI rate-limit/bot-detection rule doesn't change), but don't 
buffer everything silently until all lists are done. After each list (or 
small batch of 2-3) is pulled and scanned, report the newly-found 
candidates immediately — same CANDIDATE PREVIEW table format below, just 
delivered progressively instead of once at the end. This lets the user 
start reviewing/picking while the rest of the sweep is still running; the 
harness supports mid-turn replies, so a "DD $X" answer can land before 
sourcing finishes and should be acted on rather than held until the round 
completes. Total sourcing time doesn't shrink (still serial) — this is 
about cutting latency to the first useful candidate, not overall speed.

Dedup rule for candidates that reappear across lists: if a ticker already 
reported gets a new mention in a later list, don't re-list it as a 
duplicate row — post a short update instead ("$TICKER — CA now found: 
0x...", "$TICKER — now Nth mention, also seen in <list>"). Only genuinely 
new tickers get a new row.

Once all lists + the bounded search sweep (step 3) finish, close with one 
consolidated recap table merging everything reported incrementally — a 
single clean reference, not just a scroll of fragments to reconstruct.

State explicitly which list tier(s) were used, which lists were checked 
vs. skipped (and why), and confirm the search sweep ran, so the user can 
see coverage.

**PARALLEL SYNTHESIS (added 2026-07-26).** The list pulls themselves stay 
serial (rate-limit/bot-detection rule above, unchanged) — but once a batch 
of raw pulls is on disk, extracting/deduping candidates from them is pure 
text analysis with no live-session risk, and doesn't need to happen 
serially in the main thread. Default to splitting that extraction work 
across parallel background agents (batch 3-4 pulled lists per agent) 
rather than working through them one at a time yourself. This is the 
standard speedup technique for a multi-list round, not something to wait 
for the user to request — confirmed effective on the 2026-07-26 
Robinhood-meta round (11 lists split 4/4/3 across 3 agents). Don't bother 
parallelizing a small round (a couple of lists) — the dispatch overhead 
isn't worth it below roughly 6 lists.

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

<!-- COST: pause status was duplicated here and in always-loaded CLAUDE.md 
(with conflicting dates); CLAUDE.md is the authority — pointer only. 
Pagination-investigation note deleted: full duplicate of the fomo alerts 
bullet above, which already points to ~/.opencli/sites/fomo/notes.md. -->
**Automated end-to-end pipeline:** `scripts/fomo-scout-cycle.sh` wraps 
polling with gated evaluation and delivery, every 20min via launchd — 
pause/resume state is governed by CLAUDE.md's FOMO PIPELINE SCHEDULE 
section; reactivation steps in `scripts/README.md`. Flow per cycle:
1. Poll (as above), then a cheap bash/jq keyword pre-filter on thesis-type 
   entries only (no LLM cost — a cruder approximation of the FOMO 
   PRE-FILTER above).
2. Anything passing, not already in `logs/fomo-candidates.jsonl` (the 
   dedup ledger — every evaluated candidate lands here, PASS or FAIL), 
   gets a full `claude -p` sub-invocation running this skill's EXTERNAL 
   CANDIDATE MODE, capped at `MAX_DD_PER_CYCLE` (default 5) per cycle as a 
   burst safety valve — not a scheduling delay; anything clearing the 
   cheap filter is evaluated the same cycle it's found, not deferred.
3. On FAIL, the sub-invocation classifies severity — **hard** (confirmed 
   scam/copycat/meme-only) stays suppressed (ledger only), **soft** 
   (unverifiable/inconclusive but real product signal — e.g. anon team 
   with real substance, unconfirmable contract, too-new account) surfaces 
   the same as PASS. Standing correction (`logs/feedback-log.md`, 
   2026-07-12): the user has profitably invested in candidates that FAILed 
   exclusion criteria on exactly this kind of data-gap grounds ($AssetH, 
   $HOODETF) — a hard exclusion FAIL is not automatically a "don't show 
   the user" signal.
4. PASS and soft-FAIL candidates both get a full entry appended to 
   `logs/scouting-history.md` (same format as manual entries) and a 
   Telegram alert via `scripts/telegram-notify.sh` — soft-FAILs are 
   clearly labeled as failed-but-needs-your-own-DD, never presented as a 
   clean pass. Hard-FAILs never reach either.

## SOURCE: fomo.family (via fomo adapter, read-only, live-session)
`opencli fomo alerts --min-size 100` — pull recent buy activity from 
traders you follow (threshold untested against real volume — observed 
trade frequency is very high, so the default may need to be raised).

## FOMO PRE-FILTER (loosened 2026-07-20 — see reasoning below)
For each token surfaced via fomo alerts, do a cheap classification pass. 
What this pass gates now depends on which surface is running it:

- **Manual/interactive runs (token-scout, deep-tech-scout invoked in a 
  session):** the CANDIDATE PREVIEW checkpoint above already stops before 
  any expensive work happens. That means this pre-filter's job here is 
  NOT "decide what the user gets to see" anymore — it's just a cheap sort 
  for the preview table. A candidate hitting MEME MARKERS below still 
  belongs in the CANDIDATE PREVIEW list (with the marker noted as context, 
  e.g. "pure PnL talk, no stated product"), not silently dropped before 
  the user ever sees it. Only skip listing something if it has genuinely 
  zero signal to show at all (no ticker, no CA, no text — pure noise, 
  nothing to even put in a row).
- **The automated `fomo-scout-cycle.sh` pipeline (no human checkpoint 
  possible, runs unattended every 15min):** this is the one place a wrong 
  "no" verdict here means a candidate is silently lost for good, with 
  nobody to catch it. Bias the classification toward "yes" (utility 
  signal) on genuinely ambiguous/borderline cases — a false positive here 
  costs one extra Sonnet full-DD call (which itself still has hard-
  exclusion criteria and scoring to catch it if it's actually weak); a 
  false negative here means a real candidate never gets found at all. 
  Reserve "no" for cases that clearly and only match MEME MARKERS with 
  nothing pulling the other way, not for "unclear, could go either way."

MEME MARKERS (context, not an automatic drop — see above for what each 
surface does with this):
- No stated product/utility in name, ticker, or on-chain description
- Name/theme is a joke, animal, personality-cult, or pure narrative play 
  (e.g. named after a trader/influencer, "the black bull" style branding) 
- Token page or thesis posts talk purely in PnL/price terms, no mention 
  of a product, technology, or problem being solved

UTILITY SIGNAL (clears cleanly either way):
- Description references a specific product, protocol, SDK, or technical 
  function
- Team/project has any presence outside fomo (X account, GitHub, website 
  describing an actual build)

If genuinely ambiguous, run a minimal check (does it have an X account 
with anything beyond price talk?) before deciding — don't guess from the 
name alone.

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

## CANDIDATE PREVIEW — STOP BEFORE FULL DD (added 2026-07-20)
**Applies only to discovery-mode sourcing** (SOURCING ORDER's Lists/fomo-
alerts/generic-search sweep surfacing multiple new candidates). Does NOT 
apply to EXTERNAL CANDIDATE MODE below — the user already picked that 
candidate by naming it directly, there's nothing to filter. Does NOT apply 
to `scripts/fomo-scout-cycle.sh`'s automated pipeline — it runs unattended 
on a schedule with nobody there to answer a prompt; its cost control is the 
FOMO PRE-FILTER above, not this checkpoint.

Delivered per INCREMENTAL REPORTING above, not batched to the end: each 
candidate gets ledger dedup (LEDGER CHECK) and the FOLLOWER THRESHOLD 
PRE-FILTER applied the moment it surfaces — both cheap, no GitHub/
contract/fomo-cross-check/subagent work yet — and joins the running 
preview table immediately. **No GitHub checks, contract checks, fomo 
cross-checks, HARD EXCLUSION CRITERIA, SCORING CRITERIA, or subagent 
dispatch runs on anything until the user explicitly names it** — that 
part of the gate is unchanged, only the *timing* of when candidates get 
shown changed (progressive, not one final dump).

Table format, one row per new (non-ledgered, under-threshold) candidate:

| Ticker | CA (or "not found") | What surfaced it | X snapshot |
|---|---|---|---|
| $EXAMPLE | 0x... / "not found" | one line — the claim/mechanism from the source tweet, attributed | followers/verified/created-date, or "not found" |

If a candidate has nothing findable beyond the ticker itself, still include 
it (per user instruction: "if you dont have any information sharing only 
the token is enough") — don't silently drop it for being thin, that's 
exactly the kind of filtering this checkpoint exists to hand back to the 
user rather than pre-judge automatically. The X snapshot reuses whatever 
the follower-threshold lookup already returned — no new cost added.

A "which of these do you want full DD on?" answer can arrive at any point, 
mid-sourcing or after the final recap — act on it as soon as it lands 
rather than waiting for the round to fully finish first. Plain-text reply 
expected, not a multi-select tool (a candidate list commonly runs 6-10+ 
long, past what a capped-option picker can hold). Once named, run full DD 
(HARD EXCLUSION CRITERIA through SCORING CRITERIA, batched subagent 
dispatch per the existing batching rule) only on those tickers — sourcing 
for the rest of the round can continue in parallel with that DD if still 
in progress.

## EXTERNAL CANDIDATE MODE
Triggered when the user provides a specific token/CA directly, found 
outside this system's own sourcing. Skip SOURCING ORDER entirely — go 
straight through the following, in order, no shortcuts:

Calibration 2026-07-12 (reasoning in logs/feedback-log.md): CA-Source 
Authenticity Check removed from this mode; Activity Gate is X-only.

**PARALLEL DD (added 2026-07-26, default, not on-request).** Steps 1-3 
(Activity Gate, Hard Exclusion, Fomo Cross-Check) are cheap/sequential and 
stay in the main thread. Once past those, default to splitting the 
remaining research into concurrent background agents rather than working 
through them serially:
- **Agent A — contract/security check**: block explorer read (mint/owner/
  blacklist/pause, holder concentration, honeypot indicators).
- **Agent B — team/X-activity/GitHub check**: X account history, doxx/
  backer search, GitHub repo + commit-authorship check, independent X 
  discussion search.
- **Agent C — DEX data + fomo cross-check**: see step 3d below, plus 
  `opencli fomo thesis`/`alerts` for this token.

Run the PRODUCT-FUNCTIONALITY CHECK (3b/3c) yourself in the main thread in 
parallel with those three — it's a stateful chrome-devtools browser 
session, keep it single-session. Synthesize all four streams together 
into one verdict once they land. This is the default procedure for every 
external-candidate DD now, not something to invoke only when asked to 
speed things up.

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

### 3b. PRODUCT-FUNCTIONALITY CHECK (mandatory, added 2026-07-20)
GitHub commits existing and a marketing site rendering are NOT evidence the 
live product actually works for a real user — those are separate layers 
(code exists / UI renders / authenticated backend actually works) and must 
be checked separately, every time, not just when the user separately raises 
it. This check has two parts — reactive (3b-i) and proactive (3b-ii, Phase 
1) — run both, every candidate, every time. Neither substitutes for the 
other: reactive catches what someone else already found; proactive catches 
a brand-new project nobody's tried yet.

**RUNTIME SAFETY BOUNDARY (applies to every part of this check, all 
phases):** never click, tap, or trigger any Buy/Sell/Deposit/Withdraw/Swap 
element on ANY project's dApp, under any circumstance, even indirectly 
through a navigation sequence — this generalizes CLAUDE.md's existing 
fomo.family-specific HARD RULE to every live-session product check this 
skill runs. Read-only interaction only. If a UI change makes click targets 
ambiguous, stop and report rather than guessing. Never handle a private key, 
never sign a real transaction, never move real funds, for any phase below.

**3b-i. Reactive — X complaint search.** Search X directly for first-person 
user complaints about the live product/app/API not working — e.g. 
`"<project>" doesn't work`, `"<project>" broken`, `"<site/app name>" 
error`, `"<project>" down`. If found, quote and timestamp them the same way 
any other evidence is cited, and check whether the project's own account 
has acknowledged an incident around the same window (a vague "we're aware 
of some issues" post from the team right after a specific user complaint is 
corroboration, not coincidence — trace the timeline). Absence of complaints 
found is not proof the product works — state it as "no complaints found" 
not "product confirmed functional."

**3b-ii. Proactive — live check, Phase 1 (mandatory, every candidate, near-
zero cost).** Do not rely only on someone else having tried it first:
- curl/fetch the project's own public API endpoints (found via JS-bundle 
  inspection — same technique used to find contract addresses/team info 
  elsewhere in this skill) for a 200 vs 4xx/5xx/timeout response. No auth, 
  no wallet, no interaction required.
- Use the chrome-devtools MCP tools (`navigate_page`, then 
  `list_console_messages` + `list_network_requests`) to actually load the 
  site and capture real console errors and failed network requests on 
  page load. This is meaningfully different from WebFetch — WebFetch 
  converts static HTML to text via a small model and never executes JS or 
  fires real network calls, so it cannot catch a broken authenticated 
  backend or a JS runtime error; chrome-devtools can, because it's a real 
  browser session.
- Report findings the same way as any other evidence: what loaded, what 
  errored, what's unconfirmed. A clean page load with no console/network 
  errors is real (if limited) positive evidence — say so — not just an 
  absence-of-bad-news non-finding.
- **Chain-ID cross-check (added 2026-07-26).** If the live site/app exposes 
  its own chain-config data (a `/config`-style endpoint, wallet-connect 
  network metadata, whatever the network tab already surfaced above), 
  compare the chainId it reports against the network the candidate is 
  supposed to be on. Mainnet/testnet confusion is a real, recurring trap — 
  Robinhood Chain specifically has both a mainnet (4663) and a similarly-
  branded testnet (46630) — and a token's own live API can report one while 
  its contract lives on the other (confirmed on $APX: token verified on 
  mainnet Blockscout, but the site's `/api/config` endpoint reported 
  chainId 46630/testnet). Flag any mismatch explicitly, don't average it 
  away into a vague "seems fine."
- **Audit/security-disclosure page (added 2026-07-26).** If the project's 
  site links a security or audit-status page, open and read it — report 
  what it actually says (external audit done/pending/none, which contracts 
  are in scope, any self-disclosed limitations) rather than just noting 
  the link exists. An honest "no external audit yet, here's our plan" 
  disclosure is itself a trust signal worth citing, same as a real one 
  would be.

### 3c. PRODUCT-FUNCTIONALITY CHECK — Phase 2 (PASS candidates only, before 
finalizing verdict)
Only run this for a candidate that has cleared every HARD EXCLUSION 
CRITERION and would otherwise be scored PASS — don't spend this on 
candidates that will FAIL on other grounds regardless. Using the same 
chrome-devtools session as 3b-ii:
- Click through to "Connect Wallet" / equivalent entry points to confirm 
  the flow actually reaches a real wallet-connect modal or prompt — stop 
  there. Do not complete a connection, do not sign anything.
- Hit any documented public read-only endpoint (stats/health/status route) 
  if the project's docs/site mention one.
- If this surfaces a functional gap (dead button, endpoint that never 
  resolves, connect flow that errors out), treat it with the same weight 
  as the 3b-ii findings — it can move a PASS to FAIL even after every other 
  criterion cleared, since a product that doesn't functionally work is a 
  real-world blocker regardless of how clean the contract/team/code checks 
  came back.

### 3d. DEX DATA CHECK (mandatory for EXTERNAL CANDIDATE MODE, added 
2026-07-26 — overrides OUT OF SCOPE's default ban for this mode only)
Unlike discovery-mode/CANDIDATE PREVIEW (where active DEX querying stays 
banned — see OUT OF SCOPE below, that ban is about not burning calls on 
dozens of unfiltered preview candidates), a named external candidate 
already cleared the user's own filter by being asked about directly. 
Actively query DexScreener (`https://api.dexscreener.com/latest/dex/
tokens/<CA>`) and, if empty, GeckoTerminal, for: current price, liquidity 
(USD), 24h volume, market cap/FDV, pair address(es) and which DEX, and 
pair-creation timestamp (gives token age). Report exact returned figures 
only — "no dex data found" is a valid, explicit answer; never estimate or 
guess a figure. This data also feeds HARD EXCLUSION CRITERIA's Criterion 1 
directly for this mode (no longer passive-only here — see that criterion).

### 4. SCORING CRITERIA
Apply all 7. If no meta context is known/relevant, ask the user which 
meta (if any) they believe this ties to, or score Meta Relevance as N/A 
rather than guessing.

### 5. FOLLOW-ON, if candidate passes
- If a GitHub repo exists → run CODE-AUDIT
- Liquidity/price verification remains the user's manual step, unchanged
- See OPT-IN DEEPER VERIFICATION below for Phase 3 sandbox testing — never 
  run automatically, only on explicit user request per candidate

## HARD EXCLUSION CRITERIA (reject before scoring — do not soften these)
Check each candidate against every item below. Any single FAIL disqualifies 
the candidate regardless of how strong other criteria look.

Calibration 2026-07-12 (reasoning in logs/feedback-log.md): Liquidity is 
deliberately NOT an exclusion criterion — the user checks it manually 
after candidates are sent. Do not re-add it.

1. **Market cap / attention stage**: in discovery mode, judge only from a 
   MC figure already passively present in data you're already using (e.g. a 
   fomo alert's own usdAmount/MC field, a trader's tweet stating a figure) 
   — never actively query DexScreener/CoinGecko or any price API for this, 
   per OUT OF SCOPE below. In EXTERNAL CANDIDATE MODE, use the actively-
   fetched figures from step 3d instead (added 2026-07-26) — that mode's 
   DEX check is mandatory, not passive-only. Either way: if no figure is 
   available, this criterion is N/A — do not FAIL for lack of data, and do 
   not guess or estimate a figure to fill the gap. FAIL only if the 
   available figure clearly places the token at or near the "established" 
   threshold for its network.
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

## OPT-IN DEEPER VERIFICATION — Phase 3 sandbox testing (added 2026-07-20, 
never default)
Phase 1 (3b-ii) and Phase 2 (3c) above are read-only and run with zero funds 
at risk — they stay mandatory. This section goes one step further: testing 
past the wallet-connect modal into pre-signature UI state (fee estimates, 
form validation, whether an action even becomes available) using a 
disposable, zero-balance test wallet on the target chain.

**Gating — same standard as OpenCLI's browser primitives in CLAUDE.md:** 
manual invoke only, one explicit user request per candidate, never folded 
into an automatic scan/pipeline. Do not run this as part of a routine 
Tier1/Tier2 meta-sweep across several candidates — reserve it for a single 
high-conviction candidate the user specifically wants maximum confidence on 
before acting.

**Hard limits, no exceptions:**
- Wallet must be freshly created and hold zero real value, on this chain or 
  any other, for the entire session — never reuse a wallet with real funds 
  or prior transaction history.
- Never proceed to an actual signed/broadcast transaction. Stop at the 
  point where a signature would be required, report what the pre-signature 
  UI state showed (fee estimate rendered? validation passed? action 
  enabled?), and go no further.
- Same RUNTIME SAFETY BOUNDARY from 3b applies in full: no 
  Buy/Sell/Deposit/Withdraw/Swap click, no exceptions, even on a zero-value 
  wallet — an unaudited contract can still request risky approvals, and the 
  goal here is verifying the flow reaches a real signature prompt, not 
  simulating a real user's financial action.
- If reaching this state requires bypassing or working around a check that 
  looks deliberately placed (captcha, rate-limit, geofence), stop and 
  report rather than finding a way through it.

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

**Mandatory: closing bottom-line sentence for EXTERNAL CANDIDATE MODE 
(added 2026-07-26).** End every external-candidate writeup with one direct 
verdict sentence answering the practical question the user actually 
asked ("is this worth it right now") — confidence-labeled, evidence-backed, 
no more hedging than the evidence itself supports. Don't stop at the 
scored table + prose and leave the reader to infer the bottom line 
themselves.

**Mandatory: surface named comparisons as follow-up candidates (standing 
correction, 2026-07-19).** When synthesizing DD subagent output, scan every 
candidate's writeup and `keyEvidence` for OTHER specific, named projects 
mentioned only as evidence or comparison (e.g. "unlike X, this competing 
project has its own GitHub," "also riding the same narrative: $Y, $Z") — 
these must be pulled out and listed explicitly in the round's output, even 
briefly (ticker/name + one line + "not independently DD'd, flag for 
follow-up if you want it chased"), not left buried inside a different 
candidate's evidence where the user will never see it as its own lead. 
($HOODED was missed exactly this way on 2026-07-19 — named inside 
$HUSDP's writeup, never pulled out.)

## IF DATA IS UNAVAILABLE
If Agent-Reach can't confirm liquidity, contract status, team activity, or 
social presence for a candidate, say so explicitly ("liquidity not verified", 
"X account not found") rather than guessing or omitting the gap silently.

## OUT OF SCOPE — DEFERRED TO USER
**Discovery mode only** (Lists/fomo-alerts/generic-search sweep, CANDIDATE 
PREVIEW): do NOT actively query DexScreener, CoinGecko, or any price/chart 
API. Do NOT estimate, extrapolate, or infer a current market cap, 
liquidity, or price figure under any circumstance. This ban does NOT apply 
to EXTERNAL CANDIDATE MODE — see step 3d (added 2026-07-26), where an 
active DEX check is now mandatory once the user has named a specific 
candidate. The rationale for keeping discovery mode passive-only is cost 
control across dozens of unfiltered candidates, which doesn't apply once 
one candidate has been picked.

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