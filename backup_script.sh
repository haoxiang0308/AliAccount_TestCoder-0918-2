#!/bin/bash

# Check if source directory is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <source_directory> [destination_directory]"
  exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="${2:-./backups}" # Default to ./backups if not specified

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create destination backup folder name
BACKUP_DIR_NAME="backup_$(basename "$SOURCE_DIR")_$TIMESTAMP"
DEST_PATH="$DEST_DIR/$BACKUP_DIR_NAME"

# Perform the backup using tar
echo "Backing up $SOURCE_DIR to $DEST_PATH..."
tar -czf "$DEST_PATH.tar.gz" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"

if [ $? -eq 0 ]; then
  echo "Backup completed successfully: $DEST_PATH.tar.gz"
else
  echo "Backup failed!"
  exit 1
fi
