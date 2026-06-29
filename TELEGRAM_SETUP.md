# 🤖 Telegram Bot Setup Guide

## Step 1: Create Your Bot with @BotFather

1. Open Telegram and search for **@BotFather**
2. Start the chat and send: `/newbot`
3. BotFather will ask for:
   - **Bot name**: e.g., "MyMemeBot" or "Coin Scanner"
   - **Bot username**: e.g., "my_coin_scanner_bot" (must end with _bot)

4. **COPY THE TOKEN** - You'll get something like:
   ```
   8603690746:AAECuTPGbylpu9o7aLE4kLynYuH2XnJjC4I
   ```
   This is your **BOT_TOKEN**

## Step 2: Get Your Personal Chat ID

1. Open Telegram and search for **@userinfobot**
2. Start the chat - it will immediately show your info
3. Look for: `"id": 1148781836` (your unique ID)
   This is your **CHAT_ID**

## Step 3: Update Bot Configuration

### Option A: Quick Update (Edit Bot File)
```bash
# Open the bot file in your editor
nano "Seeking Bot"

# Find these lines at the top:
BOT_TOKEN = "8603690746:AAECuTPGbylpu9o7aLE4kLynYuH2XnJjC4I"
CHAT_ID = "1148781836"

# Replace with YOUR values
BOT_TOKEN = "YOUR_BOT_TOKEN_HERE"
CHAT_ID = "YOUR_CHAT_ID_HERE"

# Save: Ctrl+X, then Y, then Enter
```

### Option B: Using Environment Variables (Advanced)
```bash
export BOT_TOKEN="YOUR_TOKEN"
export CHAT_ID="YOUR_ID"
python3 "Seeking Bot"
```

## Step 4: Test the Connection

```bash
cd /workspaces/CoinSeekiingBot
./test
```

You should see:
```
✅ Bot authenticated: Your_Bot_Name
✅ Message sent to Telegram
```

If you see a test message in Telegram, you're good to go! ✅

## Step 5: Start the Bot

```bash
./start
```

The bot will send you a startup message in Telegram confirming it's running.

## Step 6: Verify Commands Work

Send these commands to your bot in Telegram:
```
/start     - Shows welcome + commands list
/help      - Show all available commands
/status    - Check if bot is running
/stats     - View alert statistics
/about     - About this bot
/config    - Show current settings
```

---

## 🆘 Troubleshooting

### "Telegram connection failed"
**Problem:** Bot can't reach Telegram
- ❌ Check BOT_TOKEN is correct (copy from @BotFather exactly)
- ❌ Check CHAT_ID is correct (numbers only)
- ❌ Verify internet connection

**Solution:**
```bash
./test   # Run this to check
```

### "Invalid CHAT_ID format"
**Problem:** CHAT_ID has wrong format
- ✅ Must be numbers only: `1148781836`
- ❌ Don't include quotes or extra characters

**Solution:**
```bash
# Check the value
grep "CHAT_ID = " "Seeking Bot"

# Should show: CHAT_ID = "1148781836"
```

### "Not receiving alerts"
**Problem:** Bot is running but you're not getting messages
- ✅ Check you're using YOUR chat ID (not example ID)
- ✅ Verify bot is running: `./status`
- ✅ Check logs: `./logs`

**Solution:**
```bash
./test           # Test message
./logs           # See what bot is doing
./bot stats      # Count alerts
```

### "Private Bot Token Exposed"
**IMPORTANT:** If you accidentally expose your bot token:
1. Go to @BotFather
2. Select your bot
3. Choose /revoke
4. Create new token with /newbot
5. Update the token in "Seeking Bot" file

---

## 📱 Current Configuration

**Your Setup:**
- Bot Token: Configured ✅
- Chat ID: Configured ✅
- Telegram API: Connected ✅
- Command Handling: Enabled ✅

**To Verify:**
```bash
./test      # Tests Telegram connectivity
./start     # Starts bot
./logs      # Monitor messages
```

---

## 🎯 Available Commands

Once bot is running, send these in Telegram:

| Command | What It Does |
|---------|-------------|
| `/start` | Welcome + commands list |
| `/help` | Show all commands |
| `/status` | Check bot status |
| `/stats` | Alert statistics |
| `/config` | Show settings |
| `/about` | About the bot |
| `/alerts_on` | Enable alerts |
| `/alerts_off` | Disable alerts |

---

## ✅ Setup Checklist

- [ ] Create bot with @BotFather
- [ ] Get BOT_TOKEN from BotFather
- [ ] Get CHAT_ID from @userinfobot
- [ ] Update "Seeking Bot" file with your values
- [ ] Run `./test` and see success message
- [ ] Run `./start` to start bot
- [ ] Receive startup message in Telegram
- [ ] Try `/help` command in Telegram
- [ ] See responses from bot

---

## 🚀 Next Steps

After setup is complete:
1. **Monitor actively**: `./logs`
2. **Check stats**: `./bot stats`
3. **Let it run 24/7**: `./start`
4. **Receive real-time alerts** in your Telegram!

**Questions?** Check `/help` in Telegram or `./bot help` in terminal.
