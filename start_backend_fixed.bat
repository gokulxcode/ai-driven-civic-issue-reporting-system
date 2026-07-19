@echo off
echo ========================================
echo Starting Flask Backend Server
echo ========================================
cd backend

echo Checking Python...
python --version
if errorlevel 1 (
    echo ERROR: Python not found!
    echo Please install Python from https://python.org/
    pause
    exit /b 1
)

echo.
echo Checking .env file...
if not exist .env (
    echo WARNING: .env file not found!
    echo Creating .env from template...
    copy env.example .env
    echo.
    echo IMPORTANT: Please edit .env file with your MySQL credentials!
    echo.
    pause
)

echo.
echo Installing/updating dependencies...
pip install -r requirements.txt

echo.
echo ========================================
echo Starting Flask Server...
echo ========================================
echo Server will run on: http://localhost:5000
echo API Health: http://localhost:5000/api/health
echo.
echo Press Ctrl+C to stop the server
echo ========================================
echo.

python app.py

pause


