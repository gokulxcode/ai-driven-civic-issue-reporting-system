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
echo   - Backend Python dependencies (Flask, etc.)
echo   - Frontend Node.js dependencies (React, etc.)
echo.
echo This may take 5-10 minutes.
echo.
pause

cd /d "%~dp0"

if not exist "package.json" (
    echo [ERROR] Wrong directory! Must be in UrbanSetu-main folder.
    pause
    exit /b 1
)

echo.
echo ========================================
echo   STEP 1: CHECKING REQUIREMENTS
echo ========================================
echo.

echo Checking Python...
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python not found!
    echo Install from: https://python.org/
    pause
    exit /b 1
)
python --version
echo [OK] Python found
echo.

echo Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js not found!
    echo Install from: https://nodejs.org/
    pause
    exit /b 1
)
node --version
echo [OK] Node.js found
echo.

echo ========================================
echo   STEP 2: INSTALLING BACKEND DEPENDENCIES
echo ========================================
echo.

cd backend

echo Upgrading pip...
python -m pip install --upgrade pip

echo.
echo Installing Python packages one by one...
echo.

echo [1/9] Installing Flask...
pip install Flask==3.0.0

echo [2/9] Installing Flask-CORS...
pip install Flask-CORS==4.0.0

echo [3/9] Installing Flask-SQLAlchemy...
pip install Flask-SQLAlchemy==3.1.1

echo [4/9] Installing PyMySQL...
pip install PyMySQL==1.1.0

echo [5/9] Installing Pillow...
pip install Pillow==10.1.0

echo [6/9] Installing python-dotenv...
pip install python-dotenv==1.0.0

echo [7/9] Installing Werkzeug...
pip install Werkzeug==3.0.1

echo [8/9] Installing numpy...
pip install "numpy>=1.26.0"

echo [9/9] Installing cryptography...
pip install "cryptography>=41.0.7"

echo.
echo Testing backend installation...
python -c "import flask; import flask_cors; import flask_sqlalchemy; print('[OK] Core packages installed successfully!')" 2>&1
if errorlevel 1 (
    echo [ERROR] Some packages may not be installed correctly!
    echo Check error messages above.
    cd ..
    pause
    exit /b 1
)

cd ..
echo.
echo [OK] Backend dependencies installed successfully!
echo.

echo ========================================
echo   STEP 3: INSTALLING FRONTEND DEPENDENCIES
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
) else (
    echo node_modules folder exists, checking...
    if not exist "node_modules\react" (
        echo Some packages missing, reinstalling...
        call npm install
    ) else (
        echo [OK] Frontend dependencies already installed
    )
)

echo.
echo Testing frontend installation...
if exist "node_modules\react" (
    echo [OK] React is installed!
) else (
    echo [WARNING] React may not be installed correctly
)

echo.
echo [OK] Frontend dependencies installed!
echo.

echo ========================================
echo   STEP 4: CREATING CONFIGURATION FILES
echo ========================================
echo.

if not exist ".env" (
    echo REACT_APP_API_URL=http://localhost:5000/api > .env
    echo [OK] Created frontend .env
) else (
    echo [OK] Frontend .env exists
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
    echo [OK] Backend .env exists
)

echo.
echo ========================================
echo   INSTALLATION COMPLETE!
echo ========================================
echo.
echo All dependencies installed successfully!
echo.
echo Next Steps:
echo   1. Run: FIX_AND_START.bat
echo   OR
echo   2. Start servers manually:
echo      Backend: cd backend ^&^& python app.py
echo      Frontend: npm start
echo.
echo ========================================
echo.
pause

