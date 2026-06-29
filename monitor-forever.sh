#!/bin/bash

set -u

BOT_DIR="/workspaces/CoinSeekiingBot"
BOT_LOG="$BOT_DIR/bot.log"
WATCHDOG_LOG="$BOT_DIR/logs/watchdog-forever.log"
CHECK_EVERY_SECONDS=60
STALE_LOG_SECONDS=180

mkdir -p "$BOT_DIR/logs"

echo "[$(date -Is)] forever watchdog started" | tee -a "$WATCHDOG_LOG"

restart_bot() {
  echo "[$(date -Is)] restarting bot" | tee -a "$WATCHDOG_LOG"
  "$BOT_DIR/restart" >> "$WATCHDOG_LOG" 2>&1
}

ensure_bot_running() {
  if ! pgrep -f "python.*Seeking Bot" >/dev/null; then
    echo "[$(date -Is)] bot process missing" | tee -a "$WATCHDOG_LOG"
    restart_bot
  fi
}

ensure_log_is_fresh() {
  if [ ! -f "$BOT_LOG" ]; then
    echo "[$(date -Is)] bot.log missing; will restart" | tee -a "$WATCHDOG_LOG"
    restart_bot
    return
  fi

  now=$(date +%s)
  mtime=$(stat -c %Y "$BOT_LOG" 2>/dev/null || echo 0)
  age=$((now - mtime))
  if [ "$age" -gt "$STALE_LOG_SECONDS" ]; then
    echo "[$(date -Is)] bot.log stale (${age}s old); restarting" | tee -a "$WATCHDOG_LOG"
    restart_bot
  fi
}

report_status() {
  pid=$(pgrep -f "python.*Seeking Bot" | tr '\n' ' ')
  alerts=$(grep -c "✅ Message sent" "$BOT_LOG" 2>/dev/null || true)
  echo "[$(date -Is)] healthy pid=${pid:-none} alerts=${alerts}" | tee -a "$WATCHDOG_LOG"
}

while true; do
  ensure_bot_running
  ensure_log_is_fresh
  report_status
  sleep "$CHECK_EVERY_SECONDS"
done
