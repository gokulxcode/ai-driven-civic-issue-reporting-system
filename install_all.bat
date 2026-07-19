@echo off
title Installing All Dependencies
color 0B
cls
echo.
echo ========================================
echo   INSTALLING ALL DEPENDENCIES
echo ========================================
echo.

cd /d "%~dp0"

echo [1/2] Installing Backend Dependencies...
cd backend
pip install --upgrade pip
pip install -r requirements.txt
if errorlevel 1 (
    echo [ERROR] Backend installation failed!
    cd ..
    pause
    exit /b 1
)
cd ..
echo [OK] Backend dependencies installed
echo.

echo [2/2] Installing Frontend Dependencies...
if not exist "node_modules" (
    npm install
    if errorlevel 1 (
        echo [ERROR] Frontend installation failed!
        pause
        exit /b 1
    )
    echo [OK] Frontend dependencies installed
) else (
    echo [OK] Frontend dependencies already installed
)
echo.

echo ========================================
echo   INSTALLATION COMPLETE!
echo ========================================
echo.
echo Now run: FIX_AND_RUN.bat
echo.
pause

