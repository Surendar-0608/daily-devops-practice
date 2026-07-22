# System Health Check Script

## Description
Bash script to monitor CPU, Memory and Disk usage.
Alerts when any metric exceeds threshold.
Saves report to log file with date.

## Usage
```bash
bash system_health_check.sh
```

## Thresholds
- CPU > 75% → WARNING
- Memory > 75% → WARNING  
- Disk > 80% → WARNING

## Log Location
~/logs/health_YYYYMMDD.log

## Author
Surendar
