#!/bin/bash

set -u

BOT_DIR="/workspaces/CoinSeekiingBot"
BOT_SCRIPT="$BOT_DIR/Seeking Bot"
BOT_LOG="$BOT_DIR/bot.log"
WATCHDOG_LOG="$BOT_DIR/logs/watchdog-24h.log"
STATE_FILE="$BOT_DIR/logs/watchdog-24h.state"
RUN_SECONDS=$((24 * 60 * 60))
CHECK_EVERY_SECONDS=60
STALE_LOG_SECONDS=180

mkdir -p "$BOT_DIR/logs"

start_ts=$(date +%s)
end_ts=$((start_ts + RUN_SECONDS))

echo "[$(date -Is)] 24h watchdog started" | tee -a "$WATCHDOG_LOG"
echo "[$(date -Is)] target_end=$(date -Is -d "@$end_ts")" | tee -a "$WATCHDOG_LOG"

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

while [ "$(date +%s)" -lt "$end_ts" ]; do
  ensure_bot_running
  ensure_log_is_fresh
  report_status
  sleep "$CHECK_EVERY_SECONDS"
done

echo "[$(date -Is)] 24h watchdog finished" | tee -a "$WATCHDOG_LOG"
echo "start_ts=$start_ts" > "$STATE_FILE"
echo "end_ts=$(date +%s)" >> "$STATE_FILE"
echo "watchdog_log=$WATCHDOG_LOG" >> "$STATE_FILE"
