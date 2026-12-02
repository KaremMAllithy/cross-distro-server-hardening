#!/bin/bash

BACKUP_FILE="/tmp/etc_backup_$(date +%F).tar.gz"
DEST="karimd@192.168.122.182:/home/karimd/backups/"


tar -czf "$BACKUP_FILE" /etc 2>/dev/null

ssh karimd@192.168.122.182 "mkdir -p /home/karimd/backups"
rsync -avz "$BACKUP_FILE" "$DEST"

rm -f "$BACKUP_FILE"

echo "Backup completed and synced to Debian!"
