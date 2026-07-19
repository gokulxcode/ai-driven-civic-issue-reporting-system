@echo off
title Debug and Run - Step by Step
color 0E
cls
echo.
echo ========================================
echo   DEBUG AND RUN - STEP BY STEP
echo ========================================
echo.

cd /d "%~dp0"

echo [1/6] Checking directory...
if not exist "package.json" (
    echo [ERROR] Wrong directory! Must be in UrbanSetu-main folder.
    echo Current: %CD%
    pause
    exit /b 1
)
echo [OK] In correct directory
echo.

echo [2/6] Checking Python...
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python not found!
    echo Install from: https://python.org/
    pause
    exit /b 1
)
python --version
echo [OK] Python found
echo.

echo [3/6] Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js not found!
    echo Install from: https://nodejs.org/
    pause
    exit /b 1
)
node --version
echo [OK] Node.js found
echo.

echo [4/6] Installing Backend Dependencies...
cd backend
echo Testing Flask import...
python -c "import flask" >nul 2>&1
if errorlevel 1 (
    echo Flask not installed. Installing...
    pip install --upgrade pip
    pip install -r requirements-minimal.txt
    if errorlevel 1 (
        echo [ERROR] Backend installation failed!
        echo Check error messages above.
        cd ..
        pause
        exit /b 1
    )
) else (
    echo [OK] Backend dependencies already installed
)
cd ..
echo.

echo [5/6] Installing Frontend Dependencies...
if not exist "node_modules" (
    echo Dependencies not found. Installing...
    call npm install
    if errorlevel 1 (
        echo [ERROR] Frontend installation failed!
        echo Check error messages above.
        pause
        exit /b 1
    )
) else (
    echo [OK] Frontend dependencies found
)
echo.

echo [6/6] Creating Configuration Files...
if not exist ".env" (
    echo REACT_APP_API_URL=http://localhost:5000/api > .env
    echo Created frontend .env
)

if not exist "backend\.env" (
    if exist "backend\env.example" (
        copy "backend\env.example" "backend\.env" >nul
        echo Created backend .env
    ) else (
        (
            echo MYSQL_HOST=localhost
            echo MYSQL_PORT=3306
            echo MYSQL_USER=root
            echo MYSQL_PASSWORD=
            echo MYSQL_DATABASE=civic_issues
        ) > backend\.env
        echo Created basic backend .env
    )
)
echo [OK] Configuration files ready
echo.

echo ========================================
echo   STARTING SERVERS
echo ========================================
echo.

echo Starting Backend Server...
echo Opening window...
start "BACKEND SERVER - CHECK FOR ERRORS" cmd /k "cd /d %~dp0backend && title BACKEND && color 0A && echo. && echo ======================================== && echo BACKEND SERVER && echo ======================================== && echo. && echo If you see errors below, note them down. && echo. && python app.py"

echo Waiting 10 seconds for backend to start...
timeout /t 10 /nobreak >nul

echo.
echo Starting Frontend Server...
echo Opening window...
start "FRONTEND SERVER - CHECK FOR ERRORS" cmd /k "cd /d %~dp0 && title FRONTEND && color 0B && echo. && echo ======================================== && echo FRONTEND SERVER && echo ======================================== && echo. && echo If you see errors below, note them down. && echo. && npm start"

echo.
echo ========================================
echo   SERVERS STARTED
echo ========================================
echo.
echo Two windows opened. Check them for:
echo.
echo BACKEND WINDOW:
echo   ✓ Should show: "Running on http://0.0.0.0:5000"
echo   ✗ If errors, check database connection or dependencies
echo.
echo FRONTEND WINDOW:
echo   ✓ Should show: "Compiled successfully!"
echo   ✗ If errors, check dependencies or port conflicts
echo.
echo ========================================
echo   WAIT 30-60 SECONDS
echo ========================================
echo.
echo Then:
echo   1. Check both windows for errors
echo   2. Wait for "Compiled successfully!"
echo   3. Open browser: http://localhost:3000
echo.
echo If you see errors in the windows, note them down
echo and share them for help.
echo.
echo Press any key to close this window...
pause >nul

