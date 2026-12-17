@echo off
cd /d "%~dp0"
title AURA - test sur PC
if not exist .env (
    copy .env.example .env >nul
    echo.
    echo  Le Bloc-notes va s'ouvrir.
    echo  Collez votre cle API juste apres GEMINI_API_KEY=
    echo  puis faites Ctrl+S et fermez le Bloc-notes.
    echo.
    pause
    notepad .env
)
echo.
echo  Demarrage d'AURA... attendez la ligne "AURA pret, en veille".
echo  Touche Entree = un client arrive / le client part.   Ctrl+C = arreter.
echo.
.venv\Scripts\python -m aura --sim
echo.
pause
