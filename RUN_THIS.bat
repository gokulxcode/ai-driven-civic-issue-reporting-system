@echo off
title RUNNING APPLICATION NOW
color 0A
cls
echo.
echo ========================================
echo   RUNNING APPLICATION NOW
echo ========================================
echo.

cd /d "%~dp0"

REM Verify directory
if not exist "package.json" (
    echo [ERROR] Wrong directory!
    pause
    exit /b 1
)

REM Create .env if missing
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
echo   STARTING BACKEND SERVER
echo ========================================
echo.
start "BACKEND SERVER - PORT 5000" cmd /k "cd /d %~dp0backend && title Backend Server && color 0A && echo. && echo ======================================== && echo BACKEND SERVER (FLASK) && echo ======================================== && echo. && echo Port: 5000 && echo URL: http://localhost:5000 && echo API: http://localhost:5000/api/health && echo. && echo Starting... && echo. && python app.py"

echo Backend server window opened!
echo Waiting 10 seconds...
timeout /t 10 /nobreak >nul

echo.
echo ========================================
echo   STARTING FRONTEND SERVER
echo ========================================
echo.
start "FRONTEND SERVER - PORT 3000" cmd /k "cd /d %~dp0 && title Frontend Server && color 0B && echo. && echo ======================================== && echo FRONTEND SERVER (REACT) && echo ======================================== && echo. && echo Port: 3000 && echo URL: http://localhost:3000 && echo. && echo Starting... && echo. && npm start"

echo Frontend server window opened!
echo.

echo ========================================
echo   SERVERS STARTED!
echo ========================================
echo.
echo Two windows have opened:
echo.
echo [Window 1] Backend Server
echo   - Check for: "Running on http://0.0.0.0:5000"
echo   - If you see errors, copy them
echo.
echo [Window 2] Frontend Server
echo   - Wait for: "Compiled successfully!"
echo   - Browser should open automatically
echo.
echo Wait 30-60 seconds for compilation...
echo.
echo Then open: http://localhost:3000
echo.
echo ========================================
echo.
echo IMPORTANT:
echo - Keep both windows OPEN!
echo - Don't close them while using the app
echo.
echo Press any key to close this window
echo (Servers keep running in other windows)
pause >nul

