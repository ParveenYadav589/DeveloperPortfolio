#!/bin/bash
# Author: Parveen Yadav
# Roll No: 2601730301

echo "======================================"
echo " SYSTEM INFORMATION REPORT"
echo " Name: Parveen Yadav"
echo " Roll No: 2601730301"
echo " Date: $(date)"
echo "======================================"

echo ""
echo "CPU INFORMATION:"
lscpu | grep -E 'Model name|CPU\(s\)' | head -2

echo ""
echo "MEMORY INFORMATION:"
free -h | awk 'NR==2 {print "Total Memory: "$2 "\nUsed Memory: "$3}'

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE:"
ps aux --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
