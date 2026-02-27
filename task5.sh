#!/bin/bash

if [ -z "$1" ]; then 
   echo "Please provide a number"
elif ! [[ "$1" =~ ^[0-9]+$ ]]; then
   echo "This is not a number"
elif [ "$1" -gt 10 ]; then
  echo "Number is greater than 10"
else 
  echo "Number is 10 or less"
fi

