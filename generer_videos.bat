@echo off
cd /d "%~dp0"
title AURA - generation des videos de Mr AURA
if not exist videos\sources\photo.jpg (
    echo.
    echo  Photo introuvable.
    echo  Copiez la photo de Mr AURA dans le dossier videos\sources
    echo  sous le nom photo.jpg, puis relancez ce fichier.
    echo.
    pause
    exit /b
)
.venv\Scripts\python scripts\generate_avatar.py videos\sources\photo.jpg
echo.
echo  ETAPE 1 : mettre la photo au format de l'ecran.
set /p OK= Lancer l'etape 1 (voir le cout ci-dessus) ? Tapez O puis Entree :
if /i not "%OK%"=="O" goto annule
.venv\Scripts\python scripts\generate_avatar.py videos\sources\photo.jpg --photo-only --go
if not exist videos\sources\photo_ecran.jpg goto annule
start "" "videos\sources\photo_ecran.jpg"
echo.
echo  Regardez la photo qui vient de s'ouvrir.
echo  Si elle ne convient pas, supprimez videos\sources\photo_ecran.jpg et relancez.
echo.
echo  ETAPE 2 : generer les videos (environ 2,10 $).
set /p OK= La photo convient, lancer l'etape 2 ? Tapez O puis Entree :
if /i not "%OK%"=="O" goto annule
.venv\Scripts\python scripts\generate_avatar.py videos\sources\photo.jpg --go
echo.
echo  Les clips sont dans videos\sources (ecoute1.mp4, parle1.mp4...).
pause
exit /b

:annule
echo  Arrete. Rien de plus n'a ete depense.
pause
