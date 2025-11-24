#!/bin/bash
# modules/health_status.sh

. lib/csv_utils.sh

HORCM_INSTANCE="$1"
OUTPUT_DIR="$2"
LOG_FILE="$3"

echo "### Démarrage du Contrôle de Santé (DKC, Cache, Erreurs) ###" | tee -a "${LOG_FILE}"

# --- Commande 1: Statut des Contrôleurs (DKC) ---
FILE_NAME="health_01_dkc_status.csv"
CMD="raidcom get dkc -full ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

# --- Commande 2: Statut du Cache ---
FILE_NAME="health_02_cache_status.csv"
CMD="raidcom get cache -full ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

# --- Commande 3: Erreurs Systèmes Récentes ---
FILE_NAME="health_03_error_logs.csv"
CMD="raidcom get log -type error ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

echo "### Contrôle de Santé Terminé ###" | tee -a "${LOG_FILE}"

