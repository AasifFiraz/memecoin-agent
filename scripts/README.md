# Fomo Scouting Pipeline Scripts

> **PAUSED (2026-07-17, extended 2026-07-18):** all three scheduled jobs —
> `fomo-scout-cycle`, `fomo-alerts-poll`, and `fomo-spotcheck-reminder` —
> are unloaded from launchd at the user's request ("stop all the
> scheduled tasks"), temporary, pending an explicit ask to revert. To
> resume, re-run the "Manual activation steps" section below (add
> `fomo-spotcheck-reminder.plist` to the copy/load commands too — it
> follows the same pattern, just a third plist).

## What each script does

- `fomo-alerts-poll.sh` — polls fomo.family's Alerts feed once, dedupes into
  `logs/fomo-alerts-history.jsonl`. Space calls 10s+ apart. Standalone, safe
  to run manually anytime. Flags possible coverage gaps: `--limit 50` is a
  hard cap with no working pagination trigger (see
  `~/.opencli/sites/fomo/notes.md`) — if a poll's raw batch comes back at
  exactly 50, some items beyond the cap may have been missed this cycle.
  Logged to `logs/fomo-coverage-gaps.log` and noted in the poll's own
  summary line. Real baseline measured 2026-07-12: busiest 20min window
  observed all day was 17/50 items — this exists to catch the day that
  assumption breaks, not because it's routinely happening.
  - **Second, distinct gap confirmed 2026-07-12** (see
    `~/.opencli/sites/fomo/notes.md` for the full investigation): the
    `feed/tradingActivity` endpoint this poll calls can silently omit real,
    recent events even *within* an otherwise-fresh, otherwise-correct
    top-50 pull — not explained by the cap above. Caught when the user
    spotted 2 real Loxley buys in the live UI that never appeared in 3
    independent fresh pulls (including one with no size filter at all).
    Working theory: the live UI is likely fed by a separate real-time
    channel (websocket/SSE, not yet captured) that doesn't 1:1 mirror this
    REST snapshot endpoint — not fixable at the adapter/pipeline level if
    so. No known mitigation; the user's own live-UI observation is
    currently the only way this gets caught.
