# Quick Run Snippets for Employee Management System

## Windows Command Prompt / PowerShell

### Start Backend Only:
```cmd
cd Employee-Management-Sys-main\EmployeeManagementSystem && "C:\Program Files\apache-maven-3.9.11\bin\mvn.cmd" spring-boot:run
```

### Start Frontend Only:
```cmd
cd frontend && npm start
```

### Start Both (PowerShell - Single Line):
```powershell
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd 'Employee-Management-Sys-main\EmployeeManagementSystem'; & 'C:\Program Files\apache-maven-3.9.11\bin\mvn.cmd' spring-boot:run"; Start-Sleep 2; Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd 'frontend'; npm start"
```

### Start Both (Using Scripts):
```cmd
# Batch Script
run-project.bat

# PowerShell Script  
.\run-project.ps1
```

## Database Setup (One-Time)

### Create Database:
```cmd
"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -proot -e "CREATE DATABASE IF NOT EXISTS employee;"
```

## Access URLs

- Frontend: http://localhost:3000
- Backend API: http://localhost:8080/api/employee

## Stop Services

### Kill Backend (Port 8080):
```cmd
netstat -ano | findstr :8080
taskkill /F /PID <PID>
```

### Kill Frontend (Port 3000):
```cmd
netstat -ano | findstr :3000
taskkill /F /PID <PID>
```

## Quick Test

### Test Backend API:
```powershell
Invoke-WebRequest -Uri http://localhost:8080/api/employee -Method GET
```

### Test Frontend:
```powershell
Start-Process http://localhost:3000
```
