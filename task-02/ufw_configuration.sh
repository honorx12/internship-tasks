#!/usr/bin/env bash
#
# ufw_configuration.sh
# A script to install UFW, enable it, configure basic rules,
# and display the resulting firewall status.
#
# Usage: sudo bash ufw_configuration.sh

set -euo pipefail

# Step 1 – Install UFW if it is not already present
if ! command -v ufw &>/dev/null; then
    echo "[*] UFW not found. Installing..."
    apt-get update -qq
    apt-get install -y -qq ufw
else
    echo "[*] UFW is already installed."
fi

# Step 2 – Allow incoming SSH connections (port 22/tcp)
# This rule is critical to prevent locking yourself out when enabling UFW remotely.
echo "[*] Allowing incoming SSH (port 22/tcp)..."
ufw allow ssh

# Step 3 – Deny incoming HTTP connections (port 80/tcp)
# Denying unencrypted web traffic helps reduce the attack surface.
echo "[*] Denying incoming HTTP (port 80/tcp)..."
ufw deny http

# Step 4 – Enable UFW
# Enabling activates all configured rules immediately.
echo "[*] Enabling UFW..."
ufw --force enable

# Step 5 – Display the current status with verbose output
echo ""
echo "[*] UFW status (verbose):"
ufw status verbose
