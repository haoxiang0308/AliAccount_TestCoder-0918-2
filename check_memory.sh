#!/bin/bash

# Script to check system memory usage and save output to a file

# Get memory information using the 'free' command and save it to a temporary file
MEMORY_INFO_FILE=$(mktemp --suffix=.meminfo.txt)
free -h > "$MEMORY_INFO_FILE"

# Display the memory information
echo "Current memory usage:"
cat "$MEMORY_INFO_FILE"

# Optionally, you can move the temporary file to a specific location or rename it
# For example, to save it in the current directory with a more descriptive name:
FINAL_OUTPUT_FILE="memory_usage_$(date +%Y%m%d_%H%M%S).txt"
mv "$MEMORY_INFO_FILE" "$FINAL_OUTPUT_FILE"
echo "Memory information saved to: $FINAL_OUTPUT_FILE"
