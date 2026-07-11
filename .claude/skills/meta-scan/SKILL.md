---
name: meta-scan
description: Identify currently trending tech/crypto narratives (metas) across
X, GitHub, and web sources to target scouting. Use when the user asks what's
trending, what meta is hot, or wants a scouting target identified.
model: sonnet
disallowed-tools: Bash(opencli twitter post _) Bash(opencli twitter reply _) Bash(opencli twitter reply-dm _) Bash(opencli twitter like _) Bash(opencli twitter unlike _) Bash(opencli twitter follow _) Bash(opencli twitter unfollow _) Bash(opencli twitter block _) Bash(opencli twitter unblock _) Bash(opencli twitter bookmark _) Bash(opencli twitter unbookmark _) Bash(opencli twitter delete _) Bash(opencli twitter hide-reply _) Bash(opencli twitter accept _) Bash(opencli twitter list-add _) Bash(opencli twitter list-remove _)
---

# SKILL: META-SCAN

## GOAL

Identify which technical/narrative "metas" are currently gaining attention
in the utility-token space, so TOKEN-SCOUT has a target to scout against.

## INPUTS TO PULL (via agent-reach)

- User's X lists + own timeline: recurring narrative/keyword patterns over
  the past 48-72h (adjust window if user specifies otherwise) — see
  SOURCING ORDER below for how to pull this
  NOTE: List pulls must go through OpenCLI, not agent-reach — agent-reach's
  twitter-cli backend cannot access list contents at all. If OpenCLI cannot
  retrieve list contents either, report this limitation explicitly to the
  user rather than silently proceeding without list data or silently
  switching tools.
- Trending tech announcements: major protocol launches, partnerships,
  funding rounds, notable product releases from recognized projects
- Price/volume signals on "bellwether" tokens — an established, well-known
  token in a given category showing unusual volume/price movement relative
  to its own recent baseline (not relative to some absolute number)
- GitHub trending activity in relevant categories (DeFi infra, AI-agent
  tooling, RWA, etc.) as a leading indicator of where builder attention is

## SOURCING ORDER (mandatory — Lists before timeline/search)
1. User's X Lists first — same method, tiering (via /profile/list-quality.md,
   default Tier 1 only), and reasoning as token-scout.md's SOURCING ORDER.
   Use OpenCLI (`opencli twitter lists`, then `opencli twitter
   list-tweets <listId>`), not agent-reach — agent-reach's twitter-cli
   backend cannot access list contents at all. Trending narratives surface
   in curated lists before they're visible in a noisy general timeline.
2. Own timeline as secondary signal only.
3. Generic search/GitHub trending/web as confirmation, not primary source —
   but still run it every time, not only when Lists look thin. A meta or a
   single high-conviction call can exist entirely outside every list you
   follow.

## READ FIRST

- /logs/feedback-log.md — apply any standing corrections about which
  sources or narrative types the user has previously flagged as noise or
  as reliable signal

## PROCESS

1. Pull raw signals from each input source above via agent-reach.
2. Cluster recurring themes across at least two independent sources before
   calling something a "meta" — a single tweet or single source is not
   sufficient evidence, no matter how loud. This 2+ bar is for naming a
   *meta* only. Separately, always flag any single tweet naming a specific
   project/ticker with a concrete claim (revenue, audit, funding round,
   named backer) as a standalone candidate for TOKEN-SCOUT to verify, even
   with zero corroboration — a real single-source signal should not be
   dropped just because it didn't cluster into a named narrative.
3. For each candidate meta, identify the specific triggering event or
   evidence (not a vague "there's buzz around X").
4. Distinguish genuinely new catalysts from recycled narratives resurfacing
   without new developments — flag recycled ones as lower priority
   explicitly, don't present them at the same con fidence level as fresh ones.

## OUTPUT FORMAT

Ranked list of 3-5 active metas. For each:

- **Meta name** (short label, e.g., "neobanking infra")
- **Triggering evidence**: the specific announcement/event/data point behind it
- **Bellwether token(s)**: describe the narrative/attention evidence only
  (announcements, GitHub activity, discussion volume). Do not attempt to
  characterize price or volume movement — that's out of scope now; note
  "price signal not checked" if relevant rather than omitting silently.
- **Confidence label**: Strong (3+ independent corroborating sources) /
  Emerging (2 sources, recent) / Speculative (1 source or thin evidence) —
  per GLOBAL RULES, never round up a Speculative finding to sound more
  certain than it is
- **Recycled flag**: yes/no — is this a narrative that's resurfaced before
  without new substance

## IF DATA IS UNAVAILABLE

If agent-reach can't retrieve activity from a given platform (rate limit,
API issue, empty result), state that explicitly in the output rather than
silently omitting that source or filling the gap with inference.

## HANDOFF TO TOKEN-SCOUT

When invoked as part of FULL-CYCLE, present this output to the user before
proceeding — do not auto-chain into TOKEN-SCOUT without the user seeing which
metas were identified, since scouting against a weak or misidentified meta
wastes the rest of the pipeline.
