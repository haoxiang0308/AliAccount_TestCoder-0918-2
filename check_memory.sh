#!/bin/bash

# Script to check system memory usage and display it

echo "Checking system memory usage..."
free -h

# Optionally, save the output to a file with a random name
RANDOM_FILENAME="memory_usage_$(date +%s).txt"
echo "Saving output to $RANDOM_FILENAME..."
free -h > "$RANDOM_FILENAME"

echo "Memory usage saved to $RANDOM_FILENAME"