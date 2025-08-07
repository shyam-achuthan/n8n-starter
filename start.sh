#!/bin/bash

# n8n Docker Compose Startup Script

set -e

echo "🚀 Starting n8n with PostgreSQL, Redis, and Qdrant..."

# Check if .env file exists
if [ ! -f .env ]; then
    echo "⚠️  No .env file found. Copying from .env.example..."
    cp .env.example .env
    echo "⚠️  Please edit .env file and change the encryption key and passwords before continuing!"
    echo "⚠️  Press Enter to continue or Ctrl+C to exit..."
    read
fi

# Create data directories if they don't exist
echo "📁 Creating data directories..."
mkdir -p data/{n8n,postgres,redis,qdrant}

# Set proper permissions
echo "🔐 Setting directory permissions..."
chmod 755 data
chmod 755 data/*

# Start services
echo "🐳 Starting Docker Compose services..."
docker-compose up -d

# Wait a moment for services to start
echo "⏳ Waiting for services to start..."
sleep 10

# Check service status
echo "🔍 Checking service status..."
docker-compose ps

echo ""
echo "✅ Setup complete!"
echo ""
echo "🌐 n8n Web Interface: http://localhost:5678"
echo "🗄️  PostgreSQL: localhost:5432"
echo "🔴 Redis: localhost:6379"
echo "🔍 Qdrant Dashboard: http://localhost:6333/dashboard"
echo ""
echo "📋 To view logs: docker-compose logs -f"
echo "🛑 To stop services: docker-compose down"
