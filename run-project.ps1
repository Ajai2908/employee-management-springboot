# Employee Management System Launcher
# PowerShell Script to run both Frontend and Backend

Write-Host "========================================"  -ForegroundColor Cyan
Write-Host "Employee Management System Launcher" -ForegroundColor Cyan
Write-Host "========================================"  -ForegroundColor Cyan
Write-Host ""

# Get the script directory
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path

# Backend path
$backendPath = Join-Path $scriptPath "Employee-Management-Sys-main\EmployeeManagementSystem"
$frontendPath = Join-Path $scriptPath "frontend"
$mavenPath = "C:\Program Files\apache-maven-3.9.11\bin\mvn.cmd"

Write-Host "Starting Backend (Spring Boot)..." -ForegroundColor Green
Write-Host "Backend will run on: http://localhost:8080" -ForegroundColor Yellow
Write-Host ""

# Start Backend in a new PowerShell window
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$backendPath'; & '$mavenPath' spring-boot:run" -WindowStyle Normal

# Wait a moment before starting frontend
Start-Sleep -Seconds 3

Write-Host "Starting Frontend (React)..." -ForegroundColor Green
Write-Host "Frontend will run on: http://localhost:3000" -ForegroundColor Yellow
Write-Host ""

# Start Frontend in a new PowerShell window
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$frontendPath'; npm start" -WindowStyle Normal

Write-Host ""
Write-Host "========================================"  -ForegroundColor Cyan
Write-Host "Both services are starting..." -ForegroundColor Green
Write-Host "========================================"  -ForegroundColor Cyan
Write-Host ""
Write-Host "Backend: http://localhost:8080" -ForegroundColor Yellow
Write-Host "Frontend: http://localhost:3000" -ForegroundColor Yellow
Write-Host ""
Write-Host "Press any key to close this window..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
