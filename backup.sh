#!/bin/bash

# backup.sh - The Most Useless Backup Script Ever
# Author: ChatGPT
# Purpose: To make you feel productive without actually being productive

echo "==================================="
echo "    SUPER SERIOUS BACKUP SYSTEM    "
echo "==================================="
echo ""

# Pretend to check for backup directory
BACKUP_DIR="./backups"
echo "[1/7] Checking backup directory..."
sleep 1

if [ ! -d "$BACKUP_DIR" ]; then
    echo "     Creating backup directory (just for show)..."
    mkdir -p "$BACKUP_DIR"
    sleep 1
else
    echo "     Backup directory exists. How boring."
    sleep 1
fi

# Generate a fake timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
echo "[2/7] Generating timestamp: $TIMESTAMP"
sleep 1

# Pretend to calculate size
echo "[3/7] Calculating size of files to backup..."
for i in {1..5}; do
    echo -n "     Progress: ["
    for j in $(seq 1 $i); do echo -n "#"; done
    for j in $(seq $i 4); do echo -n "."; done
    echo "] $((i*20))%"
    sleep 0.5
done

# Create a dummy backup file
echo "[4/7] Creating backup archive..."
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"
echo "     This is a fake backup file - nothing to see here!" > "$BACKUP_FILE"
echo "     Created on: $(date)" >> "$BACKUP_FILE"
echo "     Backup size: 0 bytes (impressive, right?)" >> "$BACKUP_FILE"
sleep 1

# Log the backup (even though nothing happened)
echo "[5/7] Writing to backup log..."
LOG_FILE="$BACKUP_DIR/backup.log"
echo "$(date) - Backup $TIMESTAMP completed (0 files backed up, 0 bytes transferred)" >> "$LOG_FILE"
sleep 1

# Verify the backup (this should be quick)
echo "[6/7] Verifying backup integrity..."
if [ -f "$BACKUP_FILE" ]; then
    echo "     Verification successful! File exists. That's all we check."
else
    echo "     Verification failed! But we won't do anything about it."
fi
sleep 1

# Final summary
echo "[7/7] Generating backup summary..."
echo ""
echo "==================================="
echo "          BACKUP COMPLETE          "
echo "==================================="
echo "Status: ✅ Success (probably)"
echo "Files backed up: 0"
echo "Data transferred: 0 bytes"
echo "Time wasted: ~10 seconds"
echo "Location: $BACKUP_DIR"
echo "Log file: $LOG_FILE"
echo ""
echo "Thanks for using the world's least effective backup solution!"
echo "Remember: Real backups are overrated anyway."
echo ""

# Easter egg - sometimes give "helpful" advice
if [ $((RANDOM % 5)) -eq 0 ]; then
    echo "💡 Pro tip: If you want real backups, try using 'cp' or 'rsync'."
    echo "   But why would you do that when this script exists?"
    echo ""
fi
