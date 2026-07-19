@echo off
echo ========================================
echo Civic Issue Reporting System - Setup Check
echo ========================================
echo.

echo [1/5] Checking Node.js...
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo   [X] Node.js not found! Install from https://nodejs.org/
    goto :error
) else (
    node --version
    echo   [OK] Node.js installed
)
echo.

echo [2/5] Checking npm...
where npm >nul 2>&1
if %errorlevel% neq 0 (
    echo   [X] npm not found!
    goto :error
) else (
    npm --version
    echo   [OK] npm installed
)
echo.

echo [3/5] Checking Python...
where python >nul 2>&1
if %errorlevel% neq 0 (
    echo   [X] Python not found! Install from https://python.org/
    goto :error
) else (
    python --version
    echo   [OK] Python installed
)
echo.

echo [4/5] Checking Frontend Dependencies...
if not exist "node_modules" (
    echo   [!] node_modules not found - run: npm install
) else (
    echo   [OK] Frontend dependencies found
)
echo.

echo [5/5] Checking Backend Dependencies...
if not exist "backend\venv" (
    echo   [!] Virtual environment not found (optional)
)
if not exist "backend\.env" (
    echo   [!] .env file not found - copy env.example to .env
) else (
    echo   [OK] Backend .env file found
)
echo.

echo ========================================
echo Setup Check Complete
echo ========================================
echo.
echo Next Steps:
echo 1. Run: npm install (if node_modules missing)
echo 2. Run: cd backend ^&^& pip install -r requirements.txt
echo 3. Create backend\.env file with MySQL credentials
echo 4. Run: start_all.bat to start both servers
echo.
goto :end

:error
echo.
echo ========================================
echo Setup Check Failed
echo ========================================
echo Please install missing dependencies and try again.
pause
exit /b 1

:end
pause

