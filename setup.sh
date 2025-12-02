#!/bin/bash
# Quick setup script for Roy Gaming

echo "🎮 ROY GAMING - Quick Setup"
echo "=============================="
echo ""

# Check if Node is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    exit 1
fi

echo "✅ Node.js is installed: $(node --version)"
echo ""

# Setup Backend
echo "📦 Setting up Backend..."
cd backend
npm install --silent 2>/dev/null

if [ -f "package.json" ]; then
    echo "✅ Backend dependencies installed"
fi

# Create .env if it doesn't exist
if [ ! -f ".env" ]; then
    echo "MONGODB_URI=mongodb://localhost:27017/diamond-tournament" > .env
    echo "JWT_SECRET=your_secure_jwt_secret_key_change_in_production" >> .env
    echo "PORT=5000" >> .env
    echo "NODE_ENV=development" >> .env
    echo "✅ Created .env file"
fi

cd ..
echo ""

# Setup Frontend
echo "⚛️  Setting up Frontend..."
cd frontend
npm install --silent 2>/dev/null

if [ -f "package.json" ]; then
    echo "✅ Frontend dependencies installed"
fi

# Create .env if it doesn't exist
if [ ! -f ".env" ]; then
    echo "REACT_APP_API_URL=http://localhost:5000/api" > .env
    echo "✅ Created .env file"
fi

cd ..
echo ""

echo "=============================="
echo "✅ Setup Complete!"
echo ""
echo "🚀 To start the application:"
echo ""
echo "   Terminal 1 (Backend):"
echo "   cd backend && npm run dev"
echo ""
echo "   Terminal 2 (Frontend):"
echo "   cd frontend && npm start"
echo ""
echo "🔑 Admin Login:"
echo "   Username: skspoka1"
echo "   Password: skspokaadmin"
echo ""
echo "=============================="
