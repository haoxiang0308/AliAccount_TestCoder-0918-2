#!/bin/bash

# Backup script that creates a timestamped backup of a directory

# Check if source directory is provided as argument
if [ $# -eq 0 ]; then
    echo "Usage: $0 <source_directory> [destination_directory]"
    echo "If destination_directory is not provided, backups will be created in ./backups"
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

# Generate timestamp for backup folder name
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_NAME="backup_$(basename "$SOURCE_DIR")_$TIMESTAMP"
BACKUP_PATH="$DEST_DIR/$BACKUP_NAME"

# Create the backup directory
mkdir -p "$BACKUP_PATH"

# Copy the contents of source directory to backup directory
cp -r "$SOURCE_DIR"/* "$BACKUP_PATH/"

# Check if copy was successful
if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Source: $SOURCE_DIR"
    echo "Destination: $BACKUP_PATH"
else
    echo "Error: Backup failed!"
    exit 1
fi