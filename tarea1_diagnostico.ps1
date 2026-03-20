# tarea1_diagnostico.ps1
# Autor: Verdugo Alvarez Mario Alejandro
# Descripcion: Script de diagnostico inicial - Actividad 01

Write-Host "===============================" -ForegroundColor Cyan
Write-Host "   DIAGNOSTICO DEL SISTEMA     " -ForegroundColor Cyan
Write-Host "===============================" -ForegroundColor Cyan

Write-Host "`nNombre del equipo:" -ForegroundColor Yellow
hostname

Write-Host "`nIP actual (red interna):" -ForegroundColor Yellow
Get-NetIPAddress -InterfaceAlias "Ethernet 2" -AddressFamily IPv4 | Select-Object -ExpandProperty IPAddress

Write-Host "`nEspacio en disco:" -ForegroundColor Yellow
$disco = Get-PSDrive C
$total = [math]::Round(($disco.Used + $disco.Free) / 1GB, 2)
$usado = [math]::Round($disco.Used / 1GB, 2)
$libre = [math]::Round($disco.Free / 1GB, 2)
Write-Host "Total: ${total}GB | Usado: ${usado}GB | Disponible: ${libre}GB"

Write-Host "`n===============================" -ForegroundColor Green
Write-Host "   Diagnostico completado OK   " -ForegroundColor Green
Write-Host "===============================" -ForegroundColor Green
