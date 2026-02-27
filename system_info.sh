#!/bin/bash

USER=$(whoami)
HOST=$(hostname)
DATE=$(date +"%Y-%m-%d-%H-%M-%S")
MEMORY=$(free -m | awk '/^Mem:/ {print $4}')
PROCESS=$(ps aux | wc -l)

echo "User: $USER"
echo "Hostname: $HOST"
echo "Date: $DATE"
echo "Free Memory: $MEMORY MB"
echo "Processes: $PROCESS"
