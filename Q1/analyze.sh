#!/bin/bash

if [ "$#" -ne 1 ]; then
  echo "Error: Please give exactly one argument"
  exit 1
fi

if [ -f "$1" ]; then
  echo "It is a file"
  wc "$1"

elif [ -d "$1" ]; then
  echo "It is a directory"
  echo "Total files:"
  find "$1" -type f | wc -l
  echo "Total .txt files:"
  find "$1" -type f -name "*.txt" | wc -l

else
  echo "Error: File or directory does not exist"
fi
