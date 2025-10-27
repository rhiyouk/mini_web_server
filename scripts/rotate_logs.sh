#!/bin/bash
# ========================================
# Script : rotate_logs.sh
# Objectif : Archiver les logs et les vider
# ========================================
BASE_PATH="$HOME/mini_web_server"
LOGS_DIR="$BASE_PATH/logs"
BACKUP_DIR="$BASE_PATH/backups"
DATE=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_NAME="logs_$DATE.tar.gz"

# Créer un nouvel archive de sauvegarde
tar -czf "$BACKUP_DIR/$ARCHIVE_NAME" -C "$LOGS_DIR" .

# Vider les logs après l'archivage
> "$LOGS_DIR/server.log"  # Supposant qu'il y a un fichier server.log à vider
> "$LOGS_DIR/monitor.log"  # Supposant qu'il y a un fichier monitor.log à vider
> "$LOGS_DIR/backup.log"  # Supposant qu'il y a un fichier access.log à vider

echo "[$DATE] Rotation effectuée : $ARCHIVE_NAME" >> "$LOGS_DIR/monitor.log"