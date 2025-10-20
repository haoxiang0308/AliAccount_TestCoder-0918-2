#!/bin/bash

# Function to backup a directory to a timestamped folder
backup_directory() {
    # Check if source directory is provided
    if [ $# -ne 2 ]; then
        echo "Usage: backup_directory <source_directory> <destination_base_directory>"
        exit 1
    fi

    SOURCE_DIR="$1"
    DEST_BASE_DIR="$2"

    # Check if source directory exists
    if [ ! -d "$SOURCE_DIR" ]; then
        echo "Error: Source directory '$SOURCE_DIR' does not exist."
        exit 1
    fi

    # Create destination base directory if it doesn't exist
    mkdir -p "$DEST_BASE_DIR"

    # Generate timestamp for the backup folder
    TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
    BACKUP_DIR="$DEST_BASE_DIR/backup_$TIMESTAMP"

    # Create the backup directory
    mkdir -p "$BACKUP_DIR"

    # Perform the backup using rsync for efficiency
    echo "Backing up '$SOURCE_DIR' to '$BACKUP_DIR'..."
    rsync -av --progress "$SOURCE_DIR/" "$BACKUP_DIR/"

    if [ $? -eq 0 ]; then
        echo "Backup completed successfully!"
        echo "Backup location: $BACKUP_DIR"
    else
        echo "Backup failed!"
        exit 1
    fi
}

# Example usage (uncomment the next line to use)
# backup_directory "/path/to/source" "/path/to/backup/location"