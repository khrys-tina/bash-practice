#!/bin/bash

SOURCE_DIR="$1"
BACKUP_DIR="$2"

if [ -z "$SOURCE_DIR" ] || [ -z "$BACKUP_DIR" ]; then
  echo "Usage: ./backup.sh <source_dir> <backup_dir>"
  exit 1
fi

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-S")
BACKUP_FILE="backup_$TIMESTAMP.tar.gz"

tar -czf "$BACKUP_DIR/$BACKUP_FILE" "$SOURCE_DIR"

echo "Backup created: $BACKUP_DIR/$BACKUP_FILE"
