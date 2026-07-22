#! /bin/bash
# Script: Backup automation
# Author: Surendar
#

BACKUP_DIR=~/backup
LOG_FILE=~/logs/backup.log
SOURCE=/etc/mysql

mkdir -p $BACKUP_DIR
mkdir -p ~/logs


# Create Backup
sudo tar -czvf $BACKUP_DIR/backup_MySql_$(date +%Y%m%d).tar.gz $SOURCE

# Delete old backups (older than 7days)
find $BACKUP_DIR -name "*.tar.gz" -mtime +7 -delete


# show backup size

SIZE=$(du -sh $BACKUP_DIR/backup_MySql_$(date +%Y%m%d).tar.gz | cut -f1)
echo "Backup Size: $SIZE"



# Log activity

echo "$(date) | Source: $SOURCE | Size: $SIZE | Status: SUCCESS" >> $LOG_FILE
echo "Log saved to $LOG_FILE"
echo "====== backup Complete ====="


