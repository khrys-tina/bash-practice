#!/bin/bash
for file in *.txt; do
   echo " Found file: $file "
done

count=1
while [ "$count" -le 5 ]; do
  echo $count
  count=$((count+1))
done
