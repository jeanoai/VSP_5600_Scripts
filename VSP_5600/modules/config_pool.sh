#!/bin/bash
# modules/config_pool.sh

. lib/csv_utils.sh

HORCM_INSTANCE="$1"
OUTPUT_DIR="$2"
LOG_FILE="$3"

echo "### Démarrage de la Configuration des Pools et de l'Efficacité ###" | tee -a "${LOG_FILE}"

# --- Commande 1: Groupes de Parité (pour identifier le type de disque et les groupes RAID) ---
FILE_NAME="config_01_parity_groups.csv"
CMD="raidcom get parity_group -full ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

# --- Commande 2: Pools de Stockage (Surallocation, Dedupe/Comp.) ---
# Le flag -full est essentiel pour les métriques V-VOL_TOTAL_CAPACITY et DATA_REDUCTION_RATE
FILE_NAME="config_02_storage_pools_efficiency.csv"
CMD="raidcom get pool -full ${HORCM_INSTANCE}"
echo "-> Exécution de: ${CMD}" | tee -a "${LOG_FILE}"
$CMD | to_csv > "${OUTPUT_DIR}/${FILE_NAME}" 2>> "${LOG_FILE}"

echo "### Configuration des Pools Terminé ###" | tee -a "${LOG_FILE}"

