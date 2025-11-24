#!/bin/bash
# modules/config_replication.sh

. lib/csv_utils.sh

HORCM_INSTANCE="$1"
OUTPUT_DIR="$2"
LOG_FILE="$3"

echo "### Démarrage de la Configuration de Réplication (GAD/SI) ###" | tee -a "${LOG_FILE}"

# --- Commande 1: Paires GAD (Global Active Device) / Remote Copy ---
FILE_NAME="replication_01_gad_pairs.csv"
CMD="raidcom get pairs -IH -full ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

# --- Commande 2: Groupes de Consistance GAD ---
FILE_NAME="replication_02_gad_consistency_groups.csv"
CMD="raidcom get resource -type consistency_group -IH ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

# --- Commande 3: Quorum Disk GAD ---
FILE_NAME="replication_03_gad_quorum_status.csv"
CMD="raidcom get quorum -IH ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

# --- Commande 4: Paires ShadowImage (SI) / Local Copy ---
FILE_NAME="replication_04_shadowimage_pairs.csv"
CMD="raidcom get pairs -IM -full ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

echo "### Configuration de Réplication Terminé ###" | tee -a "${LOG_FILE}"

