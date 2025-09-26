#!/bin/bash

# Check if source directory is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <source_directory> [destination_directory]"
  echo "If destination_directory is not provided, it defaults to ./backups"
  exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="${2:-./backups}"

# Validate source directory
if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Source directory '$SOURCE_DIR' does not exist."
  exit 1
fi

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Generate timestamp and backup folder name
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_NAME="backup_$TIMESTAMP"
DEST_PATH="$DEST_DIR/$BACKUP_NAME"

# Create the backup directory
mkdir -p "$DEST_PATH"

# Perform the copy using rsync for efficiency and robustness
# Uncomment the line below if rsync is preferred
# rsync -a "$SOURCE_DIR/" "$DEST_PATH/"

# Perform the copy using cp as a standard alternative
cp -r "$SOURCE_DIR" "$DEST_PATH"

echo "Backup of '$SOURCE_DIR' completed successfully to '$DEST_PATH'"