@echo off
title Recruva AI - Localhost Solution
color 1F
cls
echo.
echo  ╔══════════════════════════════════════════════════════════════════════════════╗
echo  ║                    RECRUVA AI - LOCALHOST SERVER                             ║
echo  ╚══════════════════════════════════════════════════════════════════════════════╝
echo.
echo  Starting Recruva AI server on http://localhost:8081
echo.

REM Method 1: Try PowerShell
echo Attempting to start server using PowerShell...
PowerShell -ExecutionPolicy Bypass -File "%~dp0run-localhost.ps1" 2>nul
if %errorlevel% equ 0 goto :success

REM Method 2: Try with full PowerShell path
echo PowerShell not found in PATH, trying full path...
%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe -ExecutionPolicy Bypass -File "%~dp0run-localhost.ps1" 2>nul
if %errorlevel% equ 0 goto :success

REM Method 3: Try Python
echo PowerShell not available, trying Python...
python "%~dp0server.py" 2>nul
if %errorlevel% equ 0 goto :success

REM Method 4: Try Python 3
echo Python not found, trying python3...
python3 "%~dp0server.py" 2>nul
if %errorlevel% equ 0 goto :success

REM Method 5: Try Node.js
echo Python not available, trying Node.js...
node "%~dp0app.js" 2>nul
if %errorlevel% equ 0 goto :success

REM If all methods fail, show instructions
echo.
echo ╔══════════════════════════════════════════════════════════════════════════════╗
echo ║                           SERVER SETUP REQUIRED                              ║
echo ╚══════════════════════════════════════════════════════════════════════════════╝
echo.
echo To run Recruva AI on localhost, you need to install one of these:
echo.
echo 1. Node.js - https://nodejs.org/
echo    After installation, run: node app.js
echo.
echo 2. Python - https://www.python.org/
echo    After installation, run: python server.py
echo.
echo 3. Or simply open the file directly in your browser:
echo    file:///C:/Users/sk computers/Desktop/Frontend/mokahr-clone.html
echo.
echo Press any key to try opening in browser...
pause >nul

REM Try to open in browser
start "" "mokahr-clone.html"

echo.
echo If your browser didn't open automatically:
echo 1. Open your browser manually
echo 2. Go to: file:///C:/Users/sk computers/Desktop/Frontend/mokahr-clone.html
echo.
echo Press any key to exit...
pause >nul
exit /b

:success
echo.
echo Server stopped.
echo.
echo Press any key to exit...
pause >nul