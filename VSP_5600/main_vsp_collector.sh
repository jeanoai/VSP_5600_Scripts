#!/bin/bash

# --- PARAMÈTRES ---
# Remplacez <NUMERO_INSTANCE> par la valeur appropriée (ex: 100)
HORCM_INSTANCE="-I<NUMERO_INSTANCE>" 

# --- PRÉPARATION ---
DATE_TIME=$(date +%Y%m%d_%H%M%S)
OUTPUT_DIR="VSP5600_Audit_${DATE_TIME}"
LOG_FILE="${OUTPUT_DIR}/audit_execution.log"

# Vérification du numéro d'instance
if [ "$HORCM_INSTANCE" == "-I<NUMERO_INSTANCE>" ]; then
    echo "ERREUR: Veuillez modifier le script et définir HORCM_INSTANCE avec le bon numéro d'instance CCI."
    exit 1
fi

# Création du répertoire de sortie
mkdir -p "${OUTPUT_DIR}"
mkdir -p modules lib
echo "Dossier de sortie créé: ${OUTPUT_DIR}" | tee "${LOG_FILE}"

# Vérification de la présence des modules et librairies
if [ ! -f "lib/csv_utils.sh" ]; then
    echo "ATTENTION: Le fichier lib/csv_utils.sh est manquant. Veuillez le créer." | tee -a "${LOG_FILE}"
    exit 1
fi

# --- EXECUTION DES MODULES ---

echo "--- Début de l'exécution des modules à $(date) ---" | tee -a "${LOG_FILE}"
echo "" | tee -a "${LOG_FILE}"

# --- 1. Audit et Configuration de Base ---
if [ -f "modules/audit_base.sh" ]; then
    bash modules/audit_base.sh "${HORCM_INSTANCE}" "${OUTPUT_DIR}" "${LOG_FILE}"
else
    echo "AVERTISSEMENT: Module audit_base.sh non trouvé. Ignoré." | tee -a "${LOG_FILE}"
fi

# --- 2. Configuration et Efficacité des Pools (Surallocation, Dedupe/Comp.) ---
if [ -f "modules/config_pool.sh" ]; then
    bash modules/config_pool.sh "${HORCM_INSTANCE}" "${OUTPUT_DIR}" "${LOG_FILE}"
else
    echo "AVERTISSEMENT: Module config_pool.sh non trouvé. Ignoré." | tee -a "${LOG_FILE}"
fi

# --- 3. Configuration de Réplication (GAD/SI) ---
if [ -f "modules/config_replication.sh" ]; then
    bash modules/config_replication.sh "${HORCM_INSTANCE}" "${OUTPUT_DIR}" "${LOG_FILE}"
else
    echo "AVERTISSEMENT: Module config_replication.sh non trouvé. Ignoré." | tee -a "${LOG_FILE}"
fi

# --- 4. Contrôle de Santé et Matériel (DKC, Cache, Disques) ---
if [ -f "modules/health_status.sh" ]; then
    bash modules/health_status.sh "${HORCM_INSTANCE}" "${OUTPUT_DIR}" "${LOG_FILE}"
else
    echo "AVERTISSEMENT: Module health_status.sh non trouvé. Ignoré." | tee -a "${LOG_FILE}"
fi

# --- 5. Performance et Sécurité (QoS, HBA) ---
if [ -f "modules/performance_qos.sh" ]; then
    bash modules/performance_qos.sh "${HORCM_INSTANCE}" "${OUTPUT_DIR}" "${LOG_FILE}"
else
    echo "AVERTISSEMENT: Module performance_qos.sh non trouvé. Ignoré." | tee -a "${LOG_FILE}"
fi

# --- FINALISATION ---
echo "--- Exécution terminée à $(date) ---" | tee -a "${LOG_FILE}"
echo "Tous les fichiers CSV se trouvent dans le dossier: **${OUTPUT_DIR}**"

