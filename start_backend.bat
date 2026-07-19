@echo off
title Flask Backend Server
cd /d "%~dp0backend"
echo ========================================
echo Starting Flask Backend Server
echo ========================================
echo.
echo Directory: %CD%
echo.
python app.py
pause
