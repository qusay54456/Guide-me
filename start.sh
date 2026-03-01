#!/bin/bash

# GuideMe Quick Start Script
# This script sets up and starts the GuideMe project

echo "🧭 GuideMe - Quick Start Script"
echo "================================"
echo ""

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker Desktop and try again."
    exit 1
fi

echo "✅ Docker is running"
echo ""

# Start Docker containers
echo "🐳 Starting Docker containers..."
docker-compose up -d

echo "⏳ Waiting for containers to initialize (15 seconds)..."
sleep 15

# Check if containers are running
if ! docker ps | grep -q "guideme-backend"; then
    echo "❌ Backend container failed to start"
    echo "Check logs with: docker logs guideme-backend"
    exit 1
fi

if ! docker ps | grep -q "guideme-db"; then
    echo "❌ Database container failed to start"
    echo "Check logs with: docker logs guideme-db"
    exit 1
fi

echo "✅ Containers are running"
echo ""

# Check if database needs seeding
echo "🌱 Checking database..."
PLACE_COUNT=$(docker exec guideme-backend sh -c "curl -s -X POST http://localhost:3000/get-places -H 'Content-Type: application/json' -d '{}' | grep -o '\"count\":[0-9]*' | grep -o '[0-9]*'")

if [ -z "$PLACE_COUNT" ] || [ "$PLACE_COUNT" -eq "0" ]; then
    echo "📦 Database is empty. Seeding with sample data..."
    docker exec guideme-backend npm run seed
    echo "✅ Database seeded"
else
    echo "✅ Database already has $PLACE_COUNT places"
fi

echo ""

# Test backend
echo "🧪 Testing backend API..."
HEALTH_CHECK=$(curl -s http://localhost:3000/health | grep -o '"status":"ok"')

if [ -z "$HEALTH_CHECK" ]; then
    echo "❌ Backend health check failed"
    echo "Check logs with: docker logs guideme-backend"
    exit 1
fi

echo "✅ Backend is healthy"
echo ""

# Summary
echo "================================"
echo "✅ GuideMe is ready!"
echo "================================"
echo ""
echo "📍 Backend API: http://localhost:3000"
echo "📍 MongoDB: mongodb://localhost:27017/guideme"
echo ""
echo "Next steps:"
echo "  1. cd mobile"
echo "  2. npm install (if not done yet)"
echo "  3. ionic serve"
echo ""
echo "Useful commands:"
echo "  - View backend logs: docker logs guideme-backend -f"
echo "  - View database logs: docker logs guideme-db -f"
echo "  - Stop containers: docker-compose down"
echo "  - Restart containers: docker-compose restart"
echo ""
echo "Happy coding! 🚀"

