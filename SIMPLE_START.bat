@echo off
title Simple Start - Civic Issue Reporting
color 0A
cls
echo.
echo ========================================
echo   SIMPLE START - CIVIC ISSUE REPORTING
echo ========================================
echo.
echo This will:
echo 1. Check and install dependencies
echo 2. Create missing .env files
echo 3. Start both servers
echo.
echo Press Ctrl+C to cancel, or
pause

cd /d "%~dp0"

REM Install frontend deps if needed
if not exist "node_modules" (
    echo.
    echo Installing frontend dependencies (this may take a few minutes)...
    call npm install
)

REM Install backend deps if needed
cd backend
python -c "import flask" >nul 2>&1
if errorlevel 1 (
    echo.
    echo Installing backend dependencies...
    pip install -r requirements.txt
)
cd ..

REM Create .env files
if not exist ".env" (
    echo REACT_APP_API_URL=http://localhost:5000/api > .env
)

if not exist "backend\.env" (
    if exist "backend\env.example" (
        copy "backend\env.example" "backend\.env" >nul
    )
)

echo.
echo ========================================
echo   STARTING SERVERS
echo ========================================
echo.
echo Opening two windows:
echo - Backend (Python/Flask)
echo - Frontend (React)
echo.
echo Please wait...
echo.

start "Backend Server" cmd /k "cd /d %~dp0backend && echo Starting Flask Backend... && python app.py"
timeout /t 5 /nobreak >nul
start "Frontend Server" cmd /k "cd /d %~dp0 && echo Starting React Frontend... && npm start"

echo.
echo ========================================
echo   SERVERS ARE STARTING!
echo ========================================
echo.
echo Check the two windows that opened.
echo.
echo Backend should show: "Running on http://0.0.0.0:5000"
echo Frontend should show: "Compiled successfully!"
echo.
echo Then open: http://localhost:3000
echo.
echo Press any key to close this window
echo (Servers will keep running in other windows)
pause >nul

