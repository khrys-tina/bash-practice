#!/bin/bash

FILE="$1"

if [ -z "$FILE" ]; then
  echo "Usage: ./process_users.sh <file>"
  exit 1
fi

while read line; do
  if [[ "$line" =~ ^[a-zA-Z]+$ ]]; then
    echo "Valid username: "$line""
  else
    echo "Invalid username: "$line""
  fi
done < "$FILE"
