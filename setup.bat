@echo off
REM Kano Bikers Sales Tracker - Quick Start Setup Script (Windows)

echo.
echo 🚀 Kano Bikers Sales Tracker - Setup
echo ====================================
echo.

REM Backend setup
echo 📦 Installing backend dependencies...
cd server
call npm install

echo 🗂️  Setting up environment...
if not exist ".env" (
  copy .env.example .env
  echo ✅ Created .env (using default SQLite database)
)

echo 🗄️  Initializing database...
call npm run prisma:migrate

echo 🌱 Seeding sample data...
call npm run prisma:seed

echo.
echo ✅ Backend ready!
echo To start: cd server && npm run dev
echo.

REM Frontend setup
echo 📦 Installing frontend dependencies...
cd ..\client
call npm install

echo.
echo ✅ Frontend ready!
echo To start: cd client && npm run dev
echo.

echo ====================================
echo 🎉 Setup complete!
echo.
echo Next steps:
echo 1. Open 2 PowerShell/CMD windows
echo 2. Window 1: cd server && npm run dev (port 5000)
echo 3. Window 2: cd client && npm run dev (port 5173)
echo 4. Visit http://localhost:5173
echo 5. Login with:
echo    Email: admin@kanobikers.com
echo    Password: admin123
echo.
pause
