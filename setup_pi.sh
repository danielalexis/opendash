#!/bin/bash

# Setup script for Raspberry Pi CAN interface
# Assumes a MCP2515 based CAN hat (like Waveshare or RS485 CAN HAT)

# 1. Enable SPI and CAN overlay in /boot/config.txt
# You might need to add:
# dtparam=spi=on
# dtoverlay=mcp2515-can0,oscillator=16000000,interrupt=25
# dtoverlay=spi-bcm2835-overlay

echo "Setting up can0 interface..."

# 2. Load modules
sudo modprobe can
sudo modprobe can_raw
sudo modprobe mcp251x

# 3. Bring up interface (500kbps is standard for many vehicles)
sudo ip link set can0 up type can bitrate 500000

# 4. Check status
ifconfig can0

echo "Setup complete. You can test with: candump can0"
