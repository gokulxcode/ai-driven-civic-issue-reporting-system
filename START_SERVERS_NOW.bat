@echo off
title Starting Civic Issue Reporting System
color 0A
echo.
echo ========================================
echo   CIVIC ISSUE REPORTING SYSTEM
echo   Starting Servers...
echo ========================================
echo.

REM Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python not found!
    echo Please install Python from https://python.org/
    pause
    exit /b 1
)

REM Check Node.js
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js not found!
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

echo [OK] Python and Node.js found
echo.

REM Create frontend .env if missing
if not exist .env (
    echo Creating frontend .env file...
    echo REACT_APP_API_URL=http://localhost:5000/api > .env
)

REM Create backend .env if missing
if not exist backend\.env (
    echo Creating backend .env file...
    copy backend\env.example backend\.env >nul
    echo [WARNING] Please edit backend\.env with MySQL credentials!
    echo.
)

REM Check dependencies
if not exist node_modules (
    echo Installing frontend dependencies...
    call npm install
    echo.
)

echo.
echo ========================================
echo   Starting Backend Server (Port 5000)
echo ========================================
echo.
start "Flask Backend" cmd /k "cd /d %~dp0backend && python app.py"

timeout /t 5 /nobreak >nul

echo.
echo ========================================
echo   Starting Frontend Server (Port 3000)
echo ========================================
echo.
start "React Frontend" cmd /k "cd /d %~dp0 && npm start"

echo.
echo ========================================
echo   SERVERS ARE STARTING!
echo ========================================
echo.
echo Backend:  http://localhost:5000
echo Frontend: http://localhost:3000
echo.
echo Two new windows opened:
echo - Flask Backend (check for errors)
echo - React Frontend (will open browser)
echo.
echo Wait for "Compiled successfully!" message
echo Then open: http://localhost:3000
echo.
echo Press any key to close this window
echo (Servers will keep running in other windows)
pause >nul


