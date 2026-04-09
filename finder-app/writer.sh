#!/bin/bash

writefile=$1
writestr=$2

# Check arguments
if [ -z "$writefile" ] || [ -z "$writestr" ]; then
    echo "Error: Missing arguments"
    exit 1
fi

# Create directory path if it doesn't exist
dirpath=$(dirname "$writefile")
mkdir -p "$dirpath"

# Create/overwrite file with content
if echo "$writestr" > "$writefile"; then
    echo "File created successfully"
else
    echo "Error: Could not create file"
    exit 1
fi
