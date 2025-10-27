#!/bin/bash
# ========================================
# Script : clean_old_backups.sh
# Objectif : Supprimer les sauvegardes de plus de 7 jours
# ========================================

#Définir le chemin de base
BASE_PATH="$HOME/mini_web_server"
BACKUP_DIR="$BASE_PATH/backups"
DATE=$(date +"%Y%m%d_%H%M%S")

#Supprimer les sauvegardes de plus de 7 jours
find "$BACKUP_DIR" -type f -name "*.tar.gz" -mtime +7 -exec rm {} \;
echo "[$DATE] Suppression des sauvegardes de plus de 7 jours effectuée." >> "$BASE_PATH/logs/backup.log"