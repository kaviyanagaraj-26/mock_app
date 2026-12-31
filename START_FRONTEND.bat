@echo off
echo Starting CHARIVA Flutter app...
cd /d "%~dp0Source-Code"
flutter pub get
flutter run
pause
