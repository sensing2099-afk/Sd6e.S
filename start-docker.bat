@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Building and starting Sd6e.S on http://localhost:8080 ...
docker compose up -d --build
if errorlevel 1 (
  echo.
  echo Docker failed. Please open Docker Desktop first, wait until it says "Engine running", then run this file again.
  pause
  exit /b 1
)
start "" http://localhost:8080
echo Done. To stop: run stop-docker.bat
pause
