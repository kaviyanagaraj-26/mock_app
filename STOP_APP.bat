@echo off
echo Stopping CHARIVA processes...
taskkill /FI "WINDOWTITLE eq CHARIVA Backend*" /T /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq CHARIVA Frontend*" /T /F >nul 2>&1
taskkill /IM chariva_api.exe /F >nul 2>&1
taskkill /IM dart.exe /F >nul 2>&1
echo Stopped.
pause
