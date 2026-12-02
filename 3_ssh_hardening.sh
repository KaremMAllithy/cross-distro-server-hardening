#!/bin/bash

if [[ $EUID -ne 0 ]]; then
  echo "Error: Please run as root (use sudo)"
  exit 1
fi

SSHD_CONFIG="/etc/ssh/sshd_config"

cp "$SSHD_CONFIG" "${SSHD_CONFIG}.bak_$(date +%F)"

sed -i 's/^#*PermitRootLogin.*/PermitRootLogin no/' "$SSHD_CONFIG"

if sshd -t; then
  systemctl restart sshd || systemctl restart ssh
  echo "SSH hardened and restarted successfully!"
else
  echo "Error in sshd_config! Restoring backup..."
  cp "${SSHD_CONFIG}.bak_$(date +%F)" "$SSHD_CONFIG"
  exit 1
fi
