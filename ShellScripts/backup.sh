#!/bin/bash

# Backup Automation Script
# Author: Lakshay Yadav
# Roll No: 2601730289

if [ -z "$1" ]; then
    echo "Usage: $0 <source_folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
ARCHIVE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$ARCHIVE" | cut -f1)

    echo "Backup created successfully!"
    echo "Archive: $ARCHIVE"
    echo "Size: $SIZE"

    echo "$(date): Backup created: $ARCHIVE | Size: $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed."
    exit 1
fi
