---
name: deep-tech-scout
description: Find genuinely strong, novel utility tech independent of any 
  current market narrative or meta — projects worth watching purely on 
  technical/problem-solving merit, even with zero current hype. Use when 
  the user asks for a hidden gem, wants something regardless of the meta, 
  or asks to find groundbreaking tech unrelated to current trends.
model: sonnet
effort: high
---

# SKILL: DEEP-TECH-SCOUT

## GOAL
Surface early-stage utility tokens whose underlying tech is structurally 
novel or solves a real problem well — independent of whether any current 
meta is driving attention to it. The candidate may be completely 
undiscovered; that's the point, not a disqualifier.

## SOURCING ORDER (deliberately NOT narrative-driven)
1. X search — Latest sort ONLY, never Top/engagement-ranked. Search by 
   technical terminology and mechanism descriptions (e.g. "ZK agent 
   payments," "on-chain spend authorization," "verifiable inference," 
   "autonomous agent wallet," "agent-to-agent settlement," specific 
   protocol/framework names) — not ticker names, not narrative/meta 
   hashtags, not KOL lists. Bare buzzwords like "AI" or "AI agents" alone 
   are too generic — they surface volume/hype noise from already-large 
   projects, not early build-logs. Keep AI/agent terms mechanism-specific 
   (what the agent actually does — pays, verifies, negotiates, executes) 
   rather than the label alone. Prioritize accounts posting technical 
   build-logs, architecture diagrams, or code — not thesis/price-talk 
   accounts (those are token-scout's sourcing, not this skill's).
   Rotate in a small, fixed set of cross-domain/adjacent-field mechanism 
   terms each run, not just crypto-native jargon — e.g. biocomputing, 
   neural-data, BCI, DeSci, robotics, scientific-compute terms. Genuinely 
   novel utility tech doesn't always describe itself in crypto-native 
   language first; keep this a bounded sweep (fixed small query count), 
   not open-ended, to control cost.
2. Niche/cross-domain discovery channels — check small (sub-20k follower) 
   crypto interview/podcast shows and podcast-transcript aggregators as a 
   legitimate secondary source. These carry real technical disclosure 
   that generic high-volume X search under-weights or misses entirely, 
   because low-follower shows don't surface on engagement-ranked or even 
   latest-sorted keyword search. Treat anything sourced this way as 
   lower-confidence (self-reported claims from an interview/podcast, not 
   independently verified) — it still must clear the same hard-exclusion 
   bar as any other candidate, no exceptions for interesting sourcing.
3. Hackathon/grant programs: Solana Foundation grants, Base ecosystem 
   grants, BNB Chain builder programs, recent ETHGlobal/Solana hackathon 
   winners — vetted-for-substance, typically pre-hype, low cost to check.
4. Cross-reference: does a token exist for anything surfaced via 1-3? 
   Many strong technical projects have no token — note as "interesting, 
   not investable."
5. GitHub is used only as a verification step for candidates already 
   surfaced above (via CODE-AUDIT), not as an independent discovery 
   source.

**INCREMENTAL REPORTING (added 2026-07-20, same rule as token-scout.md's 
SOURCING ORDER)**: don't buffer everything until steps 1-4 above are all 
done. Report each source's finds as they land — after the X-search sweep, 
after the podcast/channel check, after the hackathon/grant scan — rather 
than one batch at the end, using the CANDIDATE PREVIEW format below. A 
"DD $X" pick can arrive mid-sourcing; act on it rather than waiting for 
every source to finish. Once all sources are done, close with one 
consolidated recap table. Same dedup rule as token-scout.md: a candidate 
resurfacing from a later source gets an update note, not a duplicate row.

## KNOWN LIMITATION
This sourcing approach will miss genuinely excellent technical projects 
that have no X presence at all. If DEEP-TECH-SCOUT results feel thin over 
several runs, that's the likely reason — worth reconsidering GitHub/
hackathon-first sourcing at that point rather than assuming nothing good 
exists.

**Worked example (2026-07-11, $BioLLM):** surfaced only via a small 
crypto-podcast show and a transcript aggregator — the gap that widened 
steps 1-2 above. Once found, it still correctly FAILed mandatory 
verification (10-week-stale GitHub, 2 commits, single pseudonymous 
author): a sourcing fix never loosens the activity bar.

## SOURCE: fomo.family (shared with token-scout.md — do not duplicate, do not skip)
Before scoring any candidate, run the exact fomo sourcing block defined in 
token-scout.md's "SOURCE: fomo.family" section — same commands 
(opencli fomo alerts, opencli fomo thesis), same pre-filter logic. Read 
that section now if you haven't already this session; do not proceed to 
scoring without having actually run it, not just acknowledged it exists.

