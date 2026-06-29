# 🚀 Meme Coin Scanner Bot

Actively scans for **pump spikes** in established Solana coins (6 months - 1.5 years old) and **tracks continued growth**.

## 📋 Quick Commands

### Start/Stop Bot
```bash
./start          # Start bot in background
./stop           # Stop bot immediately
./restart        # Restart bot
./status         # Check if bot is running
```

### View Logs
```bash
./logs           # View live logs (press Ctrl+C to exit)
./logs-recent    # Show last 20 lines
./logs-errors    # Show only errors
```

### Configuration
```bash
./config         # Show current settings
./set-chat-id    # Update Telegram chat ID
./set-token      # Update bot token
./set-interval   # Change scan interval
```

### Advanced
```bash
./test           # Test Telegram connection
./clear-history  # Clear coin tracking history
./stats          # Show bot statistics
./help           # Show all commands
```

## ⚙️ Configuration

### Alert Thresholds
Edit the bot file to adjust sensitivity:
- **Market Cap Spike:** $50,000+ (line ~16)
- **Volume Spike:** 5x increase (line ~17)
- **Price Spike:** 5x increase (line ~18)
- **Coin Age Range:** $100K-$500M market cap (line ~22-23)

### Telegram Setup
1. Create bot: Message [@BotFather](https://t.me/BotFather) → `/newbot`
2. Get your ID: Message [@userinfobot](https://t.me/userinfobot)
3. Update `CHAT_ID` in bot file

## 🔥 What It Does

1. **Scans Every 10 Seconds** - Actively monitors established coins
2. **Detects 3 Spike Types:**
   - Market Cap Jump (+$50K)
   - Volume Explosion (5x)
   - Price Pump (5x)
3. **Tracks Continued Growth** - Alerts if coins keep rising after spike
4. **Filters by Age** - Only alerts on coins 6-18 months old

## 📊 Example Alerts

```
🔥 AGED COIN SPIKE DETECTED! 🔥
💰 Coin Name (SYMBOL)
Price: $X.XX
Current Market Cap: $X.XXM
📈 Market Cap Jumped: +$50K (+0.6%)

📈 COIN CONTINUES TO RISE! 📈
Price Spike: +50% gain since alert
Market Cap: 2x from spike
```

## 🛠️ Troubleshooting

**Bot not sending Telegram messages:**
```bash
./test  # Check connection
# If fails, verify CHAT_ID and BOT_TOKEN
```

**Bot not detecting coins:**
```bash
./logs  # View real-time logs
# Check if market cap is $100K-$500M range
```

**Too many alerts:**
- Adjust `MCAP_SPIKE_THRESHOLD` to higher value
- Adjust `VOLUME_SPIKE_THRESHOLD` to higher multiplier
- Adjust `PRICE_SPIKE_THRESHOLD` to higher multiplier

## 📁 Files

- `Seeking Bot` - Main bot script
- `start-bot.sh` - Start bot in background
- `bot-status.sh` - Check bot status
- `setup-service.sh` - Setup systemd service

## 🚀 Running 24/7

### Option 1: Background Process (Easiest)
```bash
./start
```

### Option 2: Screen Session
```bash
screen -S bot python3 "Seeking Bot"
# Press Ctrl+A then D to detach
# screen -r bot  # to reattach
```

### Option 3: Systemd Service (VPS)
```bash
sudo bash setup-service.sh
# View logs: sudo journalctl -u meme-coin-bot -f
```

## 📞 Support

Bot Token: `@BotFather` on Telegram
Chat ID: `@userinfobot` on Telegram
