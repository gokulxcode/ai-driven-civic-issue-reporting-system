@echo off
title Fixing TensorFlow Installation
color 0B
echo.
echo ========================================
echo   FIXING TENSORFLOW INSTALLATION
echo ========================================
echo.

cd /d "%~dp0"

echo This will install TensorFlow compatible with Python 3.13
echo.
echo If you don't need ML predictions, you can skip this.
echo The app will work without TensorFlow.
echo.
pause

echo.
echo Installing TensorFlow 2.20+ (compatible with Python 3.13)...
pip install --upgrade pip
pip install tensorflow>=2.20.0

if errorlevel 1 (
    echo.
    echo [WARNING] TensorFlow installation failed or not needed.
    echo You can still use the app without ML predictions.
    echo.
    echo Install other dependencies:
    pip install -r requirements-minimal.txt
) else (
    echo.
    echo [OK] TensorFlow installed successfully!
    echo.
    echo Installing remaining dependencies...
    pip install -r requirements-minimal.txt
)

echo.
echo ========================================
echo   INSTALLATION COMPLETE
echo ========================================
echo.
echo You can now start the server:
echo   python app.py
echo.
echo Note: ML predictions will work if TensorFlow is installed,
echo       otherwise you can manually select categories.
echo.
pause

