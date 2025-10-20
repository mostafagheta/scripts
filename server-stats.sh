#!/bin/bash

################## This script is used to get stats of your server ####################
# Author : @mostafagheta --> Github

echo "=============================="
echo "#     SERVER PERFORMANCE       #"
echo "=============================="

Cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8 "%"}')

echo "#     Cpu usage       #"
echo -e  "Total CPU Usage:  $Cpu \n"
echo "=============================="
echo "#     Memory usage       #"
free -gh | awk '/Mem:/ {printf("Total: %.2f GB\nUsed: %.2f GB\nFree: %.2f GB\nUsage: %.2f%%\n", $2, $3, $4, $3/$2*100)}'
echo "=============================="
echo "#     Disk  usage       #"
df -h / | awk 'NR==2 {printf("  Total: %s\n  Used: %s\n  Free: %s\n  Usage: %s\n", $2, $3, $4, $5)}'
echo "=============================="
echo "#     Up Time       #"
uptime -p
echo "=============================="
echo -e "#     Top 5 Processes by CPU Usage:         #\n"
ps -eo pid,user,%cpu,comm --sort=-%cpu | head -n 6
echo "=============================="
echo -e "#     Top 5 Processes by Memory Usage:      # \n"
ps -eo pid,user,%mem,comm --sort=-%mem | head -n 6
echo "=============================="
