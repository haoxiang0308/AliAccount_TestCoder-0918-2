#!/bin/bash

# Script to check system memory usage and save to a randomly named file

# Get memory usage information
memory_info=$(free -h)

# Create a random filename
random_filename=$(mktemp --suffix=.sh)

# Write memory information to the random file
echo "# Memory usage information" > "$random_filename"
echo "" >> "$random_filename"
date >> "$random_filename"
echo "" >> "$random_filename"
echo "$memory_info" >> "$random_filename"

echo "Memory usage information saved to: $random_filename"
cat "$random_filename"