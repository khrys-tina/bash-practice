#!/bin/bash

SERVICE="$1"

service_inspect(){
  if systemctl is-active --quiet "$1"; then
    echo "Service is running"
  else
    echo "Service is down"
    sudo systemctl restart "$1"

    if systemctl is-active --quiet "$1"; then
       echo "Service restarted succesfully "
    else
       echo "Failed to restart service"
       exit 2
    fi
  fi
}

if [ -z "$1" ]; then
   echo "Provide service name"
   exit 1
else
  service_inspect "$SERVICE"
fi

