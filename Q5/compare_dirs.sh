#!/bin/bash

echo "Files only in dirA:"
comm -23 <(ls dirA | sort) <(ls dirB | sort)

echo "Files only in dirB:"
comm -13 <(ls dirA | sort) <(ls dirB | sort)

echo "Files with same name but different content:"
for file in dirA/*
do
  name=$(basename "$file")
  if [ -f "dirB/$name" ]; then
    cmp -s "$file" "dirB/$name" || echo "$name"
  fi
done
