#!/usr/bin/env bash
# Reverts the 2026-07-17/18 pause: reloads all three fomo pipeline launchd
# jobs (fomo-scout-cycle, fomo-alerts-poll, fomo-spotcheck-reminder).
#
# Usage: ./scripts/fomo-resume-all.sh
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

for job in fomo-scout-cycle fomo-alerts-poll fomo-spotcheck-reminder; do
  cp "scripts/${job}.plist" "$HOME/Library/LaunchAgents/com.memecoin-agent.${job}.plist"
  launchctl load "$HOME/Library/LaunchAgents/com.memecoin-agent.${job}.plist"
  echo "loaded: com.memecoin-agent.${job}"
done

echo
echo "Resumed. Verify with: launchctl list | grep memecoin"
echo
echo "Note: the 15-min bgloop pidfile-status cron check (previously job"
echo "e2e37e52) was a session-scoped CronCreate job, not a launchd job --"
echo "it can't be restored by this script. Ask Claude to re-create it if"
echo "you want that specific recurring check back."