## DEEP-HISTORY MODE (shared with token-scout.md — do not duplicate, opt-in only)
Same rule as token-scout.md's "DEEP-HISTORY MODE" section in full: default 
sourcing above (step 1's bounded X-search sweep, step 2's podcast/channel 
check) stays default-depth unless the user explicitly asks for deeper 
history. When they do, apply that section's per-source ceilings and cost 
controls unchanged — `twitter search`'s `--since`/`--until` windowed sweep 
is the only source with real depth here too; GitHub verification (step 5) 
is unaffected since it's a point-in-time check, not a history pull.

## OUT OF SCOPE — DEFERRED TO USER (inherited from token-scout.md)
Same rule applies here in full for discovery-mode sourcing (steps 1-4 
above): no active price/liquidity/MC queries or estimates, passive 
attributed mentions only. See token-scout.md for the complete wording — 
do not treat DexScreener/CoinGecko discovery browsing (step 5 above) as 
license to also pull price data for scoring.

**Exception for a user-supplied single candidate (added 2026-07-26, 
mirrors token-scout.md's EXTERNAL CANDIDATE MODE step 3d):** once the user 
names a specific token/CA directly, this discovery-mode ban no longer 
applies — run the same active DEX data check as token-scout.md's step 3d 
(price, liquidity, 24h volume, MC/FDV, pair age via DexScreener/
GeckoTerminal) as part of MANDATORY VERIFICATION below.

## PRIMARY CRITERION — LEADER AFFILIATION & ANALOGOUS LEGITIMACY
This is the anchor judgment, not a bonus score. For each candidate:
- What specific problem does this solve, concretely?
- Is this structurally similar to what an established leader (big tech 
  giant or well-known crypto project) already solves well? State the 
  parallel explicitly, don't hand-wave it.
- Is there any real evidence — integration, technical dependency, 
  collaboration — connecting this to that established leader, or is the 
  resemblance purely thematic?
- Would this hold up as good tech even if the current meta shifted away 
  entirely? If the thesis depends on the meta staying hot, this belongs 
  in token-scout instead, not here.

## LEDGER CHECK (added 2026-07-19, shared with token-scout.md)
Same rule as token-scout.md's "LEDGER CHECK" section — run this FIRST, 
before even the follower-threshold check below. Grep 
`logs/fomo-candidates.jsonl` for the candidate's ticker/CA before spending 
anything on verification. If a real prior verdict exists (PASS or FAIL, 
not SKIPPED_THRESHOLD/NOT_EVALUATED), cite it and run a lighter recheck 
instead of full MANDATORY VERIFICATION unless something plausibly changed 
— state any transition explicitly (e.g. "PASS on [date] → recheck shows 
[X] → now FAIL soft"). Not found, or found only as 
SKIPPED_THRESHOLD/NOT_EVALUATED: proceed with full verification as normal.

## FOLLOWER THRESHOLD PRE-FILTER (added 2026-07-18, shared with token-scout.md)
Same rule as token-scout.md's "FOLLOWER THRESHOLD PRE-FILTER" section — 
run this BEFORE the mandatory verification below, since it's the cheaper 
check. Look up the candidate's official X follower count first. **If it 
exceeds 8,000 followers, skip the rest of MANDATORY VERIFICATION and all 
scoring entirely** — an established follower count contradicts this 
skill's own goal (genuinely undiscovered tech), independent of how novel 
the underlying tech actually is. Still surface it: name the 
token/project, its follower count, and state DD was skipped for being 
over threshold — don't silently drop it from the output. If the follower 
count itself can't be found, that's a normal MANDATORY VERIFICATION 
failure (see below), not this filter.

## CANDIDATE PREVIEW — STOP BEFORE FULL DD (added 2026-07-20, shared with 
token-scout.md)
Same rule as token-scout.md's "CANDIDATE PREVIEW — STOP BEFORE FULL DD" 
section in full, including its incremental-delivery update: applies only 
to this skill's own discovery-mode SOURCING ORDER (X search sweep, 
podcast/channel checks, hackathon/grant scans) surfacing multiple new 
candidates — not to a user-supplied single CA/ticker (that's already the 
user's pick, nothing to filter). Each candidate gets ledger dedup and the 
FOLLOWER THRESHOLD PRE-FILTER applied the moment it surfaces and joins the 
running preview per INCREMENTAL REPORTING above — not batched to a single 
stop at the end. A pick can land at any point and gets acted on 
immediately. No GitHub checks, contract checks, fomo cross-checks, 
PRODUCT-FUNCTIONALITY CHECK, or subagent dispatch runs on anything until 
the user names it.

## MANDATORY VERIFICATION — RUN FOR EVERY CANDIDATE, NO EXCEPTIONS
Before any candidate is scored or presented, check and explicitly report:
- Last GitHub commit date (or last release/PR if commits aren't visible)
- Last X/Twitter post date on the project's official account

If either exceeds the inactivity window defined in exclusion-thresholds.md 
→ FAIL immediately, regardless of how strong the tech/product substance 
is. Do NOT present a stale-team candidate as a scored/ranked option — 
tech quality does not offset an inactive team. In crypto specifically, 
continued building and continued public presence through quiet periods is 
itself the signal that separates real projects from one-off engineering 
exercises; excellent code from a team that's gone dark is a dead lead, 
not a hidden gem.

If you cannot find a last-post or last-commit date at all, that counts as 
FAIL, not "unverified" — an unfindable activity trail is itself the 
disqualifying signal, not a data gap to note and move past.

**Also run token-scout.md's PRODUCT-FUNCTIONALITY CHECK (3b/3c) for every 
candidate here too (added 2026-07-20)** — GitHub commit dates and X post 
dates verify the team is active, not that the product functions. A team 
can be actively committing and posting while the live product itself is 
broken (confirmed possible — see the $HOODED case in scouting-history.md). 
Run both the reactive X-complaint search (3b-i) and the proactive live 
check via chrome-devtools (3b-ii, Phase 1) for every candidate; run Phase 2 
(3c) for any candidate that would otherwise pass. Same RUNTIME SAFETY 
BOUNDARY applies in full — read-only, no state-changing clicks, ever. 
3b-ii now also includes the chain-ID cross-check and audit/security-page 
read added to token-scout.md 2026-07-26 — those apply here automatically 
since this section is shared, not duplicated.

**GitHub commit authorship + claim verification (added 2026-07-26, mirrors 
token-scout.md's SOURCING ORDER step 2)** — this skill leans on GitHub more 
than most (CODE-AUDIT is a primary verification tool here), so both apply 
directly: note WHO authored commits, not just recency — a repo whose 
commits are attributed to an AI coding agent rather than a named human is 
a distinct signal (fast, AI-scaffolded, likely single-operator), worth 
stating explicitly. And if an X/podcast source makes a specific checkable 
claim about a project's GitHub (contributor count, stars, commit volume), 
verify it against the actual repo/org data before repeating it — don't 
take a specific number at face value just because it sounds corroborating.

**Parallel DD for a user-supplied single candidate (added 2026-07-26, 
mirrors token-scout.md's EXTERNAL CANDIDATE MODE PARALLEL DD)** — once 
past the cheap sequential checks (ledger, follower threshold, GitHub/X 
activity dates), default to splitting the remaining verification into 
concurrent background agents: contract/security check, independent-
discussion + backer search, and the DEX-data + fomo cross-check (see OUT 
OF SCOPE exception above). Run the PRODUCT-FUNCTIONALITY CHECK yourself in 
the main thread (stateful browser session) in parallel with those. This is 
the default for a user-supplied candidate here too, not on-request only.

## REUSE — REMAINING CRITERIA
Apply the full HARD EXCLUSION CRITERIA and remaining SCORING CRITERIA 
from token-scout.md (liquidity, contract red flags, network, meta-relevant 
criteria) — read that file for the complete list. The activity check 
above is layered on top, specific to this skill's higher bar for ongoing 
commitment.

## OUTPUT FORMAT
Table columns: Token | Network | Last GitHub Commit | Last X Post | 
Team Activity | Social (X) | Product Substance | Stage | Leader 
Affiliation | Overall Score | Exclusion Status (PASS/FAIL + reason) | 
Meta Independence | 2-3 sentence thesis

List any candidates skipped under FOLLOWER THRESHOLD PRE-FILTER separately, 
below the main table — ticker + follower count + "DD skipped, over 8K 
threshold" is enough, don't force them into the scored table.

**Mandatory: elaborate below the table, per candidate** — same standing 
correction as token-scout.md's OUTPUT FORMAT section (2026-07-19), shared 
here rather than duplicated in full: the table is a scannable summary, not 
the deliverable. For every PASS and every notable soft-FAIL, follow with a 
short prose paragraph covering what it actually does, the concrete 
evidence found (GitHub/commit specifics, contract check results, backer 
corroboration), and the specific gap/risk behind the verdict. Applies even 
under caveman/terse-output modes — those compress phrasing, not 
substance.

**Mandatory: closing bottom-line sentence for a user-supplied single 
candidate (added 2026-07-26)** — same rule as token-scout.md's OUTPUT 
FORMAT: end the writeup with one direct verdict sentence answering "is 
this worth it right now," confidence-labeled, evidence-backed, not left 
for the reader to infer from the table + prose alone.

**Mandatory: surface named comparisons as follow-up candidates** — same 
standing correction as token-scout.md (2026-07-19). When synthesizing DD 
subagent output, scan every candidate's writeup for OTHER specific, named 
projects mentioned only as evidence/comparison (e.g. "competing project X 
has its own GitHub unlike this one") and list them explicitly in the 
round's output — even one line ("$Y mentioned as a comparison, not 
independently DD'd") — rather than leaving them buried inside a different 
candidate's evidence. ($HOODED was missed exactly this way on 2026-07-19 
— named inside $HUSDP's writeup, never pulled out.)