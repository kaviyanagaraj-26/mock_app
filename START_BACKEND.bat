@echo off
echo Starting CHARIVA C++ backend...
cd /d "%~dp0backend_cpp"
if exist chariva_api.exe (
  chariva_api.exe
) else (
  echo chariva_api.exe not found. Build with: g++ chariva_api.cpp -lsqlite3 -lpthread -lws2_32 -o chariva_api.exe
  echo.
  echo Or run via WSL/Linux: g++ chariva_api.cpp -lsqlite3 -lpthread -o chariva_api && ./chariva_api
  pause
)
