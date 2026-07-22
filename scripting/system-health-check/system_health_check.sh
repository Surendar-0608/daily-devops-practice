#!/bin/bash
# Script: System Health Check
# Author: Surendar
# Date: $(date)

echo "===== System Health Check ===="
echo "Date $(date)"
echo "=============================="

#1. Check CPU Usage

CPU=$( top -bn1 | grep "Cpu" | awk '{print $2}' | cut -d. -f1)

echo "CPU Usage : $CPU"

#2. Check Memory Usage

MEM=$(free -m | awk 'NR==2{printf "%.1f", $3/$2*100}' | cut -d. -f1)

echo "MEM Usage : $MEM"

#3. Check Disk usage 

DISK=$(df -h / | awk 'NR==2{print $5}' | tr -d '%')

echo "DISK Usage : $DISK"

#4. If CPU > 80% -> warninig

if [ $CPU -gt 75 ]; then
	echo -e  "WARNING: CPU High! $CPU%";
else
	echo "CPU Normal: $CPU%"
fi


if [ $MEM -gt 75 ]; then
    echo "WARNING: Memory High! $MEM%"
else
    echo "Memory Normal: $MEM%"
fi

# Disk Warning
if [ $DISK -gt 80 ]; then
    echo "WARNING: Disk High! $DISK%"
else
    echo "Disk Normal: $DISK%"
fi

#5. Save to log file

mkdir -p ~/logs

echo "CPU: $CPU% | MEM: $MEM% | DISK: $DISK" >> ~/logs/health_$(date +%Y%m%d).log
echo "log saved to ~/logs/health_$(date +%Y%m%d).log"


