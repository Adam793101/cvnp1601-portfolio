#!/bin/bash
# Script: server-setup.sh
# Purpose: Install and enable nginx on an Ubuntu server
# Author: Adam Mohamed
# Date: 2026-12-20
# Usage: sudo bash server-setup.sh

echo "[1/4] Updating package lists..."
# refresh package lists to get current package information
sudo apt update

echo "[2/4] Installing nginx..."
# use -y so installation does not require manual confirmation
sudo apt install -y nginx

echo "[3/4] Enabling and starting nginx..."
# use --now to start nginx immediately and enable it at boot
sudo systemctl enable --now nginx

echo "[4/4] Verifying nginx..."
# check that nginx is running before reporting success
if systemctl is-active --quiet nginx; then
    echo "SUCCESS: nginx is active and running"
else
    echo "ERROR: nginx failed to start" >&2
    exit 1
fi
