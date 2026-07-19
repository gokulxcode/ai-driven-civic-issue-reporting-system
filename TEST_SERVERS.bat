@echo off
title Testing Servers
color 0B
echo.
echo ========================================
echo   TESTING SERVER CONNECTIONS
echo ========================================
echo.

echo Testing Backend (Port 5000)...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:5000/api/health' -TimeoutSec 2 -UseBasicParsing; Write-Host '[OK] Backend is running!' -ForegroundColor Green; Write-Host $response.Content } catch { Write-Host '[FAIL] Backend not responding' -ForegroundColor Red; Write-Host 'Error:' $_.Exception.Message }"

echo.
echo Testing Frontend (Port 3000)...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:3000' -TimeoutSec 2 -UseBasicParsing; Write-Host '[OK] Frontend is running!' -ForegroundColor Green } catch { Write-Host '[FAIL] Frontend not responding' -ForegroundColor Red; Write-Host 'Error:' $_.Exception.Message }"

echo.
echo ========================================
echo   TEST COMPLETE
echo ========================================
echo.
echo If both show [FAIL], servers are not running.
echo Run DIAGNOSE_AND_FIX.bat first.
echo.
pause

