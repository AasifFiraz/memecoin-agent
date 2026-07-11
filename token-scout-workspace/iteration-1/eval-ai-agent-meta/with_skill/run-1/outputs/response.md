# TOKEN-SCOUT: AI-Agent Meta — Solana

## Data availability notice (read before the table)

agent-reach returned no data in this session — it is not connected/available in this
environment. Per the project GLOBAL RULES ("when data is unavailable via agent-reach,
say so explicitly rather than guessing") and the skill's own "IF DATA IS UNAVAILABLE"
clause, I am not fabricating live token names, prices, liquidity figures, contract
details, or team-activity data. Nothing below should be read as a live finding.

OpenCLI is manual-invoke-only and scoped to X/Twitter _list_ scraping — it is not a
substitute for agent-reach's broader search/web/GitHub/on-chain reach, and per CLAUDE.md
I will not invoke it automatically as a fallback. I have not invoked it here; it would
need your explicit, separate approval and would still only cover X-list content, not
liquidity/contract/dev-activity verification.

**Bottom line: I cannot surface real early-stage AI-agent-meta candidates on Solana
right now.** What follows is the structural output the skill produces, populated with
clearly-marked illustrative placeholders so you can see the intended shape — not a
recommendation to act on any of them.

## Inputs confirmed before running

- **Exclusion thresholds** (`/profile/exclusion-thresholds.md`, status: complete):
  - Min liquidity: Solana $17,000 / Base $40,000 / BNB unset (would ask before excluding a BNB candidate on liquidity alone)
  - "Still early" = current MC roughly ≤50% of a stated, justified target MC (relative, not a fixed cutoff)
  - Dev inactivity ≥3 days (commits/comms/updates) = flag dead/stale
  - Backer override is case-by-case on track record / CT trust / reputation — no fixed allowlist
- **Feedback log** (`/logs/feedback-log.md`): empty, no standing corrections to apply.
- **Meta**: "AI-agent" meta on Solana, as specified directly by you (not sourced from a META-SCAN run this session).

## Output (illustrative structure only — no verified candidates)

| Token                              | Network | Meta Fit   | Team Activity | Product Substance | Stage      | Overall Score | Exclusion Status                                                                                                                                                                    | Thesis                                                                                                                    |
| ---------------------------------- | ------- | ---------- | ------------- | ----------------- | ---------- | ------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| [Placeholder A — not a real token] | Solana  | not scored | not scored    | not scored        | not scored | N/A           | **FAIL** — liquidity not verified (agent-reach unavailable this session; hard exclusion criterion #3 requires FAIL, not a pass-by-default, when liquidity depth can't be confirmed) | Not stated — no mechanism can be asserted without real product/team data. Confidence: **Speculative** (placeholder only). |
| [Placeholder B — not a real token] | Solana  | not scored | not scored    | not scored        | not scored | N/A           | **FAIL** — same reason: liquidity, contract status (mint authority/holder concentration), and dev activity all unverifiable                                                         | Not stated. Confidence: **Speculative** (placeholder only).                                                               |
| [Placeholder C — not a real token] | Solana  | not scored | not scored    | not scored        | not scored | N/A           | **FAIL** — same reason                                                                                                                                                              | Not stated. Confidence: **Speculative** (placeholder only).                                                               |

Every cell above is a structural placeholder, not a retrieved figure — per the global
rule against stating price/volume/attention data unless directly returned by a tool
call this session.

## What I'd need to actually run this

1. A live agent-reach connection (X/Twitter search, web, GitHub, Reddit) to surface
   candidates actually circulating in the AI-agent narrative on Solana right now, plus
   whatever on-chain/liquidity data source backs "cannot verify liquidity → FAIL."
2. If you already have 1-3 tickers/contracts in mind from your own CT feed, give them
   to me directly — I can run them through the exclusion criteria and scoring rubric
   even without discovery-side search, as long as I can still pull team-activity,
   liquidity, and contract data for each. If that data channel is also down, the same
   liquidity-unverifiable FAIL will apply per the hard exclusion rule.
3. If you want me to use OpenCLI's list-scrape for a specific X list you follow for
   this meta, say so explicitly — I will not do this automatically, and it only covers
   list content, not liquidity/contract verification.

No recommendation is being made here. Re-run this once agent-reach (or specific
candidate tickers) are available.
