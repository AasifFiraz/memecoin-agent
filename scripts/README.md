# Fomo Scouting Pipeline Scripts

## What each script does

- `fomo-alerts-poll.sh` — polls fomo.family's Alerts feed once, dedupes into
  `logs/fomo-alerts-history.jsonl`. Space calls 10s+ apart. Standalone, safe
  to run manually anytime.
- `telegram-notify.sh` — sends a message to the configured Telegram chat.
  Reads credentials from `.env` (gitignored, never commit it).
- `fomo-scout-cycle.sh` — one full cycle: poll -> cheap keyword pre-filter ->
  gated full DD via `claude -p` (capped at `MAX_DD_PER_CYCLE`, default 5) ->
  on PASS *or soft-FAIL*, appends to `logs/scouting-history.md` and sends a
  Telegram alert (soft-FAILs are labeled as failed-but-needs-your-own-DD,
  never presented as a clean pass — see `logs/feedback-log.md` 2026-07-12
  for why: hard-exclusion FAILs on unverifiable/inconclusive grounds have a
  real track record of still being worth investing in). Hard-FAILs
  (confirmed scam/copycat/meme-only) stay suppressed. Every evaluated
  candidate (PASS or FAIL, either severity) is logged to
  `logs/fomo-candidates.jsonl`, which gates re-evaluation of the same token.
- `fomo-scout-cycle.plist` — launchd job descriptor to run the cycle script
  every 20 minutes. **Not active by default** — see below.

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
# 1. Copy the plist into LaunchAgents
cp scripts/fomo-scout-cycle.plist ~/Library/LaunchAgents/com.memecoin-agent.fomo-scout-cycle.plist

# 2. Load it (starts the recurring 20min schedule)
launchctl load ~/Library/LaunchAgents/com.memecoin-agent.fomo-scout-cycle.plist

# 3. (optional) trigger one run immediately instead of waiting 20min
launchctl start com.memecoin-agent.fomo-scout-cycle

# Check logs
tail -f logs/fomo-scout-cycle.stdout.log logs/fomo-scout-cycle.stderr.log logs/fomo-scout-errors.log
```

## Stopping it

```bash
launchctl unload ~/Library/LaunchAgents/com.memecoin-agent.fomo-scout-cycle.plist
```

## Manual single-cycle test (no scheduling involved)

```bash
./scripts/fomo-scout-cycle.sh
```
This runs one cycle synchronously, in your terminal, so you can watch what
it does before trusting it to run unattended.
