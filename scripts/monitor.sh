#!/bin/bash

echo "================================"
echo " Linux System Monitoring Tool"
echo "================================"

echo "Current User:"
whoami

echo "Hostname:"
hostname

echo "Current Date:"
date

echo "CPU Load:"
uptime

echo "RAM Usage:"
free -h

echo "Disk Usage:"
df -h /

echo "Top 5 Processes:"
ps aux --sort=-%cpu | head -n 6

echo "================================"
echo "Disk Alert:"

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

if [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: Disk usage is ${DISK_USAGE}%"
else
    echo "Disk usage is ${DISK_USAGE}% - OK"
fi
echo "Monitoring Completed"
echo "================================"
