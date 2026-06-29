#!/bin/bash

# Bot status and management script

BOT_PROCESS="python.*Seeking Bot"
PID=$(pgrep -f "$BOT_PROCESS")

if [ -z "$PID" ]; then
    echo "❌ Bot is NOT running"
    echo ""
    echo "To start the bot, run:"
    echo "  bash /workspaces/CoinSeekiingBot/start-bot.sh"
else
    echo "✅ Bot is RUNNING"
    echo "PID: $PID"
    echo "Command: $(ps -p $PID -o cmd= --no-headers)"
    echo ""
    echo "Memory usage:"
    ps -p $PID -o rss=,vsz= --no-headers | awk '{print "  RSS: " $1/1024 " MB, VSZ: " $2/1024 " MB"}'
    echo ""
    echo "Started: $(ps -p $PID -o lstart= --no-headers)"
    echo ""
    echo "Uptime:"
    ps -p $PID -o etime= --no-headers
fi

echo ""
echo "📊 Telegram Alerts sent:"
grep "✅ Message sent" /workspaces/CoinSeekiingBot/bot.log 2>/dev/null | wc -l
