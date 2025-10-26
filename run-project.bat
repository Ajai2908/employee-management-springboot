@echo off
echo ========================================
echo Employee Management System Launcher
echo ========================================
echo.
echo Starting Backend (Spring Boot)...
echo Backend will run on: http://localhost:8080
echo.

REM Start Backend in a new terminal
start "Backend - Spring Boot" cmd /k "cd /d "%~dp0Employee-Management-Sys-main\EmployeeManagementSystem" && "%ProgramFiles%\apache-maven-3.9.11\bin\mvn.cmd" spring-boot:run"

timeout /t 3 /nobreak >nul

echo Starting Frontend (React)...
echo Frontend will run on: http://localhost:3000
echo.

REM Start Frontend in a new terminal
start "Frontend - React" cmd /k "cd /d "%~dp0frontend" && npm start"

echo.
echo ========================================
echo Both services are starting...
echo ========================================
echo.
echo Backend Terminal: Backend - Spring Boot
echo Frontend Terminal: Frontend - React
echo.
echo Press any key to exit this launcher window...
pause >nul
