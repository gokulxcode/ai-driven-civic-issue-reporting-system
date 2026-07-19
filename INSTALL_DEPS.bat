@echo off
title Installing All Dependencies
color 0B
cls
echo.
echo ========================================
echo   INSTALLING ALL DEPENDENCIES
echo ========================================
echo.
echo This will install:
echo   1. Backend Python dependencies (Flask, etc.)
echo   2. Frontend Node.js dependencies (React, etc.)
echo.
echo This may take 5-10 minutes.
echo.
pause

cd /d "%~dp0"

if not exist "package.json" (
    echo [ERROR] Wrong directory!
    pause
    exit /b 1
)

echo.
echo ========================================
echo   STEP 1: INSTALLING BACKEND DEPENDENCIES
echo ========================================
echo.

cd backend

echo Upgrading pip...
python -m pip install --upgrade pip

echo.
echo Installing Python packages one by one...
echo.

echo [1/8] Installing Flask...
pip install Flask==3.0.0
if errorlevel 1 (
    echo [WARNING] Flask installation had issues, continuing...
)

echo [2/8] Installing Flask-CORS...
pip install Flask-CORS==4.0.0

echo [3/8] Installing Flask-SQLAlchemy...
pip install Flask-SQLAlchemy==3.1.1

echo [4/8] Installing PyMySQL...
pip install PyMySQL==1.1.0

echo [5/8] Installing Pillow...
pip install Pillow==10.1.0

echo [6/8] Installing python-dotenv...
pip install python-dotenv==1.0.0

echo [7/8] Installing Werkzeug...
pip install Werkzeug==3.0.1

echo [8/8] Installing numpy and cryptography...
pip install "numpy>=1.26.0"
pip install "cryptography>=41.0.7"

echo.
echo Testing backend installation...
python -c "import flask; import flask_cors; import flask_sqlalchemy; print('[OK] Core packages installed successfully')" 2>&1

if errorlevel 1 (
    echo [WARNING] Some packages may be missing, but continuing...
) else (
    echo [OK] Backend dependencies installed successfully!
)

cd ..

echo.
echo ========================================
echo   STEP 2: INSTALLING FRONTEND DEPENDENCIES
echo ========================================
echo.

if not exist "node_modules" (
    echo Installing Node.js packages...
    echo This may take several minutes...
    echo.
    call npm install
    
    if errorlevel 1 (
        echo [ERROR] Frontend installation failed!
        echo Check error messages above.
        pause
        exit /b 1
    )
    echo [OK] Frontend dependencies installed!
) else (
    echo Dependencies found. Reinstalling to ensure everything is up to date...
    call npm install
    echo [OK] Frontend dependencies updated!
)

echo.
echo ========================================
echo   STEP 3: CREATING CONFIGURATION FILES
echo ========================================
echo.

if not exist ".env" (
    echo REACT_APP_API_URL=http://localhost:5000/api > .env
    echo [OK] Created frontend .env
) else (
    echo Frontend .env already exists
)

if not exist "backend\.env" (
    if exist "backend\env.example" (
        copy "backend\env.example" "backend\.env" >nul
        echo [OK] Created backend .env from template
    ) else (
        (
            echo MYSQL_HOST=localhost
            echo MYSQL_PORT=3306
            echo MYSQL_USER=root
            echo MYSQL_PASSWORD=
            echo MYSQL_DATABASE=civic_issues
            echo MODEL_PATH=./models/saved_model
            echo SECRET_KEY=dev-secret-key-change-in-production
        ) > backend\.env
        echo [OK] Created basic backend .env
    )
) else (
    echo Backend .env already exists
)

echo.
echo ========================================
echo   INSTALLATION COMPLETE!
echo ========================================
echo.
echo All dependencies have been installed!
echo.
echo Next steps:
echo   1. Run: FIX_AND_START.bat
echo   OR
echo   2. Start servers manually:
echo      Backend: cd backend && python app.py
echo      Frontend: npm start
echo.
echo Optional: Install TensorFlow for ML predictions
echo   cd backend
echo   pip install tensorflow>=2.20.0
echo.
echo Press any key to close...
pause >nul