- `telegram-notify.sh` — sends a message to the configured Telegram chat.
  Reads credentials from `.env` (gitignored, never commit it). Uses
  `parse_mode=Markdown` (legacy) — dynamic content interpolated into a
  message by callers must be escaped first (see `md_escape()` in
  `fomo-scout-cycle.sh`) or a single unmatched `_`/`*`/`` ` ``/`[` in real
  research text silently fails the *entire* message with a generic
  "can't find end of the entity" API error. Confirmed happening in
  production 2026-07-13: `$uhood`'s failReason contained `is_scam:false`
  (one lone underscore) — the research had already succeeded and was
  correctly in the ledger/scouting-history, only the notification was lost.
  Easy to mistake for "nothing found" when it's actually "found but never
  told you." Fixed in `fomo-scout-cycle.sh`, verified by resending the
  exact real text that failed in production, now escaped, confirmed
  delivered.
- `fomo-scout-cycle.sh` — one full cycle: poll -> cheap Haiku classification
  pre-filter -> gated full DD via `claude -p` (Sonnet, capped at
  `MAX_DD_PER_CYCLE`, default 5) -> on PASS *or soft-FAIL*, appends to
  `logs/scouting-history.md` and sends a Telegram alert (soft-FAILs are
  labeled as failed-but-needs-your-own-DD, never presented as a clean pass
  — see `logs/feedback-log.md` 2026-07-12 for why: hard-exclusion FAILs on
  unverifiable/inconclusive grounds have a real track record of still being
  worth investing in). Hard-FAILs (confirmed scam/copycat/meme-only) stay
  suppressed. Every full-DD-evaluated candidate (PASS or FAIL, either
  severity) is logged to `logs/fomo-candidates.jsonl`, which permanently
  gates re-evaluation of the same token — never pruned, since re-running
  full DD on an already-decided token wastes real Sonnet cost.
  - Pre-filter is a cheap `claude-haiku-4-5-20251001` classification call
    (not a keyword regex — see the script's header note for why that was
    replaced 2026-07-12), cached in `logs/fomo-prefilter-cache.jsonl` keyed
    on (ticker, exact comment-text hash) — a byte-identical repeat mention
    skips the Haiku call, but a genuinely different/more substantive thesis
    for the same ticker still gets evaluated fresh (deliberately not a
    permanent per-ticker blacklist).
  - Richer Telegram messages (2026-07-13): the full-DD call already does
    real research (GitHub, X, block-explorer checks) and already produces
    that detail in its narrative output — previously only the one-line
    thesis reached Telegram, the rest only ever landed in
    `scouting-history.md`. Same call, zero added cost, just forwarding more
    of what it already produced. `RESULT_JSON` now includes `keyEvidence`
    (3-5 short, specific facts — real numbers/dates, not vague restatement)
    formatted as a bullet list in the Telegram message. Each bullet goes
    through `md_escape()` same as thesis/failReason. Message length is
    safety-capped at 3800 chars (Telegram's hard limit is 4096) with a
    "see scouting-history.md for full detail" note if truncated — verified
    against real Telegram sends for both the normal-length and
    truncated-oversized paths.
  - Prunes `logs/fomo-alerts-history.jsonl` and `logs/fomo-prefilter-cache.jsonl`
    each cycle to a `RETENTION_DAYS`-day window (default 30) — both are
    pure raw-poll/cache accumulation with no reason to grow forever.
    `logs/fomo-candidates.jsonl` (dedup state) and `logs/scouting-history.md`
    (permanent record) are never pruned.
  - Overlap protection (2026-07-12): uses a `logs/.fomo-scout-cycle.lock/`
    lock dir (atomic `mkdir`, no `flock` on macOS by default) so a
    slow/hung cycle can't have the next scheduled run stack on top of it —
    confirmed happening once in practice (a cycle hung for 20+ minutes with
    zero output, most likely a resource conflict with concurrent live
    browser-automation testing against the same tab/extension). Stale locks
    (crashed run that never cleaned up) are detected via checking if the
    PID that created the lock is still alive, and cleared automatically.
  - Parallel full-DD (2026-07-12): the expensive part (full-DD `claude -p`
    Sonnet calls, each a genuine research call — real cycles saw 8-13min
    between consecutive candidates when run one at a time) now runs in the
    background, batched at `DD_CONCURRENCY` (default 3, env-overridable) at
    a time. Doesn't change total API spend — only wall-clock time. Dedup +
    the cheap Haiku prefilter still run serially first (fast, cache-guarded,
    not the bottleneck); only the qualifying candidates get fanned out.
    All shared-file writes (ledger, `scouting-history.md`, Telegram) happen
    afterward in a strictly serial pass reading each job's temp output file
    in original order — no concurrent writers, ever, so no interleaving/
    corruption risk despite the parallel execution. A per-job portable
    bash-only timeout (600s; no `timeout`/`gtimeout` binary on this box,
    same gap already worked around for `shuf`/`flock` elsewhere in this
    pipeline) stops one hung call from stalling the whole batch. Tested with
    a synthetic 5-6 candidate batch (stubbed `claude`/`opencli`/Telegram, no
    real API cost) confirming: real concurrent execution (verified via
    completion-order matching staggered sleep durations, not launch order),
    correct 1:1 result-to-ticker mapping under concurrency, zero corrupted/
    interleaved output lines, and clean failure isolation (one failing
    candidate doesn't affect the others or crash the cycle).
  - Retry cap (2026-07-13, cost control): a full-DD call that errors or
    returns unparseable output used to be retried every single cycle
    forever with no limit — real Sonnet spend on a candidate that might be
    permanently broken (not a transient blip). Each failed attempt is now
    recorded in `logs/fomo-dd-failures.jsonl`; after `DD_MAX_RETRIES`
    (default 3, env-overridable) failed attempts for the same key, the
    candidate is written to `fomo-candidates.jsonl` with a distinct
    `UNRESOLVED` status (not PASS/FAIL — this was never actually evaluated,
    it's a tooling failure, not a verdict) so `already_evaluated()` blocks
    all future retries permanently. Never surfaces to Telegram/
    scouting-history (only PASS or soft-FAIL do). Verified with a clean
    controlled test: exactly 3 real attempts, then permanently blocked, zero
    Telegram noise, zero further growth.
- `fomo-cost-report.sh` — on-demand cost/volume summary. Counts API calls
  (not exact $ — `claude -p`'s current invocation doesn't request
  structured cost telemetry), broken down by today/7d/all-time and by
  outcome (PASS/soft-FAIL/hard-FAIL/UNRESOLVED). Full-DD (Sonnet, real
  multi-tool-call research) is the dominant cost driver by a wide margin
  over the prefilter (Haiku, single classification) — the report leads with
  that split. Run anytime: `./scripts/fomo-cost-report.sh`.
- `fomo-scout-cycle.plist` — launchd job descriptor to run the cycle script
  every 15 minutes. **Currently PAUSED (unloaded 2026-07-17 at the user's
  request, temporary)** — see the banner at the top of this file.
- `fomo-alerts-poll.plist` — launchd job descriptor for the alerts poll
  itself, decoupled (2026-07-15) from `fomo-scout-cycle.plist`'s 15-min
  cadence and run independently every 10 minutes. Polling has zero LLM
  cost, so there's no cost reason to leave it gated behind the expensive
  prefilter/DD steps' schedule — a genuine thesis post can scroll out of
  the rendered feed before a 15-min-spaced poll ever sees it.
  `fomo-scout-cycle.sh` no longer calls `fomo-alerts-poll.sh` itself; it
  just reads whatever this job has already accumulated. **Currently PAUSED
  (unloaded 2026-07-17 at the user's request, temporary)** — same
  reactivation steps as below, both plists needed.
- `fomo-spotcheck-reminder.sh` / `.plist` — weekly reminder (Sundays 10:00
  local time) to manually re-verify one automated result against a live
  token-scout/deep-tech-scout pass. Picks a real, specific ticker from the
  last 7 days of `logs/scouting-history.md` (not a generic nag) and sends
  it via Telegram. Exists because automated single-shot `claude -p` runs
  lack the pushback loop and cross-candidate pattern accumulation a live
  manual session has (see `logs/feedback-log.md` 2026-07-12) — this is the
  actual audit mechanism for that gap, not a substitute for one. Much lower
  stakes than the main cycle (no `claude -p` call, just reads a file and
  sends one message) but still a real recurring background job, same
  activation steps apply. **Not active by default.**

## Before activating recurring background runs

This is a materially different risk profile than everything built so far:
it invokes `claude -p` **unattended**, on a schedule, touching a live
logged-in browser session, with no human reviewing each tool call in real
time. Two things need your explicit go-ahead before this actually starts
running on its own:

1. **Non-interactive permissions.** `claude -p` run from a cron/launchd
   context has no human to approve tool-use prompts. Per this project's own
   global rules ("never use `--dangerously-skip-permissions`"), this needs a
   scoped `allowedTools` entry in `~/.claude.json` covering exactly what
   `fomo-scout-cycle.sh`'s sub-invocations need (Bash, the token-scout
   skill's tool usage) — not a blanket skip. Not configured yet.
2. **Actually loading the job.** Writing the `.plist` doesn't activate
   anything by itself — `launchctl load` does. That's the point where this
   starts running for real, indefinitely, until explicitly unloaded.

## Manual activation steps (once you're ready)

```bash
# 0. .env (Telegram credentials) is gitignored and never pulled by git —
#    copy it manually to wherever the plist's WorkingDirectory points if
#    it's a different checkout than where you set it up.

# 1. Copy both plists into LaunchAgents (2026-07-15: two separate jobs now
#    -- see the poll/DD decoupling note above)
cp scripts/fomo-scout-cycle.plist ~/Library/LaunchAgents/com.memecoin-agent.fomo-scout-cycle.plist
cp scripts/fomo-alerts-poll.plist ~/Library/LaunchAgents/com.memecoin-agent.fomo-alerts-poll.plist

# 2. Load them (starts the recurring 15min DD cycle + 10min poll schedules)
launchctl load ~/Library/LaunchAgents/com.memecoin-agent.fomo-scout-cycle.plist
launchctl load ~/Library/LaunchAgents/com.memecoin-agent.fomo-alerts-poll.plist

# 3. (optional) trigger one run immediately instead of waiting for the interval
launchctl start com.memecoin-agent.fomo-scout-cycle
launchctl start com.memecoin-agent.fomo-alerts-poll

# Check logs
tail -f logs/fomo-scout-cycle.stdout.log logs/fomo-scout-cycle.stderr.log logs/fomo-scout-errors.log
tail -f logs/fomo-alerts-poll.stdout.log logs/fomo-alerts-poll.stderr.log
```

### macOS Full Disk Access (confirmed required, 2026-07-12)
If the repo lives under `~/Documents` (or another TCC-protected folder),
launchd-spawned processes get `Operation not permitted` even though the
exact same script runs fine from Terminal — Terminal.app's own Full Disk
Access grant doesn't extend to processes launchd spawns directly. Fix:
**System Settings -> Privacy & Security -> Full Disk Access -> add `/bin/zsh`**
(the picker only shows `.app` bundles by default — use Cmd+Shift+G to type
the path directly). Note this grants FDA to `zsh` itself, not just this
script — TCC grants are per-binary, not per-script, and there's no
narrower option short of wrapping the job in a signed `.app` bundle.

## Stopping it

```bash
launchctl unload ~/Library/LaunchAgents/com.memecoin-agent.fomo-scout-cycle.plist
launchctl unload ~/Library/LaunchAgents/com.memecoin-agent.fomo-alerts-poll.plist
```

## Manual single-cycle test (no scheduling involved)

```bash
./scripts/fomo-scout-cycle.sh
```
This runs one cycle synchronously, in your terminal, so you can watch what
it does before trusting it to run unattended.
