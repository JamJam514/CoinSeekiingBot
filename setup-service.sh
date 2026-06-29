#!/bin/bash

# Setup script for Meme Coin Scanner Bot

echo "🤖 Setting up Meme Coin Scanner Bot as a service..."

# Copy service file to systemd
sudo cp /workspaces/CoinSeekiingBot/meme-coin-bot.service /etc/systemd/system/

# Reload systemd daemon
sudo systemctl daemon-reload

# Enable the service (auto-start on boot)
sudo systemctl enable meme-coin-bot.service

# Start the service
sudo systemctl start meme-coin-bot.service

echo "✅ Bot service installed and started!"
echo ""
echo "📋 Useful commands:"
echo "  - View logs:        sudo journalctl -u meme-coin-bot -f"
echo "  - Stop bot:         sudo systemctl stop meme-coin-bot"
echo "  - Restart bot:      sudo systemctl restart meme-coin-bot"
echo "  - Check status:     sudo systemctl status meme-coin-bot"
echo "  - Disable on boot:  sudo systemctl disable meme-coin-bot"
