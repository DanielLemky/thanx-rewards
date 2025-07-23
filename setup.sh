#!/bin/bash

# Rewards App Setup Script
# This script sets up both the Rails backend and React frontend for first-time users

set -e  # Exit on any error

echo "🚀 Setting up Rewards Redemption App..."
echo "======================================"

# Check if we're in the right directory
if [ ! -f "Gemfile" ] || [ ! -d "frontend" ]; then
    echo "❌ Error: Please run this script from the project root directory"
    exit 1
fi

# Check for required tools
echo "🔍 Checking for required tools..."

if ! command -v ruby &> /dev/null; then
    echo "❌ Ruby is not installed. Please install Ruby 3.1+ first."
    exit 1
fi

if ! command -v bundle &> /dev/null; then
    echo "❌ Bundler is not installed. Please run: gem install bundler"
    exit 1
fi

if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 16+ first."
    exit 1
fi

if ! command -v npm &> /dev/null; then
    echo "❌ npm is not installed. Please install npm first."
    exit 1
fi

echo "✅ All required tools found!"

# Backend setup
echo ""
echo "📦 Setting up Rails backend..."
echo "-----------------------------"

echo "Installing Ruby gems..."
bundle install

echo "Setting up database..."
rails db:create
rails db:migrate
rails db:seed

echo "✅ Backend setup complete!"

# Frontend setup
echo ""
echo "⚛️  Setting up React frontend..."
echo "------------------------------"

cd frontend

echo "Installing npm dependencies..."
npm install

echo "✅ Frontend setup complete!"

cd ..

echo ""
echo "🎉 Setup Complete!"
echo "=================="
echo ""
echo "To start the application:"
echo "  1. Run the development servers: ./dev.sh"
echo "  2. Open http://localhost:3001 in your browser"
echo ""
echo "Test users:"
echo "  - john@example.com / password123 (1000 points)"
echo "  - jane@example.com / password123 (500 points)" 
echo "  - bob@example.com / password123 (250 points)"
echo ""
echo "Happy coding! 🚀"