#!/bin/bash
# modules/audit_base.sh

. lib/csv_utils.sh

HORCM_INSTANCE="$1"
OUTPUT_DIR="$2"
LOG_FILE="$3"

echo "### Démarrage de l'Audit de Base (System, LDEV, Ports) ###" | tee -a "${LOG_FILE}"

# --- Commande 1: Informations Générales du Système ---
FILE_NAME="audit_01_system_info.csv"
CMD="raidcom get system ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

# --- Commande 2: Disques Logiques (LDEV) ---
FILE_NAME="audit_02_ldevs.csv"
CMD="raidcom get ldev -full ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

# --- Commande 3: Ports Fibre Channel / iSCSI ---
FILE_NAME="audit_03_ports.csv"
CMD="raidcom get port ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

echo "### Audit de Base Terminé ###" | tee -a "${LOG_FILE}"

