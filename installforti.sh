#!/bin/bash

# === FortiClientVPN Installation Script for macOS (Local .pkg + fccconfig import) ===

LOCAL_PKG_PATH="./Install.pkg"      # <-- Update this
#CONFIG_FILE_PATH="/Users/viktor/Documents/ListasafnVPN/listasafn.xml"      # <-- Update this


#FCCCONFIG_BIN="/Library/Application support/Fortinet/forticlient/bin/fcconfig"

echo "=== FortiClientVPN Installation Script faor macOS ==="

# 1. Check if local PKG exists
echo "[1/4] Checking local installer package..."
if [[ ! -f "$LOCAL_PKG_PATH" ]]; then
    echo "Error: Installer package not found at $LOCAL_PKG_PATH"
    exit 1
fi

# 2. Install the PKG
refreshPermissions () {
    local pid="${1}"

    while kill -0 "${pid}" 2> /dev/null; do
        sudo -v
        sleep 10
    done
}

refreshPermissions "$$" &
echo "[2/4] Installing FortiClient VPN..."
sudo installer -pkg "$LOCAL_PKG_PATH" -target /
if [[ $? -ne 0 ]]; then
    echo "Error: Installation failed."
    exit 1
fi

# 3. Import configuration using fccconfig

cd "/Library/Application Support/Fortinet/FortiClient/bin"
sudo ./FCConfig -m all -f /Users/viktor/Documents/ListasafnVPN/listasafn.xml -o import
# 4. Done
echo "[4/4] Installation and configuration completed."
echo "You can now launch FortiClient VPN from the Applications folder."

exit 0
