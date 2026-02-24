@echo off
REM NeXLace OTP Server Startup Script
REM This script starts the Node.js server for sending OTP emails

echo ================================
echo NeXLace OTP Email Server
echo ================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js is not installed!
    echo.
    echo Please install Node.js from: https://nodejs.org/
    echo Download the LTS version and install it.
    echo.
    echo After installation, run this script again.
    echo.
    pause
    exit /b 1
)

echo [OK] Node.js is installed
echo.

REM Navigate to nodemailer directory
cd /d "%~dp0nodemailer"

REM Check if node_modules exists
if not exist "node_modules\" (
    echo [INFO] Installing dependencies...
    echo.
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo.
        echo [ERROR] Failed to install dependencies!
        pause
        exit /b 1
    )
    echo.
    echo [OK] Dependencies installed successfully!
    echo.
)

REM Start the server
echo [INFO] Starting OTP server on port 3000...
echo.
echo ================================
echo Server is running!
echo Keep this window open.
echo Press Ctrl+C to stop the server.
echo ================================
echo.

node index.js

pause
