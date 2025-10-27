#!/bin/bash
# ========================================
# Script : setup_server.sh
# Auteur : Riuk
# Objectif : Créer la structure d'un mini serveur web local
# ========================================

#Definir le chemin de base
BASE_PATH="$HOME/mini_web_server"

# Création des répertoires nécessaires
echo "Création de la structure du serveur web dans $BASE_PATH"
mkdir -p "$BASE_PATH"/{html,logs,backups}
mkdir -p "$BASE_PATH"/html/assets/{css,js,images}

#Création de fichiers HTML simples
cat <<EOL > "$BASE_PATH/html/index.html"
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">              
    <title>Mon Mini Serveur Web</title>
    <link rel="icon" type="image/x-icon" href="assets/images/favicon.ico">
</head>
<body>
    <h1>Bienvenue sur mon mini serveur web</h1>
</body>
</html> 
EOL
#Création de la page about.html
cat <<EOL > "$BASE_PATH/html/about.html"
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>À Propos de Mon Mini Serveur Web</title>
    <link rel="icon" type="image/x-icon" href="assets/images/favicon.ico">
</head>
<body>
    <h1>À Propos de Mon Mini Serveur Web</h1>
</body>
</html>
EOL

echo "Structure du serveur web créée avec succès."
echo "Chemin : $BASE_PATH"