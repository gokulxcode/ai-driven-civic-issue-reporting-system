@echo off
title Frontend Server
color 0B
cd /d "%~dp0"
set NODE_OPTIONS=--max-old-space-size=8192
echo.
echo ========================================
echo FRONTEND SERVER STARTED
echo ========================================
echo Port: 3000
echo URL: http://localhost:3000
echo Memory limit: 8GB
echo.
npm start
