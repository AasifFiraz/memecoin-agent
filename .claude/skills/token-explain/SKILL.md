---
name: token-explain
description: Explain what specific tokens the user already likes/named actually
  do — purpose, mechanism, evidence, and investment case — in a detailed but
  digestible narrative format, then compare them side by side. Use when the
  user names specific tokens/CAs they're interested in and asks what they do,
  how they work, or whether they're worth investing in, especially when
  comparing multiple projects at once. Not for discovery scans — use
  token-scout for finding new candidates against a meta.
model: sonnet
---

# SKILL: TOKEN-EXPLAIN

## GOAL
Given a short list of tokens the user has already picked out (not a discovery
scan), produce a narrative explainer of what each one actually does, how
strong the evidence is, and whether it's worth investing in right now — then
compare them side by side. This is the "walk me through these" format, distinct
from token-scout's discovery table (score-against-exclusion-criteria for new
candidates surfaced from lists/search).

Trigger phrases: "explain these tokens," "what does X do," "is X worth
investing in," "walk me through Y and Z," or any request to detail/compare
specific named tokens rather than to go find new ones.

## WHEN TO REUSE VS RE-GATHER DATA
If the tokens were already DD'd earlier in the same conversation (via
token-scout or a prior EXTERNAL CANDIDATE MODE pass), reuse that data — don't
re-run checks that already have a fresh, timestamped answer. If the data is
stale (prior session, several hours old, or the user asks "based on more
recent data"), re-gather before writing the explainer:

- Official X account: follower count, last post date, posting cadence
- Contract: verify via the relevant chain's block explorer — token identity
  match, holder count, top-holder concentration (flag any outsized non-pool
  wallet)
- GitHub: real repo or not, commit recency, genuine work vs. stub
- fomo.family cross-check if available (`opencli fomo feed <CA>`,
  `opencli fomo thesis <CA>`) — real trade activity/MC trend, timestamped
- Any claim the project makes that can be independently checked on-chain
  (locks, burns, revenue splits) — verify it, don't just repeat it

Apply GLOBAL RULES from CLAUDE.md throughout: label confidence per claim, never
state a price/MC figure unless it came from a tool call this session (fomo
feed data and block-explorer fields count; DexScreener/CoinGecko active
queries do not — same OUT OF SCOPE boundary as token-scout), state a mechanism
for every "worth it" judgment rather than gesturing at hype.

## OUTPUT FORMAT

### Per-token breakdown (one block per token, in the order the user named them)
Use a header per token (`## $TICKER — short descriptive tagline`), then:

- **Purpose**: one to two sentences, what problem it claims to solve, in plain
  language. Use a concrete analogy if it helps ("think of it like X, but for
  Y") — this is what makes it digestible, not just accurate.
- **Token mechanism**: what the token itself actually does — utility gate,
  buyback/burn, governance, or "purely speculative, no mechanism" if that's
  the truth. Say so plainly if there's nothing here.
- **Evidence**: what's independently verified vs. merely claimed. Cite the
  concrete check (GitHub commit dates, on-chain lock contract, holder spread,
  live product/site) — this is the load-bearing section, don't thin it out.
- **Current risk**: price/volume trend if you have timestamped data, team
  anonymity, contract flags, anything freshly concerning.
- **Worth it**: one short verdict paragraph. State the mechanism behind the
  judgment (why, not just yes/no/maybe). Label confidence
  (Strong/Emerging/Speculative) per GLOBAL RULES.

### Comparison section (after all per-token blocks)
A compact table: Token | Purpose | Real product? | Team | Biggest strength |
Biggest risk — one row per token, short phrases not full sentences.

Close with a ranking or two, stated explicitly as separate axes when they
diverge (e.g. "which one has real fundamentals" vs. "which one's price is
moving right now" are different questions — don't collapse them into one
ranking if the data doesn't support that).

## WHAT NOT TO DO
- Don't turn this into a token-scout table (Meta Fit / Stage / Leader
  Affiliation scored 1-5) — that format is for triaging newly-discovered
  candidates against exclusion criteria, not explaining known picks.
- Don't pad the "Purpose" section with marketing language lifted from the
  project's own tweets — restate it in plain, neutral terms.
- Don't skip the "Evidence" vs. "claimed" distinction even when the user
  clearly already likes the token — the whole value of this skill is separating
  what's checked from what's asserted.
