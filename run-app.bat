@echo off
echo 🚀 Starting Quiz Question Creator for Educators
echo ===============================================

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed. Please install Node.js v16 or higher first.
    echo    Download from: https://nodejs.org/
    pause
    exit /b 1
)

echo ✅ Node.js detected

REM Check if dependencies are installed
if not exist "node_modules" (
    echo 📦 Installing dependencies...
    call npm install
    cd server
    call npm install
    cd ..
    cd client
    call npm install
    cd ..
)

REM Create environment file if it doesn't exist
if not exist "server\.env" (
    if exist "server\env.example" (
        copy "server\env.example" "server\.env"
        echo ✅ Environment file created
    )
)

REM Create uploads directory if it doesn't exist
if not exist "server\uploads" mkdir "server\uploads"

echo.
echo 🎉 Starting the application...
echo =============================
echo.
echo The app will be available at:
echo - Frontend: http://localhost:3000
echo - Backend: http://localhost:5000
echo.
echo Press Ctrl+C to stop the application
echo.

REM Start both frontend and backend
call npm run dev

