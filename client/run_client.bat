@echo off
title MediPredict - Frontend Client (Port 5173)
cd /d "%~dp0"
echo ===================================================
echo   Starting React Client on http://localhost:5173
echo ===================================================
call npm run dev
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo React Client stopped with error code %ERRORLEVEL%.
)
pause
