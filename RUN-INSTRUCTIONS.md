# Employee Management System - Quick Start Guide

## 📋 Prerequisites

Before running the project, ensure you have:

- ✅ **Java 21.0.8** (installed)
- ✅ **Maven 3.9.11** (installed at `C:\Program Files\apache-maven-3.9.11`)
- ✅ **Node.js v25.0.0** and **npm 11.6.2** (installed)
- ✅ **MySQL Server 8.0** (running on localhost:3306)
- ✅ **MySQL Database**: `employee` (username: `root`, password: `root`)

## 🚀 Quick Start

### Option 1: Using Batch Script (Recommended for Windows)

Simply double-click the script:
```
run-project.bat
```

### Option 2: Using PowerShell Script

Right-click and select "Run with PowerShell":
```
run-project.ps1
```

Or run from PowerShell terminal:
```powershell
.\run-project.ps1
```

### Option 3: Manual Start

#### Start Backend:
```bash
cd Employee-Management-Sys-main\EmployeeManagementSystem
"C:\Program Files\apache-maven-3.9.11\bin\mvn.cmd" spring-boot:run
```

#### Start Frontend (in a separate terminal):
```bash
cd frontend
npm start
```

## 🌐 Access the Application

Once both services are running:

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8080/api/employee

## 📝 What the Scripts Do

1. **Backend Terminal** - Starts Spring Boot application on port 8080
2. **Frontend Terminal** - Starts React development server on port 3000
3. Both run in **separate terminal windows** for easy monitoring

## 🛑 Stopping the Application

To stop the services:
- Close the terminal windows, or
- Press `Ctrl+C` in each terminal

## 🔧 Troubleshooting

### Port Already in Use
If you get "Port 8080 already in use":
```bash
# Find the process
netstat -ano | findstr :8080

# Kill the process (replace PID with actual process ID)
taskkill /F /PID <PID>
```

### Database Connection Error
Ensure MySQL is running and the `employee` database exists:
```sql
CREATE DATABASE IF NOT EXISTS employee;
```

### Maven Not Found
Update the Maven path in the scripts to match your installation location.

## 📁 Project Structure

```
Employee-Management-Sys-main/
├── Employee-Management-Sys-main/
│   └── EmployeeManagementSystem/     # Spring Boot Backend
│       ├── src/
│       ├── pom.xml
│       └── ...
├── frontend/                          # React Frontend
│   ├── src/
│   ├── package.json
│   └── ...
├── run-project.bat                    # Windows Batch Launcher
├── run-project.ps1                    # PowerShell Launcher
└── RUN-INSTRUCTIONS.md               # This file
```

## 🎯 Features

- Employee CRUD operations (Create, Read, Update, Delete)
- RESTful API with Spring Boot
- Modern React UI with Bootstrap
- MySQL database integration
- Hot reload for both frontend and backend during development

---

**Happy Coding! 🚀**
