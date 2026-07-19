@echo off
echo ========================================
echo Starting Civic Issue Reporting System
echo ========================================
echo.
echo This will start both backend and frontend
echo Make sure MySQL is running first!
echo.
pause

echo Starting Backend Server...
start "Flask Backend" cmd /k "cd backend && python app.py"

timeout /t 3 /nobreak >nul

echo Starting Frontend...
start "React Frontend" cmd /k "npm start"

echo.
echo ========================================
echo Both servers are starting...
echo Backend: http://localhost:5000
echo Frontend: http://localhost:3000
echo ========================================
echo.
echo Press any key to exit this window
echo (Servers will continue running in separate windows)
pause

