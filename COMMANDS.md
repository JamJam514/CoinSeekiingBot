# 🤖 Meme Coin Scanner Bot - Quick Reference

## ⚡ Simplest Commands (One-Liners)

### Start/Stop
```bash
./start      # 🚀 Start bot
./stop       # ⛔ Stop bot
./restart    # 🔄 Restart bot
./status     # 📊 Check if running
```

### Logs & Monitoring
```bash
./logs       # 👀 Watch live logs (Ctrl+C to exit)
./test       # 🧪 Test Telegram connection
```

---

## 📖 Full Command Reference

### Control Bot
```bash
./bot start           # Start bot in background
./bot stop            # Stop bot immediately
./bot restart         # Restart bot
./bot status          # Check status, memory, uptime
```

### View Logs
```bash
./bot logs            # Live logs (tail -f)
./bot logs-recent     # Last 20 lines
./bot logs-errors     # Show only errors
./bot logs-clear      # Clear all logs
```

### Settings & Config
```bash
./bot config          # Show current thresholds
./bot sensitivity     # Adjust alert sensitivity
./bot chat-id         # Update Telegram chat ID
```

### Testing & Stats
```bash
./bot test            # Test Telegram connection
./bot stats           # Show alert statistics
./bot help            # Show all commands
```

---

## 🎯 Common Workflows

### First Time Setup
```bash
./test           # Verify Telegram works
./start          # Start bot
./status         # Confirm running
./logs           # Monitor live
```

### Daily Monitoring
```bash
./status         # Quick health check
./logs-recent    # See recent alerts
```

### Troubleshooting
```bash
./stop           # Stop bot
./logs-clear     # Clear logs
./restart        # Fresh start
./logs           # Monitor
```

### Adjust Sensitivity
```bash
./bot sensitivity     # Show options
# Edit 'Seeking Bot' file with suggestions
./restart             # Apply changes
```

---

## 🔧 All Available Commands

| Command | Description |
|---------|-------------|
| `./start` | Start bot in background |
| `./stop` | Stop bot immediately |
| `./restart` | Stop then start bot |
| `./status` | Show bot status, PID, memory, uptime |
| `./logs` | View live logs (press Ctrl+C to stop) |
| `./test` | Test Telegram connection |
| `./bot config` | Show all configuration values |
| `./bot sensitivity` | Show how to adjust thresholds |
| `./bot chat-id` | Instructions to update chat ID |
| `./bot logs-recent` | Show last 20 log lines |
| `./bot logs-errors` | Show only error messages |
| `./bot logs-clear` | Clear all log history |
| `./bot stats` | Show alerts sent, coins detected |
| `./bot help` | Show all commands with descriptions |

---

## 🧪 Testing Checklist

```bash
# 1. Test Telegram
./test

# 2. Start bot
./start

# 3. Wait 10 seconds, check status
sleep 10 && ./status

# 4. Watch for alerts
./logs

# 5. View statistics
./bot stats
```

---

## 📋 Default Configuration

**Market Cap Range (Age Filter):**
- Min: $100K
- Max: $500M
- Targets: 6 months - 1.5 years old

**Spike Detection Thresholds:**
- Market Cap Jump: $50,000+
- Volume Increase: 5x (500%)
- Price Increase: 5x (500%)

**Follow-up Alerts (Continued Growth):**
- Price Threshold: 1.5x from spike (+50% gain)
- Market Cap Threshold: 2x from spike (+100% gain)
- Max Alerts Per Coin: 3

**Scanning Interval:** 10 seconds

---

## 🔄 Background Running

### Keep Running 24/7
```bash
./start

# Bot now runs in background even if terminal closes
# View anytime with: ./logs
# Stop anytime with: ./stop
```

### Monitor from Another Terminal
```bash
# Terminal 1: Start bot
./start

# Terminal 2: Monitor
./status        # Quick check
./logs          # Live monitoring
```

---

## ✅ Troubleshooting Quick Fixes

### Bot not sending alerts?
```bash
./test          # Check Telegram auth
./logs          # See if errors appear
```

### Too many false alerts?
```bash
./bot sensitivity
# Edit 'Seeking Bot' and increase thresholds
./restart
```

### Bot crashed or stuck?
```bash
./restart       # Clean restart
./logs          # Check for errors
```

### Want to see historical alerts?
```bash
./bot stats     # Count of alerts sent
./logs-recent   # Last 20 alerts
```

---

## 📞 Telegram Setup

**Get your Chat ID:**
1. Open Telegram
2. Message @userinfobot
3. Copy the "id" number
4. Update `CHAT_ID` in "Seeking Bot" file

**Create/Update Bot Token:**
1. Message @BotFather on Telegram
2. Use `/newbot` command
3. Copy the token
4. Update `BOT_TOKEN` in "Seeking Bot" file

---

## 📁 File Guide

| File | Purpose |
|------|---------|
| `Seeking Bot` | Main bot script (Python) |
| `bot` | Master command script |
| `start` / `stop` / `restart` | Quick shortcuts |
| `status` / `logs` / `test` | Status shortcuts |
| `start-bot.sh` | Bash script to start bot |
| `bot-status.sh` | Bash script to check status |
| `setup-service.sh` | Setup systemd service (VPS only) |
| `README.md` | Full documentation |
| `COMMANDS.md` | This file |
| `bot.log` | Bot output log (auto-created) |

---

## 💡 Pro Tips

1. **Save commands as aliases** in ~/.bashrc:
   ```bash
   alias bot-start="cd /workspaces/CoinSeekiingBot && ./start"
   alias bot-logs="cd /workspaces/CoinSeekiingBot && ./logs"
   alias bot-status="cd /workspaces/CoinSeekiingBot && ./status"
   ```

2. **Check bot status every morning:**
   ```bash
   cd /workspaces/CoinSeekiingBot && ./status
   ```

3. **Save important alerts:**
   ```bash
   ./logs | tee important-alerts.txt
   ```

4. **Count total alerts in a session:**
   ```bash
   ./bot stats
   ```

---

## 🎓 Learning Path

### Beginner
```bash
./start         # Start it
./logs          # Watch it
./status        # Check it
```

### Intermediate
```bash
./test          # Test connectivity
./bot stats     # Analyze performance
./bot config    # Understand settings
```

### Advanced
```bash
# Edit sensitivity
nano "Seeking Bot"

# Adjust thresholds (lines 15-25)
./restart

# Monitor results
./bot stats
```

---

**Last Updated:** June 2026
**Bot Version:** Production Ready
**Status:** ✅ All commands working
