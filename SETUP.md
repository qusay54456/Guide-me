# 🛠️ GuideMe - Detailed Setup Guide

This guide provides step-by-step instructions for setting up the GuideMe project from scratch.

---

## 📋 Prerequisites Checklist

Before starting, make sure you have:

- [ ] Node.js v18+ installed
- [ ] Docker Desktop installed and running
- [ ] Git installed
- [ ] Ionic CLI installed globally (`npm install -g @ionic/cli`)
- [ ] A code editor (VS Code recommended)
- [ ] Terminal/Command Prompt access

---

## 🚀 Step-by-Step Setup

### Step 1: Clone and Navigate

```bash
# Clone the repository
git clone <repository-url>
cd GuideMe

# Verify you're in the right directory
ls -la
# You should see: backend/, mobile/, docker-compose.yml, README.md
```

### Step 2: Backend Setup

```bash
# Navigate to backend
cd backend

# Install dependencies
npm install

# Create environment file
cp .env.example .env

# Verify .env contents
cat .env
# Should show:
# MONGO_URI=mongodb://mongo:27017/guideme
# NODE_ENV=development
# PORT=3000

# Go back to root
cd ..
```

### Step 3: Start Docker Containers

```bash
# Make sure Docker Desktop is running first!

# Start containers in detached mode
docker-compose up -d

# Wait 10-15 seconds for containers to initialize

# Check container status
docker ps

# You should see two containers:
# - guideme-backend (port 3000)
# - guideme-db (port 27017)

# Check backend logs
docker logs guideme-backend

# You should see:
# ✅ MongoDB connected successfully
# 🚀 GuideMe Backend running on port 3000
```

### Step 4: Seed the Database

```bash
# Option 1: Run seed from inside container
docker exec -it guideme-backend npm run seed

# Option 2: Run seed from host (if backend is running locally)
cd backend
npm run seed
cd ..

# Expected output:
# ✅ Connected to MongoDB
# 🗑️  Cleared existing places
# ✅ Inserted 12 sample places
# 📊 Database Summary:
#    hospital: 3 places
#    ministry: 3 places
#    police: 3 places
#    court: 1 places
#    municipality: 2 places
# ✅ Database seeded successfully!
```

### Step 5: Test Backend API

```bash
# Test health endpoint
curl http://localhost:3000/health

# Expected response:
# {"status":"ok","timestamp":"2025-10-31T...","service":"GuideMe Backend"}

# Test get-places endpoint
curl -X POST http://localhost:3000/get-places \
  -H "Content-Type: application/json" \
  -d '{}'

# Expected response:
# {"success":true,"count":12,"data":[...]}

# Test search endpoint
curl -X POST http://localhost:3000/search \
  -H "Content-Type: application/json" \
  -d '{"query":"مستشفى"}'

# Expected response:
# {"success":true,"count":3,"data":[...]}
```

### Step 6: Mobile App Setup

```bash
# Navigate to mobile directory
cd mobile

# Install dependencies
npm install

# This will take a few minutes...

# Verify installation
ls node_modules | wc -l
# Should show hundreds of packages

# Go back to root
cd ..
```

### Step 7: Run Mobile App in Browser

```bash
cd mobile

# Start Ionic development server
ionic serve

# The app will open automatically at http://localhost:8100
# If not, open your browser and navigate to that URL
```

### Step 8: Install Capacitor Plugins (Optional - for native features)

```bash
cd mobile

# Install speech recognition
npm install @capacitor-community/speech-recognition

# Install text-to-speech
npm install @capacitor-community/text-to-speech

# Install geolocation
npm install @capacitor/geolocation

# Install haptics
npm install @capacitor/haptics

# Sync with native projects (if you've added platforms)
npx cap sync
```

### Step 9: Add Native Platforms (Optional - for mobile deployment)

```bash
cd mobile

# Add Android platform
ionic capacitor add android

# Add iOS platform (macOS only)
ionic capacitor add ios

# Sync code to native projects
npx cap sync

# Open in native IDE
ionic capacitor open android  # Opens Android Studio
ionic capacitor open ios      # Opens Xcode (macOS only)
```

