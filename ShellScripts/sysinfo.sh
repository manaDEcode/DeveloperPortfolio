#!/bin/bash
# Author: Mana Singh
# Description: Prints a formatted system information report

NAME="Mana Singh"
ROLL="2601201034"

echo "=============================================="
echo " $NAME | $ROLL | $(date)"
echo "=============================================="

echo
echo "--- CPU ---"
echo "Model: $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2}')"
echo "Cores: $(nproc)"

echo
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2 "   Used: " $3}'

echo
echo "--- Top 3 Processes by CPU ---"
ps aux --sort=-%cpu | head -4 | tail -3 | awk '{print $11, "(CPU: " $3 "%)"}'

echo
echo "Report generated successfully."
