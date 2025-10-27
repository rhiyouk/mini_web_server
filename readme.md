🧾 Mini Web Server – Projet 1
👤 Auteur : Riuk
💻 Environnement : Linux Ubuntu (Desktop ou Server)
🗓️ Date : Octobre 2025

📘 Description du projet

Ce projet est une simulation d’un petit serveur web local, réalisée dans le but d’apprendre :

à créer et organiser une structure de dossiers type “serveur web”,

à automatiser la sauvegarde du contenu d’un site via des scripts Bash,

à planifier des tâches avec cron.

Il s’agit d’un environnement d’apprentissage et non d’un serveur réel : aucun service (Apache/Nginx) n’est requis.

mini_web_server/
├── html/
│   ├── index.html
│   ├── about.html
│   └── assets/
│       ├── css/
│       ├── js/
│       └── images/
├── logs/
│   └── backup.log
├── backups/
├── setup_server.sh
└── backup.sh

📂 Détails :
Dossier/Fichier	Rôle
html/	Contient les fichiers du site web (pages HTML, ressources CSS/JS/images)
logs/	Contient les journaux d’exécution des scripts
backups/	Stocke les archives des sauvegardes du dossier html/
setup_server.sh	Script de création automatique de la structure du serveur
backup.sh	Script de sauvegarde compressée du site

⚙️ Installation et utilisation
1️⃣ Cloner le projet :
git clone https://github.com/<ton-user>/mini_web_server.git
cd mini_web_server

2️⃣ Donner les droits d’exécution :
chmod +x setup_server.sh backup.sh

3️⃣ Créer la structure :
./setup_server.sh
➡️ Génère automatiquement les dossiers et fichiers HTML par défaut.

4️⃣ Lancer une sauvegarde manuelle :
./backup.sh

⏰ Automatisation de la sauvegarde (CRON)

Pour exécuter la sauvegarde automatiquement chaque jour à 1h du matin :
crontab -e

Puis ajoute :
0 1 * * * /home/riuk/mini_web_server/backup.sh >> /home/riuk/mini_web_server/logs/backup.log 2>&1
Les journaux des exécutions seront enregistrés dans logs/backup.log.

🧠 Compétences acquises

Organisation d’une arborescence de type serveur web

Écriture et exécution de scripts Bash

Utilisation de tar, date, cron et variables système

Gestion de sauvegardes automatiques et logs

🚀 Améliorations futures (préparation du Projet 2)

Ajout d’un script de nettoyage automatique des sauvegardes de plus de 7 jours

Génération automatique d’un rapport de logs

Ajout d’un script de monitoring pour vérifier la taille du dossier html/

Intégration d’une interface CLI (en Python ou Bash) pour gérer le serveur

🧩 Licence

Projet open-source sous licence MIT – libre d’utilisation, de modification et de redistribution.