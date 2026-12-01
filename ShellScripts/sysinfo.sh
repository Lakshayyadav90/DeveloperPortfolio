#!/bin/bash

# System Information Report
# Author: Lakshay Yadav
# Roll No: YOUR_ROLL_NUMBER
# Date: 01-12-2026

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "CPU Model:"
lscpu | grep "Model name" | head -1

echo ""
echo "CPU Cores:"
lscpu | grep "^Core(s) per socket"

echo ""
echo "Total Memory:"
free -h | awk '/Mem:/ {print $2}'

echo "Used Memory:"
free -h | awk '/Mem:/ {print $3}'

echo ""
echo "Top 3 CPU Processes:"
ps aux --sort=-%cpu | head -4

echo ""
echo "======================================"
echo "Report generated successfully."
echo "======================================"
#!/bin/bash
# Author: <Your Name> (Roll No: <Your Roll Number>)
# Description: Generates a formatted system information report.

echo "============================================================"
echo "Name: LakshayYadav | Roll No: 2601730289 | Date: $(date)"
echo "============================================================"

CPU_MODEL=$(lscpu | grep "Model name:" | sed 's/Model name:[[:space:]]*//')
CPU_CORES=$(nproc)
echo "CPU Model      : $CPU_MODEL"
echo "CPU Cores      : $CPU_CORES"

MEM_INFO=$(free -h | awk '/^Mem:/ {print "Total: " $2 ", Used: " $3}')
echo "Memory Usage   : $MEM_INFO"

echo "------------------------------------------------------------"
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo "============================================================"
echo "Report generated successfully."
