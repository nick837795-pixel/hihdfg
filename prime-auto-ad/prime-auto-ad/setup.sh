#!/bin/bash

echo "🚀 PRIME Auto Ad - Quick Start Script"
echo "======================================"
echo ""

# Check if .env exists
if [ ! -f .env ]; then
    echo "⚠️  .env file not found. Creating from template..."
    cp .env.example .env
    echo "✅ Created .env file. Please edit it with your credentials."
    echo ""
    read -p "Press enter to continue after editing .env..."
fi

# Install dependencies
echo "📦 Installing dependencies..."
npm install

# Generate Prisma client
echo "🔧 Generating Prisma client..."
npx prisma generate

# Push database schema
echo "💾 Setting up database..."
npx prisma db push

# Check if everything is ready
echo ""
echo "✅ Setup complete!"
echo ""
echo "To start the application:"
echo "1. Terminal 1: npm run dev"
echo "2. Terminal 2: node websocket-server.js"
echo ""
echo "Then open http://localhost:3000 in your browser"
echo ""
echo "📚 Read README.md for detailed documentation"
echo "🚀 Read DEPLOYMENT.md for production deployment"
echo ""
