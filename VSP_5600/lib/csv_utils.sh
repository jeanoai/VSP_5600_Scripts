#!/bin/bash
# lib/csv_utils.sh

# Cette fonction lit la sortie 'raidcom', qui est souvent un tableau formaté par des espaces,
# et tente de la convertir en CSV.
# Elle est basique et fonctionne mieux sur les sorties sans en-têtes complexes ou sauts de ligne.
to_csv() {
    # Lit l'entrée (passée via pipe)
    if [ -t 0 ]; then
        echo "Erreur: Cette fonction doit être appelée via un pipe (echo \$output | to_csv)." >&2
        return 1
    fi

    # 1. Nettoie les lignes vides et supprime l'entête CCI (---)
    # 2. Remplace les espaces multiples entre les colonnes par un seul séparateur (;)
    # 3. Supprime les espaces superflus au début/fin de ligne
    # 4. Supprime le caractère guillemet dans le contenu des données (si présent)
    awk '
        /^-/ {next} # Skip lines starting with hyphens (CCI headers)
        NF > 0 {
            gsub(/"/, "", $0); # Remove quotes from data
            gsub(/[[:space:]]+/, ";", $0); # Replace multiple spaces with a semicolon
            sub(/^;/, "", $0); # Remove leading semicolon
            print $0
        }
    '
}

