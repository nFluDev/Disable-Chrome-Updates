#!/bin/bash

# Script to disable Google Software Update by removing its contents
# and revoking all ownership and permissions.

echo "🔹 Cleaning /Library/Google/GoogleSoftwareUpdate..."
sudo rm -rf /Library/Google/GoogleSoftwareUpdate/* 2>/dev/null

echo "🔹 Cleaning ~/Library/Google/GoogleSoftwareUpdate..."
rm -rf ~/Library/Google/GoogleSoftwareUpdate/* 2>/dev/null

echo "🔹 Changing ownership and permissions..."

# Lock /Library/Google/GoogleSoftwareUpdate
if [ -d "/Library/Google/GoogleSoftwareUpdate" ]; then
  # Change owner to nobody and group to nogroup
  sudo chown nobody:nogroup /Library/Google/GoogleSoftwareUpdate
  # Remove all read/write/execute permissions
  sudo chmod 000 /Library/Google/GoogleSoftwareUpdate
fi

# Lock ~/Library/Google/GoogleSoftwareUpdate
if [ -d "$HOME/Library/Google/GoogleSoftwareUpdate" ]; then
  sudo chown nobody:nogroup "$HOME/Library/Google/GoogleSoftwareUpdate"
  sudo chmod 000 "$HOME/Library/Google/GoogleSoftwareUpdate"
fi

# Lock /Library/Google
if [ -d "/Library/Google" ]; then
  sudo chown nobody:nogroup /Library/Google
  sudo chmod 000 /Library/Google
fi

# Lock ~/Library/Google
if [ -d "$HOME/Library/Google" ]; then
  sudo chown nobody:nogroup "$HOME/Library/Google"
  sudo chmod 000 "$HOME/Library/Google"
fi

echo "✅ Google Software Update has been disabled."

