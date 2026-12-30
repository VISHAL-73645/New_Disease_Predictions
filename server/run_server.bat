@echo off
title MediPredict - Backend Server (Port 5000)
cd /d "%~dp0"
echo ===================================================
echo   Starting Express Server on http://localhost:5000
echo ===================================================
call npm run dev
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo Express Server stopped with error code %ERRORLEVEL%.
)
pause
