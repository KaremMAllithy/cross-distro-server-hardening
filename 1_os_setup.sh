#!/bin/bash

if [[ -f /etc/os-release ]]; then
  source /etc/os-release
  echo "Detected OS is: $ID"
else
  echo "Cannot detect OS!"
  exit 1
fi

if [[ "$ID" == "rocky" ]]; then
  echo "Configuring Rocky Linux..."
  dnf update -y
  dnf install -y vim git curl rsync htop
  systemctl enable --now firewalld
  firewall-cmd --permanent --add-service=ssh
  firewall-cmd --reload

elif [[ "$ID" == "debian" ]]; then
  echo "Configuring Debian..."
  apt update -y
  apt install -y vim git curl rsync htop ufw
  ufw allow ssh
  ufw --force enable

else
  echo "Unsupported OS: $ID"
  exit 1
fi

echo "OS setup completed successfully!"
