#!/bin/bash

# Author: Lakshya Shukla
# Purpose: Generate system information report

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Lakshya Shukla"
echo "Roll Number: 2601730099"
echo "Date: $(date)"
echo

echo "---------- CPU INFORMATION ----------"

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {print $2; exit}' | xargs)
CPU_CORES=$(lscpu | awk -F: '/^CPU\(s\)/ {print $2; exit}' | xargs)

echo "CPU Model: $CPU_MODEL"
echo "Number of Cores: $CPU_CORES"
echo

echo "---------- MEMORY INFORMATION ----------"

free -h | awk '/^Mem:/ {
    print "Total Memory:", $2
    print "Used Memory:", $3
}'

echo

echo "---------- TOP 3 PROCESSES BY CPU ----------"

ps aux --sort=-%cpu | head -4

echo
echo "======================================"
echo "Report generated successfully."
echo "======================================"
