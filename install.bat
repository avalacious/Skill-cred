@echo off
echo 🚀 Setting up Quiz Question Creator for Educators
echo ==================================================

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed. Please install Node.js v16 or higher first.
    echo    Download from: https://nodejs.org/
    pause
    exit /b 1
)

echo ✅ Node.js detected

REM Install root dependencies
echo 📦 Installing root dependencies...
call npm install

REM Install server dependencies
echo 📦 Installing server dependencies...
cd server
call npm install
cd ..

REM Install client dependencies
echo 📦 Installing client dependencies...
cd client
call npm install
cd ..

REM Create environment file
echo 🔧 Setting up environment configuration...
if not exist "server\.env" (
    copy "server\env.example" "server\.env"
    echo ✅ Environment file created at server\.env
    echo ⚠️  Optional: Edit server\.env to add Hugging Face API key for enhanced features:
    echo    - HUGGINGFACE_API_KEY (optional - app works without it)
) else (
    echo ✅ Environment file already exists
)

REM Create uploads directory
echo 📁 Creating uploads directory...
if not exist "server\uploads" mkdir "server\uploads"

echo.
echo 🎉 Setup complete!
echo ==================
echo.
echo Next steps:
echo 1. Optional: Edit server\.env to add Hugging Face API key
echo 2. Run 'npm run dev' to start the application
echo 3. Open http://localhost:3000 in your browser
echo.
echo For more information, see README.md
pause
