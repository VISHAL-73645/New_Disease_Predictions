@echo off
title MediPredict Launcher
cd /d "%~dp0"

echo ========================================================
echo   Starting MediPredict - AI Disease Prediction System
echo ========================================================
echo.

echo [1/3] Starting ML Service (Port 8000)...
start "MediPredict - ML Service" "%~dp0ml-service\run_ml.bat"

ping 127.0.0.1 -n 4 >nul

echo [2/3] Starting Express Server (Port 5000)...
start "MediPredict - Express Server" "%~dp0server\run_server.bat"

ping 127.0.0.1 -n 4 >nul

echo [3/3] Starting React Client (Port 5173)...
start "MediPredict - React Client" "%~dp0client\run_client.bat"

ping 127.0.0.1 -n 5 >nul
start http://localhost:5173

echo.
echo ========================================================
echo   All 3 services are running in separate windows!
echo   Frontend opened at: http://localhost:5173
echo ========================================================
echo.
pause
