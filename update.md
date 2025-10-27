🧾 Projet 2 – Gestion et Monitoring du Mini Serveur Web
👤 Auteur : Riuk
💻 Environnement : Linux Ubuntu
🗓️ Date : Octobre 2025
📘 Description du projet

Ce projet étend le Projet 1 – Mini Web Server en ajoutant une couche de gestion et de monitoring du serveur simulé.
Il s’agit d’un environnement d’apprentissage visant à reproduire le comportement d’un vrai serveur Linux :

Surveillance de l’espace disque,

Rotation automatique des fichiers de logs,

Nettoyage automatique des anciennes sauvegardes,

Automatisation via des tâches planifiées.

🧱 Structure du projet
riuk-server/
├── config/
│   └── server.conf
├── public/
│   └── index.html
├── logs/
│   ├── server.log
│   └── monitor.log
├── backups/
├── scripts/
│   ├── backup.sh
│   ├── monitor.sh
│   ├── rotate_logs.sh
│   └── clean_old_backups.sh
└── README.md

📂 Détails :
Dossier/Fichier	Rôle
config/	Contient les fichiers de configuration du serveur simulé
public/	Contient les fichiers “publics” du site web
logs/	Contient les journaux du serveur et du système de monitoring
backups/	Stocke les archives de sauvegardes et de logs
scripts/	Contient tous les scripts Bash automatisés
README.md	Documentation du projet
⚙️ Installation et configuration
1️⃣ Cloner le projet :
git clone https://github.com/<ton-utilisateur>/riuk-server.git
cd riuk-server

2️⃣ Donner les droits d’exécution :
chmod +x scripts/*.sh

3️⃣ Lancer manuellement une première sauvegarde :
./scripts/backup.sh

🧩 Scripts inclus
🧠 monitor.sh

Vérifie la taille du dossier logs/

Si > 50 Mo → déclenche la rotation automatique

Écrit un compte-rendu dans monitor.log

🔁 rotate_logs.sh

Archive tous les fichiers de logs en un .tar.gz

Vide les fichiers de logs actuels après sauvegarde

🧹 clean_old_backups.sh

Supprime toutes les archives de plus de 7 jours

Écrit une trace dans monitor.log

💾 backup.sh

Archive le dossier public/ (ou html/) dans le dossier backups/

Ajoute la date et l’heure à chaque fichier de sauvegarde

⏰ Automatisation avec CRON

Configurer la planification des scripts :

crontab -e


Ajoute les lignes suivantes :

# Vérifie la taille des logs toutes les 2 heures
0 */2 * * * /home/riuk/riuk-server/scripts/monitor.sh

# Nettoie les vieilles sauvegardes chaque jour à 2h du matin
0 2 * * * /home/riuk/riuk-server/scripts/clean_old_backups.sh


Les résultats des exécutions seront visibles dans :

riuk-server/logs/monitor.log

🧠 Compétences développées

✅ Surveillance automatisée de l’espace disque
✅ Rotation et archivage des fichiers de logs
✅ Nettoyage automatique et gestion du stockage
✅ Automatisation avec cron
✅ Modularisation du code bash
✅ Organisation d’un environnement type “serveur de production”

🚀 Améliorations futures (préparation du Projet 3 – Déploiement Automatisé)

Ajout d’un script deploy.sh pour déployer automatiquement un site à partir d’un dépôt Git

Sauvegarde de la version précédente avant chaque déploiement

Génération d’un rapport d’activité complet dans les logs

🧩 Licence

Projet open-source sous licence MIT – libre d’utilisation, de modification et de redistribution.