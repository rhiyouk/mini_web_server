#!/bin/bash
# ========================================
# Script : monitor.sh
# Objectif : Surveiller la taille du dossier logs et déclencher une rotation
# ========================================

BASE_PATH="$HOME/mini_web_server"
LOGS_DIR="$BASE_PATH/logs"
BACKUP_DIR="$BASE_PATH/backups"
THRESHOLD=50  # Taille en Mo
DATE=$(date +"%Y%m%d_%H%M%S")

# Calculer la taille du dossier logs en Mo
LOGS_SIZE=$(du -sm "$LOGS_DIR" | cut -f1)

# Vérifier si la taille dépasse le seuil
if [ "$LOGS_SIZE" -gt "$THRESHOLD" ]; then
    echo "[$DATE] Taille du dossier logs : ${LOGS_SIZE} Mo (Seuil : ${THRESHOLD} Mo) - Rotation enclenchée." >> "$LOGS_DIR/monitor.log"
    bash "$BASE_PATH/scripts/rotate_logs.sh"
else
    echo "[$DATE] La taille du dossier logs ($LOGS_SIZE Mo) est inférieure au seuil de $THRESHOLD Mo." >> "$LOGS_DIR/monitor.log"
fi