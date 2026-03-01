# GuideMe Quick Start Script for PowerShell
# This script sets up and starts the GuideMe project

Write-Host ""
Write-Host "🧭 GuideMe - Quick Start Script" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Check if Docker is running
try {
    docker info | Out-Null
    Write-Host "✅ Docker is running" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker is not running. Please start Docker Desktop and try again." -ForegroundColor Red
    exit 1
}

Write-Host ""

# Start Docker containers
Write-Host "🐳 Starting Docker containers..." -ForegroundColor Yellow
docker-compose up -d

Write-Host "⏳ Waiting for containers to initialize (15 seconds)..." -ForegroundColor Yellow
Start-Sleep -Seconds 15

# Check if containers are running
$backendRunning = docker ps | Select-String "guideme-backend"
$dbRunning = docker ps | Select-String "guideme-db"

if (-not $backendRunning) {
    Write-Host "❌ Backend container failed to start" -ForegroundColor Red
    Write-Host "Check logs with: docker logs guideme-backend" -ForegroundColor Yellow
    exit 1
}

if (-not $dbRunning) {
    Write-Host "❌ Database container failed to start" -ForegroundColor Red
    Write-Host "Check logs with: docker logs guideme-db" -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ Containers are running" -ForegroundColor Green
Write-Host ""

# Seed database
Write-Host "🌱 Seeding database with sample data..." -ForegroundColor Yellow
docker exec guideme-backend npm run seed

Write-Host ""

# Test backend
Write-Host "🧪 Testing backend API..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000/health" -Method Get
    if ($response.status -eq "ok") {
        Write-Host "✅ Backend is healthy" -ForegroundColor Green
    } else {
        Write-Host "❌ Backend health check failed" -ForegroundColor Red
        exit 1
    }
} catch {
    Write-Host "❌ Backend health check failed" -ForegroundColor Red
    Write-Host "Check logs with: docker logs guideme-backend" -ForegroundColor Yellow
    exit 1
}

Write-Host ""

# Summary
Write-Host "================================" -ForegroundColor Cyan
Write-Host "✅ GuideMe is ready!" -ForegroundColor Green
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "📍 Backend API: http://localhost:3000" -ForegroundColor White
Write-Host "📍 MongoDB: mongodb://localhost:27017/guideme" -ForegroundColor White
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. cd mobile" -ForegroundColor White
Write-Host "  2. npm install (if not done yet)" -ForegroundColor White
Write-Host "  3. ionic serve" -ForegroundColor White
Write-Host ""
Write-Host "Useful commands:" -ForegroundColor Yellow
Write-Host "  - View backend logs: docker logs guideme-backend -f" -ForegroundColor White
Write-Host "  - View database logs: docker logs guideme-db -f" -ForegroundColor White
Write-Host "  - Stop containers: docker-compose down" -ForegroundColor White
Write-Host "  - Restart containers: docker-compose restart" -ForegroundColor White
Write-Host ""
Write-Host "Happy coding! 🚀" -ForegroundColor Green
Write-Host ""

