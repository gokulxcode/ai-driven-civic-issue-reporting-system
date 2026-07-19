@echo off
title FIX EVERYTHING AND START
color 0C
cls
echo.
echo ========================================
echo   FIX EVERYTHING AND START SERVERS
echo ========================================
echo.
echo This will:
echo   1. Check Python and Node.js
echo   2. Install ALL missing dependencies
echo   3. Create all config files
echo   4. Start both servers
echo.
echo This may take 5-10 minutes on first run.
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
echo   STEP 1: INSTALL BACKEND DEPENDENCIES
echo ========================================
echo.

cd backend

echo Upgrading pip...
python -m pip install --upgrade pip

echo.
echo Installing Python packages...
echo This will take several minutes...
echo.
pip install Flask==3.0.0
pip install Flask-CORS==4.0.0
pip install Flask-SQLAlchemy==3.1.1
pip install PyMySQL==1.1.0
pip install Pillow==10.1.0
pip install python-dotenv==1.0.0
pip install Werkzeug==3.0.1
pip install "numpy>=1.26.0"
pip install "cryptography>=41.0.7"

echo.
echo Testing installation...
python -c "import flask; import flask_cors; import flask_sqlalchemy; print('[OK] Core packages installed')"
if errorlevel 1 (
    echo [ERROR] Installation failed! Check messages above.
    cd ..
    pause
    exit /b 1
)

cd ..
echo [OK] Backend dependencies installed
echo.

echo ========================================
echo   STEP 2: INSTALL FRONTEND DEPENDENCIES
echo ========================================
echo.

if not exist "node_modules" (
    echo Installing Node.js packages...
    echo This will take several minutes...
    echo.
    call npm install
    if errorlevel 1 (
        echo [ERROR] Frontend installation failed!
        pause
        exit /b 1
    )
) else (
    echo Dependencies found, checking...
    if not exist "node_modules\react" (
        echo Reinstalling dependencies...
        call npm install
    ) else (
        echo [OK] Dependencies already installed
    )
)

echo [OK] Frontend dependencies installed
echo.

echo ========================================
echo   STEP 3: CREATE CONFIG FILES
echo ========================================
echo.

if not exist ".env" (
    echo REACT_APP_API_URL=http://localhost:5000/api > .env
    echo Created frontend .env
) else (
    echo Frontend .env exists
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
            echo MODEL_PATH=./models/saved_model
            echo SECRET_KEY=dev-secret-key
        ) > backend\.env
        echo Created basic backend .env
    )
) else (
    echo Backend .env exists
)

echo.
echo [OK] Configuration files ready
echo.

echo ========================================
echo   STEP 4: TEST BACKEND
echo ========================================
echo.

cd backend
python -c "from app import create_app; app = create_app(); print('[OK] Backend app created successfully')" 2>&1
if errorlevel 1 (
    echo [WARNING] Backend test failed, but continuing...
    echo Check database connection in .env file
) else (
    echo [OK] Backend ready
)
cd ..

echo.
echo ========================================
echo   STEP 5: START SERVERS
echo ========================================
echo.

echo Starting Backend Server (Port 5000)...
start "BACKEND SERVER - DO NOT CLOSE!" cmd /k "cd /d %~dp0backend && title BACKEND && color 0A && echo. && echo ======================================== && echo BACKEND SERVER && echo ======================================== && echo Port: 5000 && echo URL: http://localhost:5000 && echo API: http://localhost:5000/api/health && echo. && echo If you see errors below, note them: && echo. && python app.py"

echo Waiting 10 seconds for backend to start...
timeout /t 10 /nobreak >nul

echo.
echo Starting Frontend Server (Port 3000)...
start "FRONTEND SERVER - DO NOT CLOSE!" cmd /k "cd /d %~dp0 && title FRONTEND && color 0B && echo. && echo ======================================== && echo FRONTEND SERVER && echo ======================================== && echo Port: 3000 && echo URL: http://localhost:3000 && echo. && echo If you see errors below, note them: && echo. && npm start"

echo.
echo ========================================
echo   SERVERS STARTED!
echo ========================================
echo.
echo Two windows have opened:
echo.
echo [Window 1] BACKEND SERVER
echo   Check for: "Running on http://0.0.0.0:5000"
echo   If errors, check:
echo     - Database connection (.env file)
echo     - Dependencies installed
echo.
echo [Window 2] FRONTEND SERVER
echo   Check for: "Compiled successfully!"
echo   If errors, check:
echo     - Dependencies installed
echo     - Port 3000 available
echo.
echo ========================================
echo   WAIT 30-60 SECONDS
echo ========================================
echo.
echo Then open browser: http://localhost:3000
echo.
echo IMPORTANT:
echo - Keep BOTH windows OPEN!
echo - Don't close them while using app
echo - If you see errors, note them down
echo.
echo Press any key to close this window...
pause >nul

