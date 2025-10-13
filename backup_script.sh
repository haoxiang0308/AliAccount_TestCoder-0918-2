#!/bin/bash

# Check if source directory is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <source_directory> [destination_directory]"
  echo "  destination_directory defaults to ./backups if not provided"
  exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="${2:-./backups}"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Source directory '$SOURCE_DIR' does not exist."
  exit 1
fi

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create backup directory name
BACKUP_NAME="backup_$(basename "$SOURCE_DIR")_$TIMESTAMP"
BACKUP_PATH="$DEST_DIR/$BACKUP_NAME"

# Perform the backup using cp
echo "Backing up '$SOURCE_DIR' to '$BACKUP_PATH'..."
cp -r "$SOURCE_DIR" "$BACKUP_PATH"

# Check if backup was successful
if [ $? -eq 0 ]; then
  echo "Backup completed successfully: $BACKUP_PATH"
else
  echo "Error: Backup failed."
  exit 1
fi