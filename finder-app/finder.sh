#!/bin/bash

filesdir=$1
searchstr=$2

# Check arguments
if [ -z "$filesdir" ] || [ -z "$searchstr" ]; then
    echo "Usage: $0 <filesdir> <searchstr>"
    exit 1
fi

# Check if directory exists
if [ -d "$filesdir" ]; then
    echo "dir path: $filesdir"
else
    echo "Error: Directory does not exist"
    exit 1
fi

echo "search string: $searchstr"

# Count number of files containing the string
X=$(grep -rl "$searchstr" "$filesdir" | wc -l)

# Count total number of matching lines
Y=$(grep -r "$searchstr" "$filesdir" | wc -l)

echo "The number of files are $X and the number of matching lines are $Y"
