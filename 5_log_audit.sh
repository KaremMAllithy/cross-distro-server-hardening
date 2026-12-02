#!/bin/bash

if [[ $EUID -ne 0 ]]; then
  echo "Error: Please run as root (use sudo)"
  exit 1
fi

# تحديد ملف اللوج على حسب التوزيعة
if [[ -f /var/log/secure ]]; then
  LOG_FILE="/var/log/secure"
elif [[ -f /var/log/auth.log ]]; then
  LOG_FILE="/var/log/auth.log"
else
  echo "No authentication log file found!"
  exit 1
fi

echo "=== Top 10 Failed SSH Login IPs (from $LOG_FILE) ==="
grep "Failed password" "$LOG_FILE" \
  | grep -oE '[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' \
  | sort \
  | uniq -c \
  | sort -nr \
  | head -n 10