---

## ✅ Verification Checklist

After setup, verify everything works:

### Backend Verification

- [ ] Docker containers are running (`docker ps`)
- [ ] Backend responds to health check (`curl http://localhost:3000/health`)
- [ ] Database has sample data (`curl -X POST http://localhost:3000/get-places`)
- [ ] No errors in backend logs (`docker logs guideme-backend`)

### Mobile Verification

- [ ] App opens in browser at `http://localhost:8100`
- [ ] No console errors (press F12 to check)
- [ ] Services are loaded (check browser console for service initialization)

---

## 🔧 Common Issues and Solutions

### Issue 1: Docker containers won't start

**Symptoms:**
```
Error: port 3000 already in use
```

**Solution:**
```bash
# Find what's using port 3000
# Windows:
netstat -ano | findstr :3000

# Mac/Linux:
lsof -i :3000

# Kill the process or change port in docker-compose.yml
```

### Issue 2: MongoDB connection error

**Symptoms:**
```
❌ MongoDB connection error: connect ECONNREFUSED
```

**Solution:**
```bash
# Restart containers
docker-compose down
docker-compose up -d

# Wait 15 seconds and check logs
docker logs guideme-db
docker logs guideme-backend
```

### Issue 3: npm install fails

**Symptoms:**
```
npm ERR! code ERESOLVE
```

**Solution:**
```bash
# Clear npm cache
npm cache clean --force

# Delete node_modules and package-lock.json
rm -rf node_modules package-lock.json

# Reinstall with legacy peer deps
npm install --legacy-peer-deps
```

### Issue 4: Ionic serve fails

**Symptoms:**
```
Error: Cannot find module '@angular/core'
```

**Solution:**
```bash
cd mobile

# Reinstall dependencies
rm -rf node_modules package-lock.json
npm install

# Try again
ionic serve
```

### Issue 5: CORS errors in browser

**Symptoms:**
```
Access to XMLHttpRequest blocked by CORS policy
```

**Solution:**
The backend already has CORS enabled. Make sure:
1. Backend is running on `http://localhost:3000`
2. Mobile app is configured to use the correct API URL
3. Check `mobile/src/app/services/places.service.ts` - `apiUrl` should be `http://localhost:3000`

---

## 🎯 Next Steps

After successful setup:

1. **Read the project specification**: `project-spec.md`
2. **Explore the code**: Start with services in `mobile/src/app/services/`
3. **Test the API**: Use the examples in README.md
4. **Customize**: Add your own places, modify categories, etc.
5. **Develop**: Start building new features!

---

## 📚 Useful Commands Reference

### Docker Commands

```bash
# Start containers
docker-compose up -d

# Stop containers
docker-compose down

# View logs
docker logs guideme-backend -f
docker logs guideme-db -f

# Restart containers
docker-compose restart

# Rebuild containers
docker-compose up -d --build

# Remove everything (including data)
docker-compose down -v
```

### Backend Commands

```bash
cd backend

# Install dependencies
npm install

# Run in development mode
npm run dev

# Run in production mode
npm start

# Seed database
npm run seed
```

### Mobile Commands

```bash
cd mobile

# Install dependencies
npm install

# Serve in browser
ionic serve

# Build for production
ionic build --prod

# Add platforms
ionic capacitor add android
ionic capacitor add ios

# Sync changes
npx cap sync

# Open in IDE
ionic capacitor open android
ionic capacitor open ios

# Run on device
ionic capacitor run android
ionic capacitor run ios
```

---

## 🆘 Getting Help

If you encounter issues not covered here:

1. Check the main README.md
2. Check project-spec.md for architecture details
3. Review Docker logs: `docker logs guideme-backend`
4. Check browser console (F12) for frontend errors
5. Open an issue on GitHub

---

**Setup complete! Happy coding! 🚀**

