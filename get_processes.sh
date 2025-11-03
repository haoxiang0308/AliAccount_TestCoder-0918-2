#!/bin/bash

# Script to get list of processes and save to a file with random name

# Get the list of processes
processes=$(ps aux)

# Generate a random filename in the current directory
random_filename=$(mktemp --suffix=.txt -p .)

# Save the processes to the file
echo "$processes" > "$random_filename"

echo "Process list saved to $random_filename"