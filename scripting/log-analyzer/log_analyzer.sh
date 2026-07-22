#!/bin/bash
# Script: Log Analyzer
# Author: Surendar


LOG_FILE=/var/log/syslog
REPORT=~/logs/log_report_$(date +%Y%m%d).txt

echo "==== Log Analyzer Report ===="
echo "Date: $(date)"
echo "Analyzing: $LOG_FILE"
echo "============================="

# 1. Count total eerrors
ERROR_COUNT=$(grep -i "error" $LOG_FILE | wc -l)

# 2. Count total warnings
WARN_COUNT=$(grep -i "warn" $LOG_FILE | wc -l)

# 3. Top 5 services with errors
SERVICES=$(grep -i "error" $LOG_FILE | awk '{print $3}' | sort | uniq -c | sort -rn | head -5)

# 4. Save to REPORT file
 
 echo "Total Errors: $ERROR_COUNT" 
 echo "Total Warnings: $WARN_COUNT" 
 echo "--- Top 5 Services with Errors ---"
 echo "$SERVICES"
 
 mkdir -p ~/logs

 {
echo "=== Log Analyzer Report ==="
echo "Date: $(date)"
echo "Total Errors: $ERROR_COUNT"
echo "Total Warning: $WARN_COUNT"
echo "---- Top 5 Services ----"
echo "$SERVICES"
echo " =========================="
} >> $REPORT

echo "Report saved to $REPORT"



