#!/usr/bin/env bash
# Sends a message to the configured Telegram chat via the Bot API.
# Credentials come from .env (gitignored) — never hardcode them here.
#
# Usage: ./scripts/telegram-notify.sh "message text"
#        echo "message text" | ./scripts/telegram-notify.sh
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

if [ -f .env ]; then
  set -a
  # shellcheck disable=SC1091
  source .env
  set +a
fi

: "${TELEGRAM_BOT_TOKEN:?TELEGRAM_BOT_TOKEN not set — check .env}"
: "${TELEGRAM_CHAT_ID:?TELEGRAM_CHAT_ID not set — check .env}"

if [ -n "${1:-}" ]; then
  MESSAGE="$1"
else
  MESSAGE="$(cat)"
fi

response=$(curl -s -X POST "https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/sendMessage" \
  --data-urlencode "chat_id=${TELEGRAM_CHAT_ID}" \
  --data-urlencode "text=${MESSAGE}" \
  --data-urlencode "parse_mode=Markdown" \
  --data-urlencode "disable_web_page_preview=true")

ok=$(jq -r '.ok' <<< "$response")
if [ "$ok" != "true" ]; then
  echo "Telegram send failed: $response" >&2
  exit 1
fi

echo "Telegram message sent."
