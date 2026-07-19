@echo off
title Diagnosing Issues
color 0E
echo.
echo ========================================
echo   DIAGNOSING SETUP ISSUES
echo ========================================
echo.

cd /d "%~dp0"

echo [1/6] Checking current directory...
echo Current: %CD%
if not exist "package.json" (
    echo [ERROR] Not in correct directory! package.json not found.
    echo Please run this from UrbanSetu-main folder.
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
) else (
    python --version
    echo [OK] Python installed
)
echo.

echo [3/6] Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js not found!
    echo Install from: https://nodejs.org/
    pause
    exit /b 1
) else (
    node --version
    echo [OK] Node.js installed
)
echo.

echo [4/6] Checking dependencies...
if not exist "node_modules" (
    echo [WARNING] Frontend dependencies not installed
    echo Installing now...
    call npm install
    if errorlevel 1 (
        echo [ERROR] npm install failed!
        pause
        exit /b 1
    )
) else (
    echo [OK] Frontend dependencies found
)
echo.

echo [5/6] Checking backend dependencies...
cd backend
python -c "import flask" >nul 2>&1
if errorlevel 1 (
    echo [WARNING] Backend dependencies not installed
    echo Installing now...
    pip install -r requirements.txt
    if errorlevel 1 (
        echo [ERROR] pip install failed!
        cd ..
        pause
        exit /b 1
    )
) else (
    echo [OK] Backend dependencies found
)
cd ..
echo.

echo [6/6] Checking configuration files...
if not exist "backend\.env" (
    echo [WARNING] Backend .env missing
    if exist "backend\env.example" (
        copy "backend\env.example" "backend\.env" >nul
        echo [OK] Created backend\.env from template
        echo [IMPORTANT] Edit backend\.env with MySQL credentials!
    ) else (
        echo [ERROR] env.example not found!
    )
) else (
    echo [OK] Backend .env exists
)

if not exist ".env" (
    echo [WARNING] Frontend .env missing
    echo REACT_APP_API_URL=http://localhost:5000/api > .env
    echo [OK] Created frontend .env
) else (
    echo [OK] Frontend .env exists
)
echo.

echo ========================================
echo   DIAGNOSIS COMPLETE
echo ========================================
echo.
echo All checks passed! Ready to start servers.
echo.
echo Press any key to start both servers...
pause >nul

echo.
echo Starting servers...
start "Flask Backend" cmd /k "cd /d %~dp0backend && python app.py"
timeout /t 5 /nobreak >nul
start "React Frontend" cmd /k "cd /d %~dp0 && npm start"

echo.
echo ========================================
echo   SERVERS STARTING!
echo ========================================
echo.
echo Two windows opened:
echo - Backend: http://localhost:5000
echo - Frontend: http://localhost:3000
echo.
echo Wait for "Compiled successfully!" then open browser.
echo.
pause

