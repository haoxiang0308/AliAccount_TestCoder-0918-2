#!/bin/bash

# Generate a random name using date and random characters
RANDOM_NAME=$(date +%s)_$(openssl rand -hex 4)

# Rename the R script with the random name
mv /workspace/summary_script.R /workspace/${RANDOM_NAME}.R

echo "R script saved as ${RANDOM_NAME}.R"