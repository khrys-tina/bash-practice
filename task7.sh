#!/bin/bash

check_number(){
  if ! [[ "$1" =~ ^[0-9]+$ ]]; then
     return 1
  elif [ "$1" -gt 10 ]; then
     return 2
  else
     return 0
  fi
}

if [ -z "$1" ]; then
   echo "Provide a number"
   exit 3
fi

check_number "$1"
status=$?


if [ $status -eq 1 ]; then
   echo "This is not a number"
elif [ $status -eq 2 ]; then
   echo "Greater than 10"
else
   echo "10 or less"
fi
