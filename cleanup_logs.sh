#!/bin/bash

DIRECTORY="$1"
DAYS="$2"

if [ -z "$DIRECTORY" ] || [ -z "$DAYS" ]; then
  echo "Usage: ./cleanup_logs.sh <directory> <days>"
  exit 1
fi

find "$DIRECTORY" -type f -name "*.log" -mtime +"$DAYS" | while read file; do
  rm "$file"
  echo "Deleted: $file"
done
