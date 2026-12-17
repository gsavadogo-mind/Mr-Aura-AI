#!/usr/bin/env bash
# Lance AURA et le relance automatiquement en cas de problème (erreur, coupure réseau...).
# Ctrl+C arrête AURA pour de bon (pas de relance).
cd "$(dirname "$0")"
trap 'echo; echo "AURA arrêté."; exit 0' INT TERM
while true; do
    .venv/bin/python -m aura "$@"
    code=$?
    if [ "$code" -eq 130 ]; then
        echo "AURA arrêté."
        exit 0
    fi
    echo "AURA arrêté (code $code), redémarrage dans 3 s... (Ctrl+C pour quitter)"
    sleep 3
done
