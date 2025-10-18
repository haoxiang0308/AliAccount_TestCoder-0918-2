#!/bin/bash

# Check if source directory is provided as argument
if [ $# -ne 2 ]; then
    echo "Usage: $0 <source_directory> <destination_directory>"
    exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="$2"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist."
    exit 1
fi

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Generate timestamp for backup folder name
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_DIR="$DEST_DIR/backup_$TIMESTAMP"

# Create the backup directory
mkdir -p "$BACKUP_DIR"

# Perform the backup using rsync for efficiency
echo "Backing up '$SOURCE_DIR' to '$BACKUP_DIR'..."
rsync -av --progress "$SOURCE_DIR/" "$BACKUP_DIR/"

# Check if backup was successful
if [ $? -eq 0 ]; then
    echo "Backup completed successfully to: $BACKUP_DIR"
else
    echo "Backup failed!"
    exit 1
fi