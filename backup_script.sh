#!/bin/bash

# Script to create a backup of a specified file with a random name.

if [ $# -ne 1 ]; then
    echo "Usage: $0 <file_to_backup>"
    exit 1
fi

FILE_TO_BACKUP="$1"

if [ ! -f "$FILE_TO_BACKUP" ]; then
    echo "Error: File '$FILE_TO_BACKUP' does not exist."
    exit 1
fi

# Generate a random filename for the backup using /dev/urandom and base64
BACKUP_NAME="backup_$(base64 /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 12 | head -n 1)"
BACKUP_PATH="/workspace/$BACKUP_NAME"

cp "$FILE_TO_BACKUP" "$BACKUP_PATH"

if [ $? -eq 0 ]; then
    echo "Backup created successfully: $BACKUP_PATH"
else
    echo "Error creating backup."
    exit 1
fi