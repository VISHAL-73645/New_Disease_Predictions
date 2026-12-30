Write-Host "========================================================" -ForegroundColor Cyan
Write-Host "  Starting MediPredict - AI Disease Prediction System" -ForegroundColor Cyan
Write-Host "========================================================" -ForegroundColor Cyan

$root = $PSScriptRoot

Write-Host "1. Starting ML Service (FastAPI) on port 8000..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$root\ml-service'; .\venv\Scripts\uvicorn.exe app.main:app --port 8000 --reload"

Start-Sleep -Seconds 3

Write-Host "2. Starting Express Server on port 5000..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$root\server'; npm run dev"

Start-Sleep -Seconds 3

Write-Host "3. Starting React Client on port 5173..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$root\client'; npm run dev"

Write-Host "`nAll services have been started in separate windows!" -ForegroundColor Yellow
Write-Host "ML Service:    http://localhost:8000"
Write-Host "Server API:    http://localhost:5000"
Write-Host "React Client:  http://localhost:5173`n"
