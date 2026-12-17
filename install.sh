#!/usr/bin/env bash
# Installation d'AURA sur Raspberry Pi 5 (Raspberry Pi OS 64 bits, bureau).
# Usage : cd ~/aura_accueil && bash install.sh
set -euo pipefail
cd "$(dirname "$0")"

echo "== Paquets système"
sudo apt-get update
sudo apt-get install -y mpv ffmpeg libportaudio2 python3-venv rpicam-apps \
    fonts-dejavu-core fonts-noto-core libusb-1.0-0

echo "== Environnement Python"
python3 -m venv .venv
.venv/bin/pip install --upgrade pip
.venv/bin/pip install -r requirements.txt

echo "== Modèle de détection de personne"
mkdir -p models
if [ ! -f models/efficientdet_lite0.tflite ]; then
    wget -q -O models/efficientdet_lite0.tflite \
        https://storage.googleapis.com/mediapipe-models/object_detector/efficientdet_lite0/int8/1/efficientdet_lite0.tflite
fi

echo "== Dossiers"
mkdir -p videos/sources/veille videos/veille tickets logs
[ -f .env ] || { cp .env.example .env; chmod 600 .env; }
chmod +x run.sh

echo "== Démarrage automatique à l'ouverture de session"
mkdir -p ~/.config/autostart
sed "s|__DIR__|$(pwd)|g" aura.desktop > ~/.config/autostart/aura.desktop

echo
echo "Terminé. Étapes suivantes :"
echo "  1. nano .env                                  (clé GEMINI_API_KEY)"
echo "  2. copier les vidéos dans videos/sources/      (voir README)"
echo "  3. .venv/bin/python scripts/prepare_videos.py"
echo "  4. .venv/bin/python -m pytest -q               (tests)"
echo "  5. ./run.sh                                     (ou redémarrer le Pi)"
