#!/bin/bash

# Check if source directory is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <source_directory> [destination_directory]"
  echo "If destination_directory is not provided, it defaults to ./backups"
  exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="${2:-./backups}"

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create backup directory name
BACKUP_NAME="backup_$TIMESTAMP"
DEST_PATH="$DEST_DIR/$BACKUP_NAME"

# Create the backup directory
mkdir -p "$DEST_PATH"

# Perform the copy operation
cp -r "$SOURCE_DIR"/* "$DEST_PATH/"

echo "Backup of '$SOURCE_DIR' completed successfully to '$DEST_PATH'"