@echo off
REM Roy Gaming - Quick Setup Script for Windows
REM ============================================

echo.
echo 🎮 ROY GAMING - Quick Setup
echo ==============================
echo.

REM Check if Node is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Node.js is not installed. Please install Node.js first.
    pause
    exit /b 1
)

echo ✅ Node.js is installed
echo.

REM Setup Backend
echo 📦 Setting up Backend...
cd backend
call npm install

REM Create .env if it doesn't exist
if not exist ".env" (
    (
        echo MONGODB_URI=mongodb://localhost:27017/diamond-tournament
        echo JWT_SECRET=your_secure_jwt_secret_key_change_in_production
        echo PORT=5000
        echo NODE_ENV=development
    ) > .env
    echo ✅ Created .env file
)

cd ..
echo.

REM Setup Frontend
echo ⚛️  Setting up Frontend...
cd frontend
call npm install

REM Create .env if it doesn't exist
if not exist ".env" (
    (
        echo REACT_APP_API_URL=http://localhost:5000/api
    ) > .env
    echo ✅ Created .env file
)

cd ..
echo.

echo ==============================
echo ✅ Setup Complete!
echo.
echo 🚀 To start the application:
echo.
echo    Terminal 1 ^(Backend^):
echo    cd backend ^&^& npm run dev
echo.
echo    Terminal 2 ^(Frontend^):
echo    cd frontend ^&^& npm start
echo.
echo 🔑 Admin Login:
echo    Username: skspoka1
echo    Password: skspokaadmin
echo.
echo 🎮 App Name: Roy Gaming
echo.
echo ==============================
pause
