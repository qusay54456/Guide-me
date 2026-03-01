@echo off
REM GuideMe Quick Start Script for Windows
REM This script sets up and starts the GuideMe project

echo.
echo 🧭 GuideMe - Quick Start Script
echo ================================
echo.

REM Check if Docker is running
docker info >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker is not running. Please start Docker Desktop and try again.
    exit /b 1
)

echo ✅ Docker is running
echo.

REM Start Docker containers
echo 🐳 Starting Docker containers...
docker-compose up -d

echo ⏳ Waiting for containers to initialize (15 seconds)...
timeout /t 15 /nobreak >nul

REM Check if containers are running
docker ps | findstr "guideme-backend" >nul
if errorlevel 1 (
    echo ❌ Backend container failed to start
    echo Check logs with: docker logs guideme-backend
    exit /b 1
)

docker ps | findstr "guideme-db" >nul
if errorlevel 1 (
    echo ❌ Database container failed to start
    echo Check logs with: docker logs guideme-db
    exit /b 1
)

echo ✅ Containers are running
echo.

REM Seed database
echo 🌱 Seeding database with sample data...
docker exec guideme-backend npm run seed

echo.

REM Test backend
echo 🧪 Testing backend API...
curl -s http://localhost:3000/health | findstr "ok" >nul
if errorlevel 1 (
    echo ❌ Backend health check failed
    echo Check logs with: docker logs guideme-backend
    exit /b 1
)

echo ✅ Backend is healthy
echo.

REM Summary
echo ================================
echo ✅ GuideMe is ready!
echo ================================
echo.
echo 📍 Backend API: http://localhost:3000
echo 📍 MongoDB: mongodb://localhost:27017/guideme
echo.
echo Next steps:
echo   1. cd mobile
echo   2. npm install (if not done yet)
echo   3. ionic serve
echo.
echo Useful commands:
echo   - View backend logs: docker logs guideme-backend -f
echo   - View database logs: docker logs guideme-db -f
echo   - Stop containers: docker-compose down
echo   - Restart containers: docker-compose restart
echo.
echo Happy coding! 🚀
echo.
pause

