@echo off
title START HERE - Civic Issue Reporting System
color 0A
cls
echo.
echo ========================================
echo   CIVIC ISSUE REPORTING SYSTEM
echo   START HERE
echo ========================================
echo.
echo This script will:
echo   1. Check your setup
echo   2. Install missing dependencies
echo   3. Start both servers
echo.
echo Make sure you're running this from the
echo UrbanSetu-main folder!
echo.
echo Current location: %CD%
echo.
pause

REM Change to script directory
cd /d "%~dp0"
echo.
echo Changed to: %CD%
echo.

REM Check if in correct directory
if not exist "package.json" (
    echo [ERROR] package.json not found!
    echo.
    echo You must run this from the UrbanSetu-main folder.
    echo.
    echo Please:
    echo 1. Open File Explorer
    echo 2. Navigate to: civic issue reporting system\UrbanSetu-main
    echo 3. Double-click this file again
    echo.
    pause
    exit /b 1
)

echo [OK] Found package.json - in correct directory
echo.

REM Check Python
echo Checking Python...
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python not found!
    echo Please install Python from https://python.org/
    pause
    exit /b 1
)
python --version
echo [OK] Python found
echo.

REM Check Node.js
echo Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js not found!
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)
node --version
echo [OK] Node.js found
echo.

REM Install frontend dependencies
echo.
echo Checking frontend dependencies...
if not exist "node_modules" (
    echo [WARNING] Dependencies not installed
    echo Installing... (this may take a few minutes)
    call npm install
    if errorlevel 1 (
        echo [ERROR] npm install failed!
        pause
        exit /b 1
    )
    echo [OK] Frontend dependencies installed
) else (
    echo [OK] Frontend dependencies found
)

REM Install backend dependencies
echo.
echo Checking backend dependencies...
cd backend
python -c "import flask" >nul 2>&1
if errorlevel 1 (
    echo [WARNING] Backend dependencies not installed
    echo Installing...
    pip install -r requirements.txt
    if errorlevel 1 (
        echo [ERROR] pip install failed!
        cd ..
        pause
        exit /b 1
    )
    echo [OK] Backend dependencies installed
) else (
    echo [OK] Backend dependencies found
)
cd ..

REM Create .env files
echo.
echo Checking configuration files...
if not exist ".env" (
    echo Creating frontend .env...
    echo REACT_APP_API_URL=http://localhost:5000/api > .env
    echo [OK] Created frontend .env
) else (
    echo [OK] Frontend .env exists
)

if not exist "backend\.env" (
    if exist "backend\env.example" (
        echo Creating backend .env...
        copy "backend\env.example" "backend\.env" >nul
        echo [WARNING] Created backend .env from template
        echo [IMPORTANT] Edit backend\.env with MySQL credentials!
    )
) else (
    echo [OK] Backend .env exists
)

echo.
echo ========================================
echo   ALL CHECKS PASSED!
echo ========================================
echo.
echo Starting servers in 3 seconds...
timeout /t 3 /nobreak >nul

echo.
echo Opening Backend Server window...
start "Flask Backend - Port 5000" cmd /k "cd /d %~dp0backend && echo ======================================== && echo Flask Backend Server && echo ======================================== && echo. && python app.py"

timeout /t 5 /nobreak >nul

echo Opening Frontend Server window...
start "React Frontend - Port 3000" cmd /k "cd /d %~dp0 && echo ======================================== && echo React Frontend Server && echo ======================================== && echo. && npm start"

echo.
echo ========================================
echo   SERVERS ARE STARTING!
echo ========================================
echo.
echo Two windows have opened:
echo.
echo [Window 1] Backend Server
echo   - Should show: "Running on http://0.0.0.0:5000"
echo   - URL: http://localhost:5000/api/health
echo.
echo [Window 2] Frontend Server
echo   - Should show: "Compiled successfully!"
echo   - URL: http://localhost:3000
echo   - Browser should open automatically
echo.
echo ========================================
echo.
echo IMPORTANT:
echo - Keep both windows open!
echo - If you close them, servers stop
echo - Wait for "Compiled successfully!" message
echo - Then open: http://localhost:3000
echo.
echo If you see errors, check the windows that opened.
echo.
echo Press any key to close this window
echo (Servers will keep running in other windows)
pause >nul

