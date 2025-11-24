#!/bin/bash
# modules/performance_qos.sh

. lib/csv_utils.sh

HORCM_INSTANCE="$1"
OUTPUT_DIR="$2"
LOG_FILE="$3"

echo "### Démarrage de la Performance et Sécurité (QoS/Host Access) ###" | tee -a "${LOG_FILE}"

# --- Commande 1: Groupes d'Hôtes (Sécurité/Accès) ---
FILE_NAME="security_01_host_groups.csv"
CMD="raidcom get hgroup ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

# --- Commande 2: Mappages des WWN/iSCSI (pour vérifier qui accède à quoi) ---
FILE_NAME="security_02_hba_wwn_mappings.csv"
CMD="raidcom get hba_wwn -port all ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

# --- Commande 3: Configuration des Limites de Qualité de Service (QoS) ---
# Facteur limitant de performance
FILE_NAME="performance_01_qos_limits.csv"
CMD="raidcom get qos_limit -full ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

echo "### Performance et Sécurité Terminé ###" | tee -a "${LOG_FILE}"

