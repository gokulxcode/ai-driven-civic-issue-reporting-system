@echo off
title FIX AND RUN - Complete Setup
color 0E
cls
echo.
echo ========================================
echo   COMPLETE FIX AND RUN
echo   This will fix everything and start servers
echo ========================================
echo.

cd /d "%~dp0"

REM Verify we're in correct directory
if not exist "package.json" (
    echo [ERROR] Not in UrbanSetu-main folder!
    echo Current: %CD%
    echo Please run this from UrbanSetu-main folder.
    pause
    exit /b 1
)

echo [OK] In correct directory: %CD%
echo.

echo ========================================
echo   STEP 1: Installing Backend Dependencies
echo ========================================
echo.
cd backend
echo Installing Python packages...
echo This may take a few minutes...
pip install -r requirements.txt
if errorlevel 1 (
    echo [ERROR] Failed to install backend dependencies!
    echo Check error messages above.
    cd ..
    pause
    exit /b 1
)
echo [OK] Backend dependencies installed
cd ..
echo.

echo ========================================
echo   STEP 2: Installing Frontend Dependencies
echo ========================================
echo.
if not exist "node_modules" (
    echo Installing Node.js packages...
    echo This may take a few minutes...
    call npm install
    if errorlevel 1 (
        echo [ERROR] Failed to install frontend dependencies!
        pause
        exit /b 1
    )
    echo [OK] Frontend dependencies installed
) else (
    echo [OK] Frontend dependencies already installed
)
echo.

echo ========================================
echo   STEP 3: Creating Configuration Files
echo ========================================
echo.

REM Create frontend .env
if not exist ".env" (
    echo REACT_APP_API_URL=http://localhost:5000/api > .env
    echo [OK] Created frontend .env
) else (
    echo [OK] Frontend .env exists
)

REM Create backend .env
if not exist "backend\.env" (
    if exist "backend\env.example" (
        copy "backend\env.example" "backend\.env" >nul
        echo [OK] Created backend .env from template
        echo [WARNING] Edit backend\.env with MySQL credentials if needed
    ) else (
        echo [WARNING] env.example not found, creating basic .env
        (
            echo MYSQL_HOST=localhost
            echo MYSQL_PORT=3306
            echo MYSQL_USER=root
            echo MYSQL_PASSWORD=
            echo MYSQL_DATABASE=civic_issues
            echo MODEL_PATH=./models/saved_model
            echo SECRET_KEY=dev-secret-key
        ) > backend\.env
        echo [OK] Created basic backend .env
    )
) else (
    echo [OK] Backend .env exists
)
echo.

echo ========================================
echo   STEP 4: Testing Setup
echo ========================================
echo.

REM Test Python imports
cd backend
python -c "import flask; import flask_cors; import flask_sqlalchemy; print('[OK] All Python packages available')" 2>&1
if errorlevel 1 (
    echo [ERROR] Python packages missing!
    echo Reinstalling...
    pip install --upgrade -r requirements.txt
)
cd ..

echo.
echo ========================================
echo   STEP 5: Starting Servers
echo ========================================
echo.

echo Starting Backend Server (Port 5000)...
start "=== BACKEND SERVER - DO NOT CLOSE ===" cmd /k "cd /d %~dp0backend && echo. && echo ======================================== && echo FLASK BACKEND SERVER && echo ======================================== && echo Port: 5000 && echo URL: http://localhost:5000 && echo API: http://localhost:5000/api/health && echo. && echo Starting server... && echo. && python app.py"

echo Waiting 10 seconds for backend to initialize...
timeout /t 10 /nobreak >nul

echo.
echo Starting Frontend Server (Port 3000)...
start "=== FRONTEND SERVER - DO NOT CLOSE ===" cmd /k "cd /d %~dp0 && echo. && echo ======================================== && echo REACT FRONTEND SERVER && echo ======================================== && echo Port: 3000 && echo URL: http://localhost:3000 && echo. && echo Starting server... && echo. && npm start"

echo.
echo ========================================
echo   SERVERS ARE STARTING!
echo ========================================
echo.
echo Two windows have opened:
echo.
echo [Window 1] Backend Server
echo   - Check for: "Running on http://0.0.0.0:5000"
echo   - If you see errors, note them down
echo.
echo [Window 2] Frontend Server  
echo   - Wait for: "Compiled successfully!"
echo   - Browser should open automatically
echo   - If you see errors, note them down
echo.
echo ========================================
echo   NEXT STEPS:
echo ========================================
echo.
echo 1. Wait 30-60 seconds for compilation
echo 2. Check both windows for errors
echo 3. Open browser: http://localhost:3000
echo 4. Test backend: http://localhost:5000/api/health
echo.
echo IMPORTANT:
echo - Keep both windows OPEN!
echo - If you close them, servers stop
echo - If you see errors, check the messages
echo.
echo ========================================
echo.
pause

