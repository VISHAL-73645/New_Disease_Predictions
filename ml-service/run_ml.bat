@echo off
title MediPredict - ML Service (Port 8000)
cd /d "%~dp0"
echo ===================================================
echo   Starting ML Service on http://localhost:8000
echo ===================================================
call .\venv\Scripts\python.exe -m uvicorn app.main:app --port 8000 --host 127.0.0.1 --reload
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ML Service stopped with error code %ERRORLEVEL%.
)
pause
