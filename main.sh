#!/bin/bash
set -e

if [[ $EUID -ne 0 ]]; then
  echo "Error: Please run as root (use sudo ./main.sh)"
  exit 1
fi

SCRIPT_DIR="$(dirname "$0")"

echo ">>> [1/4] Running OS & Firewall Setup..."
bash "$SCRIPT_DIR/1_os_setup.sh"

echo ">>> [2/4] Running RBAC Users & Permissions Setup..."
bash "$SCRIPT_DIR/2_users_rbac.sh"

echo ">>> [3/4] Running SSH Hardening..."
bash "$SCRIPT_DIR/3_ssh_hardening.sh"

echo ">>> [4/4] Running Security Log Audit..."
bash "$SCRIPT_DIR/5_log_audit.sh"

echo "=== All Server Hardening & Audit Steps Completed Successfully! ==="
