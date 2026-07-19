@echo off
title Check and Install Backend Dependencies
color 0B
cls
echo.
echo ========================================
echo   CHECKING AND INSTALLING DEPENDENCIES
echo ========================================
echo.

cd /d "%~dp0"

echo [1] Checking Python...
python --version
if errorlevel 1 (
    echo [ERROR] Python not found!
    pause
    exit /b 1
)
echo [OK] Python found
echo.

echo [2] Upgrading pip...
python -m pip install --upgrade pip
echo.

echo [3] Installing dependencies...
echo This may take several minutes...
echo.
pip install -r requirements-minimal.txt

if errorlevel 1 (
    echo.
    echo [ERROR] Installation failed!
    echo Check error messages above.
    pause
    exit /b 1
)

echo.
echo [4] Testing installation...
python -c "import flask; import flask_cors; import flask_sqlalchemy; print('[OK] All packages installed successfully!')"

if errorlevel 1 (
    echo.
    echo [ERROR] Some packages missing!
    echo Try running: pip install -r requirements-minimal.txt
    pause
    exit /b 1
)

echo.
echo ========================================
echo   INSTALLATION COMPLETE!
echo ========================================
echo.
echo Dependencies installed successfully.
echo Now you can start the server with: python app.py
echo.
pause

