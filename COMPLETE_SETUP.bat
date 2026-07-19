@echo off
title Complete Setup and Run
color 0A
cls
echo.
echo ========================================
echo   COMPLETE SETUP AND RUN
echo   One-Click Solution
echo ========================================
echo.
echo This will:
echo   1. Install all dependencies
echo   2. Create configuration files
echo   3. Start both servers
echo.
echo Press any key to continue or Ctrl+C to cancel...
pause >nul

cd /d "%~dp0"

REM Check directory
if not exist "package.json" (
    echo [ERROR] Wrong directory! Must be in UrbanSetu-main folder.
    pause
    exit /b 1
)

echo.
echo ========================================
echo   INSTALLING DEPENDENCIES
echo ========================================
echo.

REM Install backend
echo Installing backend dependencies...
cd backend
pip install --upgrade pip >nul 2>&1

REM Try to install TensorFlow first (may fail on some Python versions)
echo Installing TensorFlow (optional - may skip if not compatible)...
pip install tensorflow>=2.20.0 >nul 2>&1

REM Install other dependencies (required)
echo Installing other dependencies...
pip install -r requirements-minimal.txt
if errorlevel 1 (
    echo [ERROR] Backend installation failed!
    cd ..
    pause
    exit /b 1
)
cd ..
echo [OK] Backend ready
echo [NOTE] If TensorFlow install was skipped, ML predictions won't work
echo        but you can still use the app with manual category selection.

REM Install frontend
echo Installing frontend dependencies...
if not exist "node_modules" (
    call npm install
    if errorlevel 1 (
        echo [ERROR] Frontend installation failed!
        pause
        exit /b 1
    )
)
echo [OK] Frontend ready

echo.
echo ========================================
echo   CREATING CONFIG FILES
echo ========================================
echo.

REM Create .env files
if not exist ".env" (
    echo REACT_APP_API_URL=http://localhost:5000/api > .env
)

if not exist "backend\.env" (
    if exist "backend\env.example" (
        copy "backend\env.example" "backend\.env" >nul
    ) else (
        (
            echo MYSQL_HOST=localhost
            echo MYSQL_PORT=3306
            echo MYSQL_USER=root
            echo MYSQL_PASSWORD=
            echo MYSQL_DATABASE=civic_issues
        ) > backend\.env
    )
)

echo [OK] Configuration files ready

echo.
echo ========================================
echo   STARTING SERVERS
echo ========================================
echo.

echo [1/2] Starting Backend...
start "BACKEND" cmd /k "cd /d %~dp0backend && python app.py"
timeout /t 8 /nobreak >nul

echo [2/2] Starting Frontend...
start "FRONTEND" cmd /k "cd /d %~dp0 && npm start"

echo.
echo ========================================
echo   DONE!
echo ========================================
echo.
echo Two windows opened - keep them open!
echo.
echo Wait 30 seconds, then open:
echo   http://localhost:3000
echo.
echo Press any key to close this window...
pause >nul

