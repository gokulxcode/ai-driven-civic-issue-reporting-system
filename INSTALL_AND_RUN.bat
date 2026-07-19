@echo off
title Install Dependencies and Run
color 0C
cls
echo.
echo ========================================
echo   INSTALL DEPENDENCIES AND RUN
echo ========================================
echo.
echo This will:
echo   1. Install all Python dependencies
echo   2. Install all Node.js dependencies  
echo   3. Create configuration files
echo   4. Start both servers
echo.
echo Press any key to continue...
pause >nul

cd /d "%~dp0"

if not exist "package.json" (
    echo [ERROR] Wrong directory!
    pause
    exit /b 1
)

echo.
echo ========================================
echo   INSTALLING BACKEND DEPENDENCIES
echo ========================================
echo.

cd backend
echo Installing Python packages...
echo This may take several minutes...
echo.

echo Upgrading pip, setuptools, and wheel...
pip install --upgrade pip setuptools wheel

echo.
echo Installing Python packages from requirements...
pip install -r requirements-minimal.txt
if errorlevel 1 (
    echo.
    echo [WARNING] Some packages failed to install from requirements file.
    echo Attempting to install packages individually...
    echo.
    pip install Flask==3.0.0
    pip install Flask-CORS==4.0.0
    pip install Flask-SQLAlchemy==3.1.1
    pip install PyMySQL==1.1.0
    pip install "Pillow>=10.2.0"
    pip install python-dotenv==1.0.0
    pip install Werkzeug==3.0.1
    pip install "numpy>=1.26.0"
    pip install "cryptography>=41.0.7"
)

echo.
echo Optional: Installing TensorFlow (may skip if not compatible)...
pip install tensorflow>=2.20.0 >nul 2>&1
if errorlevel 1 (
    echo TensorFlow skipped - app will work without ML predictions
) else (
    echo TensorFlow installed successfully
)

cd ..

echo.
echo [OK] Backend dependencies installed
echo.

echo ========================================
echo   INSTALLING FRONTEND DEPENDENCIES
echo ========================================
echo.

if not exist "node_modules" (
    echo Installing Node.js packages...
    echo This may take several minutes...
    echo.
    call npm install
    if errorlevel 1 (
        echo [ERROR] Frontend installation failed!
        pause
        exit /b 1
    )
) else (
    echo Dependencies already installed
)

echo.
echo [OK] Frontend dependencies installed
echo.

echo ========================================
echo   CREATING CONFIGURATION FILES
echo ========================================
echo.

if not exist ".env" (
    echo REACT_APP_API_URL=http://localhost:5000/api > .env
    echo Created frontend .env
)

if not exist "backend\.env" (
    if exist "backend\env.example" (
        copy "backend\env.example" "backend\.env" >nul
        echo Created backend .env
    ) else (
        (
            echo MYSQL_HOST=localhost
            echo MYSQL_PORT=3306
            echo MYSQL_USER=root
            echo MYSQL_PASSWORD=
            echo MYSQL_DATABASE=civic_issues
        ) > backend\.env
        echo Created basic backend .env
    )
)

echo.
echo [OK] Configuration files ready
echo.

echo ========================================
echo   STARTING SERVERS
echo ========================================
echo.

echo Starting Backend Server (Port 5000)...
start "BACKEND - DO NOT CLOSE" cmd /k "cd /d %~dp0backend && title Backend Server && color 0A && echo. && echo ======================================== && echo BACKEND SERVER STARTED && echo ======================================== && echo Port: 5000 && echo URL: http://localhost:5000 && echo. && python app.py"

echo Waiting 10 seconds...
timeout /t 10 /nobreak >nul

echo.
echo Starting Frontend Server (Port 3000)...
start "FRONTEND - DO NOT CLOSE" cmd /k "cd /d %~dp0 && start_frontend.bat"

echo.
echo ========================================
echo   SERVERS ARE STARTING!
echo ========================================
echo.
echo Two windows opened:
echo   [1] Backend - Flask server
echo   [2] Frontend - React server
echo.
echo IMPORTANT:
echo - Keep BOTH windows OPEN!
echo - Wait 30-60 seconds for compilation
echo - Then open: http://localhost:3000
echo.
echo Check windows for any error messages.
echo.
echo Press any key to close this window...
pause >nul

