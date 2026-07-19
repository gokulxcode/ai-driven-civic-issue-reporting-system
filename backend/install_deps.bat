@echo off
title Installing Backend Dependencies
echo.
echo Installing Python dependencies...
echo.
pip install --upgrade pip
pip install -r requirements.txt
echo.
echo Installation complete!
echo.
pause

