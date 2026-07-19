#!/usr/bin/env bash
# Unloads all three fomo pipeline launchd jobs in one shot. Counterpart to
# fomo-resume-all.sh.
#
# Usage: ./scripts/fomo-pause-all.sh
set -euo pipefail

for job in fomo-scout-cycle fomo-alerts-poll fomo-spotcheck-reminder; do
  launchctl unload "$HOME/Library/LaunchAgents/com.memecoin-agent.${job}.plist" 2>/dev/null \
    && echo "unloaded: com.memecoin-agent.${job}" \
    || echo "already unloaded (or not found): com.memecoin-agent.${job}"
done

echo
echo "Verify with: launchctl list | grep memecoin"
