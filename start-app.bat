@echo off
title Quiz Question Creator Setup

echo ========================================
echo Quiz Question Creator for Educators
echo ========================================
echo.

REM Check Node.js
echo Checking Node.js installation...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed!
    echo Please download and install Node.js from: https://nodejs.org/
    echo.
    pause
    exit /b 1
)

echo Node.js found! Installing dependencies...
echo.

REM Install dependencies
echo Installing root dependencies...
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install root dependencies
    pause
    exit /b 1
)

echo Installing server dependencies...
cd server
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install server dependencies
    pause
    exit /b 1
)
cd ..

echo Installing client dependencies...
cd client
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install client dependencies
    pause
    exit /b 1
)
cd ..

REM Setup environment
echo Setting up environment...
if not exist "server\.env" (
    if exist "server\env.example" (
        copy "server\env.example" "server\.env" >nul
        echo Created environment file
    )
)

if not exist "server\uploads" (
    mkdir "server\uploads" >nul
    echo Created uploads directory
)

echo.
echo ========================================
echo Setup Complete! Starting application...
echo ========================================
echo.
echo The app will be available at:
echo - Frontend: http://localhost:3000
echo - Backend:  http://localhost:5000
echo.
echo Press Ctrl+C to stop the application
echo.

REM Start the application
call npm run dev

pause

