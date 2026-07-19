@echo off
title RUNNING SERVERS NOW
color 0C
cls
echo.
echo ========================================
echo   FORCING SERVERS TO START
echo ========================================
echo.

cd /d "%~dp0"

echo [1] Checking directory...
if not exist "package.json" (
    echo ERROR: Wrong directory!
    echo Current: %CD%
    pause
    exit /b 1
)
echo OK: In correct directory
echo.

echo [2] Creating .env files...
if not exist ".env" (
    echo REACT_APP_API_URL=http://localhost:5000/api > .env
    echo Created frontend .env
)
if not exist "backend\.env" (
    if exist "backend\env.example" (
        copy "backend\env.example" "backend\.env" >nul
        echo Created backend .env
    )
)
echo.

echo [3] Starting Backend Server...
echo Opening backend window...
start "BACKEND - DO NOT CLOSE" cmd /k "cd /d %~dp0backend && title Flask Backend && color 0A && echo. && echo ======================================== && echo FLASK BACKEND SERVER && echo ======================================== && echo. && echo Starting on port 5000... && echo. && python app.py"

echo Waiting 8 seconds for backend to start...
timeout /t 8 /nobreak >nul

echo.
echo [4] Starting Frontend Server...
echo Opening frontend window...
start "FRONTEND - DO NOT CLOSE" cmd /k "cd /d %~dp0 && title React Frontend && color 0B && echo. && echo ======================================== && echo REACT FRONTEND SERVER && echo ======================================== && echo. && echo Starting on port 3000... && echo. && npm start"

echo.
echo ========================================
echo   SERVERS STARTED!
echo ========================================
echo.
echo Two windows opened:
echo   [BACKEND]  - Flask server (port 5000)
echo   [FRONTEND] - React server (port 3000)
echo.
echo IMPORTANT:
echo - DO NOT CLOSE the two windows that opened!
echo - Wait 30 seconds for compilation
echo - Then open: http://localhost:3000
echo.
echo If you see errors in the windows, note them down.
echo.
echo Press any key to close this window
echo (Servers keep running in other windows)
pause >nul


