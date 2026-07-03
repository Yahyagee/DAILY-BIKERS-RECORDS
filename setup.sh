#!/bin/bash

# Kano Bikers Sales Tracker - Quick Start Setup Script
# This script automates the initial setup process

echo "🚀 Kano Bikers Sales Tracker - Setup"
echo "===================================="
echo ""

# Backend setup
echo "📦 Installing backend dependencies..."
cd server
npm install

echo "🗂️  Setting up environment..."
if [ ! -f .env ]; then
  cp .env.example .env
  echo "✅ Created .env (using default SQLite database)"
fi

echo "🗄️  Initializing database..."
npm run prisma:migrate

echo "🌱 Seeding sample data..."
npm run prisma:seed

echo ""
echo "✅ Backend ready!"
echo "To start: cd server && npm run dev"
echo ""

# Frontend setup
echo "📦 Installing frontend dependencies..."
cd ../client
npm install

echo ""
echo "✅ Frontend ready!"
echo "To start: cd client && npm run dev"
echo ""

echo "===================================="
echo "🎉 Setup complete!"
echo ""
echo "Next steps:"
echo "1. Open 2 terminals"
echo "2. Terminal 1: cd server && npm run dev (port 5000)"
echo "3. Terminal 2: cd client && npm run dev (port 5173)"
echo "4. Visit http://localhost:5173"
echo "5. Login with:"
echo "   Email: admin@kanobikers.com"
echo "   Password: admin123"
echo ""
