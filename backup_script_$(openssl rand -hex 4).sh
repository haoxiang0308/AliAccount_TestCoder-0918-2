#!/bin/bash

# Check if source directory is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <source_directory>"
  exit 1
fi

SOURCE_DIR="$1"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Source directory '$SOURCE_DIR' does not exist."
  exit 1
fi

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create destination directory name
BACKUP_DIR="backup_$TIMESTAMP"

# Create the backup directory
mkdir "$BACKUP_DIR"

# Perform the backup using rsync
# rsync options used:
# -a: archive mode (preserves permissions, timestamps, etc.)
# -v: verbose output
# --progress: show progress during transfer
rsync -av --progress "$SOURCE_DIR/" "$BACKUP_DIR/"

echo "Backup of '$SOURCE_DIR' completed successfully to '$BACKUP_DIR/'"