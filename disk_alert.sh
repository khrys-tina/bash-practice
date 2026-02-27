#!/bin/bash

TARGET="$1"

if [ -z "TARGET" ]; then
  echo "Usage: ./disk_alert.sh <path>"
  exit 1
fi

USAGE=$(df -h "$TARGET" | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$USAGE" -gt 80 ]; then
  echo "Warning: Disk usage is ${USAGE}% on $TARGET"
else
  echo "Disk usage is OK: ${USAGE}% on $TARGET"
fi

