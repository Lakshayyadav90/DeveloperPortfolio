#!/bin/bash
# Author: <Your Name> (Roll No: <Your Roll Number>)
# Description: Compresses a target folder into a timestamped backup archive.

# 1. Check if argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="$1"

# 2. Check if directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Directory '$SOURCE_DIR' does not exist."
    exit 1
fi

# 3. Create backup directory and timestamped filename
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

# 4. Compress folder
tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")" 2>/dev/null

if [ $? -eq 0 ]; then
    FILE_SIZE=$(du -h "$ARCHIVE_PATH" | cut -f1)
    echo "Success: Backup created -> $ARCHIVE_NAME (Size: $FILE_SIZE)"
    echo "[$TIMESTAMP] SUCCESS: Backed up '$SOURCE_DIR' to '$ARCHIVE_PATH' ($FILE_SIZE)" >> "$LOG_FILE"
else
    echo "Error: Backup failed."
    echo "[$TIMESTAMP] FAILED: Could not back up '$SOURCE_DIR'" >> "$LOG_FILE"
    exit 1
fi
