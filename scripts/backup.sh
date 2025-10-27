#!/bin/bash
# ========================================
# Script : backup.sh
# Objectif : Sauvegarder le dossier html
# ========================================

#Définir le chemin de base
BASE_PATH="$HOME/mini_web_server"
HTML_DIR="$BASE_PATH/html"
BACKUP_DIR="$BASE_PATH/backups"

#Définir le nom du fichier de sauvegarde avec la date
DATE=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/html_backup_$DATE.tar.gz"

#Créer le répertoire de sauvegarde s'il n'existe pas
mkdir -p "$BACKUP_DIR"

#Créer l'archive de sauvegarde
tar -czf "$BACKUP_FILE" -C "$HTML_DIR" .

#Vérifier si la sauvegarde a réussi
if [ $? -eq 0 ]; then
    echo "[$DATE] Sauvegarde réussie : $BACKUP_FILE"
else
    echo "[$DATE] Échec de la sauvegarde"
fi          