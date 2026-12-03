#!/bin/bash

# Author: Lakshya Shukla
# Purpose: Create a compressed folder backup

# Check whether an argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="$1"

# Check whether the folder exists
if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Folder does not exist: $SOURCE_FOLDER"
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Create backup filename
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

# Create compressed archive
tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")"

# Check backup result
if [ $? -eq 0 ]; then
    FILE_SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Backup filename: $BACKUP_FILE"
    echo "Backup size: $FILE_SIZE"

    echo "[$(date)] SUCCESS: $BACKUP_FILE ($FILE_SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."
    echo "[$(date)] FAILED: $SOURCE_FOLDER" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
