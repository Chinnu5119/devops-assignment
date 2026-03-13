#!/bin/bash
DATE=$(date +%Y-%m-%d)
BACKUP_FILE="/backups/apache_backup_${DATE}.tar.gz"
LOG_FILE="/var/log/apache_backup.log"
echo "[$(date)] Starting Apache backup..." >> $LOG_FILE
tar -czf "$BACKUP_FILE" /etc/apache2/ /var/www/html/ 2>> $LOG_FILE
if [ $? -eq 0 ]; then
    echo "[$(date)] Backup created: $BACKUP_FILE" >> $LOG_FILE
    echo "[$(date)] Verifying backup integrity..." >> $LOG_FILE
    tar -tzf "$BACKUP_FILE" >> $LOG_FILE 2>&1
    echo "[$(date)] Apache backup completed successfully." >> $LOG_FILE
else
    echo "[$(date)] ERROR: Apache backup FAILED." >> $LOG_FILE
fi
