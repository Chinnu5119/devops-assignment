#!/bin/bash
DATE=$(date +%Y-%m-%d)
BACKUP_FILE="/backups/nginx_backup_${DATE}.tar.gz"
LOG_FILE="/var/log/nginx_backup.log"
echo "[$(date)] Starting Nginx backup..." >> $LOG_FILE
tar -czf "$BACKUP_FILE" /etc/nginx/ /usr/share/nginx/html/ 2>> $LOG_FILE
if [ $? -eq 0 ]; then
    echo "[$(date)] Backup created: $BACKUP_FILE" >> $LOG_FILE
    echo "[$(date)] Verifying backup integrity..." >> $LOG_FILE
    tar -tzf "$BACKUP_FILE" >> $LOG_FILE 2>&1
    echo "[$(date)] Nginx backup completed successfully." >> $LOG_FILE
else
    echo "[$(date)] ERROR: Nginx backup FAILED." >> $LOG_FILE
fi
