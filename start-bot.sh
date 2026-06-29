#!/bin/bash

# Start Meme Coin Bot in background with output logging

BOT_DIR="/workspaces/CoinSeekiingBot"
LOG_FILE="$BOT_DIR/bot.log"

cd "$BOT_DIR"

# Load local runtime env when available.
if [ -f "$BOT_DIR/.env" ]; then
    # shellcheck disable=SC1091
    source "$BOT_DIR/.env"
fi

if [ -z "$BOT_TOKEN" ] || [ -z "$CHAT_ID" ]; then
    echo "❌ Missing BOT_TOKEN or CHAT_ID"
    echo "Set env vars or create $BOT_DIR/.env with:"
    echo "  BOT_TOKEN=your_telegram_bot_token"
    echo "  CHAT_ID=your_telegram_chat_id"
    exit 1
fi

# Check if already running
if pgrep -f 'python.*Seeking Bot' > /dev/null; then
    echo "⚠️  Bot is already running!"
    echo "PID: $(pgrep -f 'python.*Seeking Bot')"
    exit 1
fi

# Start bot in background
nohup env BOT_TOKEN="$BOT_TOKEN" CHAT_ID="$CHAT_ID" python3 "Seeking Bot" >> "$LOG_FILE" 2>&1 &
PID=$!

echo "✅ Bot started in background!"
echo "PID: $PID"
echo "Log file: $LOG_FILE"
echo ""
echo "📋 Commands:"
echo "  - View live logs:   tail -f $LOG_FILE"
echo "  - Stop bot:         pkill -f 'python.*Seeking Bot'"
echo "  - Bot status:       pgrep -f 'python.*Seeking Bot' && echo 'Running' || echo 'Stopped'"
