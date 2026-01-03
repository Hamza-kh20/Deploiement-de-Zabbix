# 🚀 Projet Zabbix sur AWS - Monitoring Hybride
### Par Hamza Kharbouch - Filière 2ACI Groupe B

![AWS](https://img.shields.io/badge/AWS-Cloud-orange)
![Zabbix](https://img.shields.io/badge/Zabbix-7.4.6-blue)
![Docker](https://img.shields.io/badge/Docker-Containers-cyan)

## 📋 Description
Déploiement d'une infrastructure cloud de supervision centralisée sous AWS avec Zabbix conteneurisé pour le monitoring d'un parc hybride Linux/Windows.

**Encadré par :** Prof. Azeddine KHIAT  
**Année universitaire :** 2025/2026  
**Établissement :** Mundiapolis

## 🏗️ Architecture
![Architecture](documentation/architecture-diagram.png)

**Composants :**
- 🐳 **Serveur Zabbix** : t3.medium Ubuntu + Docker
- 🐧 **Client Linux** : t3.medium Ubuntu 22.04
- 🪟 **Client Windows** : t3.medium Windows Server 2022
- ☁️ **VPC AWS** : 10.0.0.0/16 avec sous-réseau public

## 📁 Structure du Projet
```
Projet-Zabbix-AWS/
├── config/ # Fichiers de configuration
├── scripts/ # Scripts d'installation
├── documentation/ # Captures et schémas
└──  README.md # Ce fichier
```

## 🛠️ Installation Rapide

### 1. Serveur Zabbix
```bash
cd scripts/
chmod +x install_zabbix_server.sh
./install_zabbix_server.sh

2. Agent Linux
./install_agent_linux.sh 10.0.7.170
3. Agent Windows
# Exécuter en PowerShell Administrateur
.\install_agent_windows.ps1

📊 Résultats
✅ 3 instances AWS fonctionnelles

✅ Zabbix accessible via interface web

✅ Monitoring Linux/Windows actif

✅ Alertes configurées

👤 Auteur
Hamza Kharbouch
Étudiant en 2ACI Groupe B
hamzakharbouch852@gmail.com

📄 Rapport Complet
Téléchargez le rapport :Rapport_Déploiement_de_Zabbix
