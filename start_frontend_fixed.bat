@echo off
echo ========================================
echo Starting React Frontend
echo ========================================
echo.

echo Checking Node.js...
node --version
if errorlevel 1 (
    echo ERROR: Node.js not found!
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

echo.
echo Checking npm...
npm --version
if errorlevel 1 (
    echo ERROR: npm not found!
    pause
    exit /b 1
)

echo.
echo Checking dependencies...
if not exist node_modules (
    echo node_modules not found. Installing dependencies...
    call npm install
    echo.
) else (
    echo Dependencies found.
)

echo.
echo Checking .env file...
if not exist .env (
    echo Creating .env file...
    echo REACT_APP_API_URL=http://localhost:5000/api > .env
    echo .env file created!
)

echo.
echo ========================================
echo Starting React Development Server...
echo ========================================
echo Server will run on: http://localhost:3000
echo Browser should open automatically
echo.
echo Press Ctrl+C to stop the server
echo ========================================
echo.

call npm start

pause


