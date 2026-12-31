@echo off
echo Starting CHARIVA (backend + frontend)...
start "CHARIVA Backend" cmd /k "%~dp0START_BACKEND.bat"
timeout /t 2 /nobreak >nul
start "CHARIVA Frontend" cmd /k "%~dp0START_FRONTEND.bat"
echo Launched.
