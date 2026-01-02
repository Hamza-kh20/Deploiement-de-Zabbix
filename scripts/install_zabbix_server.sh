#!/bin/bash
# Script d'installation automatique du serveur Zabbix sur Ubuntu
# Auteur : Hamza Kharbouch
# Projet : Monitoring Hybride AWS

echo "========================================="
echo "INSTALLATION SERVEUR ZABBIX"
echo "========================================="

# Mise à jour du système
echo "[1/6] Mise à jour du système..."
sudo apt update
sudo apt upgrade -y

# Installation de Docker
echo "[2/6] Installation de Docker..."
sudo apt install docker.io -y
sudo systemctl enable docker
sudo systemctl start docker

# Installation de Docker Compose
echo "[3/6] Installation de Docker Compose..."
sudo apt install docker-compose -y

# Création du dossier Zabbix
echo "[4/6] Création de la structure..."
mkdir -p ~/zabbix-docker
cd ~/zabbix-docker

# Copie du docker-compose.yml
echo "[5/6] Configuration de Docker Compose..."
cat > docker-compose.yml << 'EOF'
# Copiez ici le contenu de config/docker-compose.yml
EOF

# Démarrage des conteneurs
echo "[6/6] Démarrage de Zabbix..."
sudo docker-compose up -d

# Vérification
echo "========================================="
echo "VÉRIFICATION DE L'INSTALLATION"
echo "========================================="
sleep 10
sudo docker-compose ps

echo "========================================="
echo "INSTALLATION TERMINÉE !"
echo "========================================="
echo "Accédez à Zabbix : http://$(curl -s ifconfig.me)/zabbix"
echo "Identifiants par défaut :"
echo "  - Utilisateur : Admin"
echo "  - Mot de passe : zabbix"
echo "========================================="