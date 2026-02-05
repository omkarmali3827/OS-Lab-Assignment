#!/bin/bash

if [ "$#" -ne 1 ]; then
  echo "Usage: ./log_analyze.sh logfile"
  exit 1
fi

if [ ! -r "$1" ]; then
  echo "Error: File not readable"
  exit 1
fi

date=$(date +%Y-%m-%d)
report="logsummary_$date.txt"

echo "Total entries: $(wc -l < "$1")" > $report
echo "INFO count: $(grep -c INFO "$1")" >> $report
echo "WARNING count: $(grep -c WARNING "$1")" >> $report
echo "ERROR count: $(grep -c ERROR "$1")" >> $report
echo "Most recent ERROR:" >> $report
grep ERROR "$1" | tail -1 >> $report

cat $report
