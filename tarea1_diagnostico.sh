#!/bin/bash
# tarea1_diagnostico.sh
# Autor: Verdugo Alvarez Mario Alejandro
# Descripcion: Script de diagnostico inicial - Actividad 01

VERDE='\033[0;32m'
AMARILLO='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}===============================${NC}"
echo -e "${CYAN}   DIAGNÓSTICO DEL SISTEMA     ${NC}"
echo -e "${CYAN}===============================${NC}"

echo -e "\n${AMARILLO}Nombre del equipo:${NC}"
hostname

echo -e "\n${AMARILLO}IP actual (red interna):${NC}"
ip a show enp0s8 | grep "inet " | awk '{print $2}'

echo -e "\n${AMARILLO}Espacio en disco:${NC}"
df -h / | tail -1 | awk '{print "Total: "$2" | Usado: "$3" | Disponible: "$4" | Uso: "$5}'

echo -e "\n${VERDE}===============================${NC}"
echo -e "${VERDE}   Diagnóstico completado OK   ${NC}"
echo -e "${VERDE}===============================${NC}"
