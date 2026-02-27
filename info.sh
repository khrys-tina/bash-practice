#!/bin/bash

USER=$(whoami)
echo "User: $USER"

DIRECTORY=$(pwd)
echo "Directory: $DIRECTORY"

FILE_COUNT=$(ls | wc -l)
echo "Files count: $FILE_COUNT"

