#!/bin/bash

# Generate a random filename
random_name=$(mktemp XXXXXX)
output_file="${random_name}.txt"

# Get the list of processes and save to the file
ps aux > "$output_file"

echo "Process list saved to $output_file"