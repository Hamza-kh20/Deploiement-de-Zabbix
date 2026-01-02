# Script PowerShell d'installation de l'agent Zabbix sur Windows
# Auteur : Hamza Kharbouch
# Projet : Monitoring Hybride AWS

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "INSTALLATION AGENT ZABBIX WINDOWS" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan

# Paramètres
$ZabbixServer = "10.0.7.170"
$Hostname = "Client-Windows-$env:COMPUTERNAME"
$DownloadUrl = "https://cdn.zabbix.com/zabbix/binaries/stable/7.4/7.4.6/zabbix_agent-7.4.6-windows-amd64-openssl.msi"
$InstallerPath = "$env:TEMP\zabbix_agent.msi"

Write-Host "[1/4] Téléchargement de l'agent Zabbix..." -ForegroundColor Yellow
Invoke-WebRequest -Uri $DownloadUrl -OutFile $InstallerPath

Write-Host "[2/4] Installation de l'agent..." -ForegroundColor Yellow
$InstallArgs = @(
    "/i",
    "`"$InstallerPath`"",
    "/qn",
    "SERVER=$ZabbixServer",
    "SERVERACTIVE=$ZabbixServer",
    "HOSTNAME=$Hostname",
    "ADDLOCAL=Agent",
    "ENABLEPATH=1"
)
Start-Process "msiexec.exe" -ArgumentList $InstallArgs -Wait -NoNewWindow

Write-Host "[3/4] Configuration supplémentaire..." -ForegroundColor Yellow
$ConfigFile = "C:\Program Files\Zabbix Agent\zabbix_agentd.conf"
$ConfigContent = @"
LogFile=C:\Program Files\Zabbix Agent\zabbix_agentd.log
LogFileSize=1
DebugLevel=3
Server=$ZabbixServer
ServerActive=$ZabbixServer
Hostname=$Hostname
Timeout=3
"@
Set-Content -Path $ConfigFile -Value $ConfigContent -Encoding UTF8

Write-Host "[4/4] Démarrage du service..." -ForegroundColor Yellow
Restart-Service "Zabbix Agent" -Force

Write-Host "=========================================" -ForegroundColor Green
Write-Host "INSTALLATION TERMINÉE !" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green
Write-Host "Serveur Zabbix : $ZabbixServer"
Write-Host "Hostname : $Hostname"
Write-Host "Service : Zabbix Agent (démarré)"
Write-Host "=========================================" -ForegroundColor Green

# Nettoyage
Remove-Item $InstallerPath -Force -ErrorAction SilentlyContinue