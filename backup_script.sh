#!/bin/bash

# Check if source directory is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <source_directory> [destination_directory]"
  exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="${2:-/tmp/backups}" # Default destination is /tmp/backups

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create backup folder name
BACKUP_NAME="backup_$TIMESTAMP"
BACKUP_PATH="$DEST_DIR/$BACKUP_NAME"

# Create the backup directory
mkdir -p "$BACKUP_PATH"

# Perform the copy
cp -r "$SOURCE_DIR"/* "$BACKUP_PATH/"

echo "Backup completed: $SOURCE_DIR -> $BACKUP_PATH"