#!/bin/bash
# Script d'installation de l'agent Zabbix sur Linux
# Auteur : Hamza Kharbouch
# Projet : Monitoring Hybride AWS

echo "========================================="
echo "INSTALLATION AGENT ZABBIX LINUX"
echo "========================================="

# Vérification des arguments
if [ -z "$1" ]; then
    echo "Usage: $0 <IP_SERVEUR_ZABBIX>"
    echo "Exemple: $0 10.0.7.170"
    exit 1
fi

SERVER_IP=$1
HOSTNAME="Client-Linux-$(hostname)"

# Mise à jour
echo "[1/5] Mise à jour du système..."
sudo apt update

# Installation de l'agent
echo "[2/5] Installation de l'agent Zabbix..."
wget https://repo.zabbix.com/zabbix/6.4/ubuntu/pool/main/z/zabbix-release/zabbix-release_6.4-1+ubuntu22.04_all.deb
sudo dpkg -i zabbix-release_6.4-1+ubuntu22.04_all.deb
sudo apt update
sudo apt install zabbix-agent -y

# Configuration
echo "[3/5] Configuration de l'agent..."
sudo cp /etc/zabbix/zabbix_agentd.conf /etc/zabbix/zabbix_agentd.conf.backup

sudo tee /etc/zabbix/zabbix_agentd.conf > /dev/null << EOF
PidFile=/var/run/zabbix/zabbix_agentd.pid
LogFile=/var/log/zabbix/zabbix_agentd.log
LogFileSize=0
Server=${SERVER_IP}
ServerActive=${SERVER_IP}
Hostname=${HOSTNAME}
EnableRemoteCommands=0
Timeout=3
Include=/etc/zabbix/zabbix_agentd.d/*.conf
EOF

# Démarrage du service
echo "[4/5] Démarrage du service..."
sudo systemctl restart zabbix-agent
sudo systemctl enable zabbix-agent

# Vérification
echo "[5/5] Vérification..."
sleep 2
sudo systemctl status zabbix-agent --no-pager

echo "========================================="
echo "INSTALLATION TERMINÉE !"
echo "========================================="
echo "Agent configuré pour le serveur : ${SERVER_IP}"
echo "Hostname : ${HOSTNAME}"
echo "Vérifiez la connexion dans Zabbix Web"
echo "========================================="