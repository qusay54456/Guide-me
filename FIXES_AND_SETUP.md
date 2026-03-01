# GuideMe - Fixes and Setup Guide

## ✅ Completed Tasks

### 1. Database Cleanup
- Modified `backend/seed.js` to clear all demo data
- Database is now empty and ready for production use

### 2. User Authentication System
- Added User schema to `backend/server.js` with:
  - Username (unique, lowercase)
  - Password (SHA-256 hashed)
  - Role (admin/user)
  - Active status
  - Timestamps

### 3. Admin User Creation Scripts
Created two scripts for creating super admin users:

#### Option A: `createSuper.js` (with password masking)
- Attempts to hide password with asterisks (*)
- Works in native terminals
- May not work properly in Docker on Windows

#### Option B: `createSuperSimple.js` (recommended for Docker)
- Password is visible when typing
- Works reliably in all environments
- Better for Docker containers on Windows

### 4. Admin Login Backend Integration
- **Problem**: Admin login was using hardcoded credentials (admin/admin) and not calling backend
- **Solution**:
  - Created `/admin-login` endpoint in `backend/server.js`
  - Updated `mobile/src/app/services/admin.service.ts` to call backend API
  - Changed login method to async and use HttpClient
  - Added proper error handling and logging
- **Result**: Admin login now authenticates against database users

### 5. Voice Service Fixes

#### Fixed Network Error Loop
- **Problem**: Speech recognition was getting network errors and restarting infinitely
- **Solution**: Added proper error handling to stop on network errors
- **Changes in** `mobile/src/app/services/voice.service.ts`:
  - Network errors now stop recognition instead of restarting
  - Added user-friendly error messages
  - Added microphone permission error handling

#### Fixed Arabic Voice Issues
- **Problem**: No Arabic voices found on Windows, showing warnings
- **Solution**: Removed warning messages, only log when Arabic voice is found
- **Changes**:
  - Improved Arabic voice detection (tries multiple patterns)
  - Removed "else" block with installation instructions
  - App now silently uses available voices

---

## 🚀 How to Use

### Start the Backend

```powershell
# Start Docker containers
docker-compose up -d

# Wait for containers to initialize
Start-Sleep -Seconds 10

# Clear demo data (if not already done)
docker exec guideme-backend npm run clearData
```

### Create Admin User

```powershell
# Use the simple version (recommended for Windows/Docker)
docker exec -it guideme-backend npm run createSuperSimple

# Or try the version with password masking
docker exec -it guideme-backend npm run createSuper
```

Follow the prompts:
1. Enter admin username
2. Enter password (minimum 6 characters)
3. Confirm password

### Start the Mobile App

```powershell
cd mobile
npm install
ionic serve
```

The app will open at `http://localhost:8100`

---

## 🔧 Voice Recognition Setup

### Requirements
- **Browser**: Chrome or Edge (Web Speech API support)
- **Connection**: HTTPS or localhost
- **Permissions**: Microphone access

### Network Error Fix
The voice service now properly handles network errors:
- Stops infinite restart loop
- Shows clear error messages
- Requires internet connection for speech recognition

### Installing Arabic Voices (Windows)

To get Arabic text-to-speech working:

1. Open **Settings** → **Time & Language** → **Language**
2. Click **Add a language**
3. Search for and add **Arabic**
4. Click on Arabic → **Options**
5. Download **Speech** pack
6. Restart your browser

After installation, the app will automatically use Arabic voices.

---

## 📝 Available NPM Scripts

### Backend Scripts
```bash
npm start              # Start production server
npm run dev            # Start development server with nodemon
npm run clearData      # Clear all data from database
npm run createSuper    # Create admin user (with password masking)
npm run createSuperSimple  # Create admin user (simple version)
```

### Mobile Scripts
```bash
ionic serve            # Start development server
ionic build            # Build for production
npx cap sync           # Sync with native platforms
```

---

## 🐛 Troubleshooting

### Voice Recognition Issues

**Problem**: "Network error" in console
- **Cause**: Speech recognition requires internet connection
- **Solution**: Check your internet connection and microphone permissions

**Problem**: "No Arabic voice found"
- **Cause**: Arabic language pack not installed
- **Solution**: Follow the "Installing Arabic Voices" instructions above

**Problem**: Voice recognition not working
- **Cause**: Browser doesn't support Web Speech API
- **Solution**: Use Chrome or Edge browser

### Admin User Creation Issues

**Problem**: Password not showing asterisks in Docker
- **Solution**: Use `npm run createSuperSimple` instead of `npm run createSuper`

**Problem**: "User already exists"
- **Solution**: Choose a different username or delete the existing user from database

### Docker Issues

**Problem**: Containers not starting
```powershell
# Check container status
docker ps -a

# View logs
docker logs guideme-backend
docker logs guideme-db

# Restart containers
docker-compose restart
```

**Problem**: Database connection error
```powershell
# Stop and remove containers
docker-compose down

# Remove volumes
docker volume prune

# Start fresh
docker-compose up -d
```

---

## 🔐 Security Notes

1. **Password Hashing**: Passwords are hashed using SHA-256 before storage
2. **Username**: Automatically converted to lowercase for consistency
3. **Validation**: 
   - Username cannot be empty
   - Password must be at least 6 characters
   - Passwords must match during creation

---

## 📊 Database Schema

### User Collection
```javascript
{
  username: String,      // unique, lowercase, required
  password: String,      // SHA-256 hashed, required
  role: String,          // 'admin' or 'user'
  isActive: Boolean,     // default: true
  createdAt: Date,       // auto-generated
  updatedAt: Date        // auto-generated
}
```

### Place Collection
```javascript
{
  name: String,          // required
  category: String,      // hospital, ministry, police, court, municipality, other
  lat: Number,           // required
  lng: Number,           // required
  address: String,
  phone: String,
  description: String,
  isActive: Boolean,     // default: true
  createdAt: Date,
  updatedAt: Date
}
```

---

## 🎯 Next Steps

1. ✅ Backend is running
2. ✅ Database is cleared
3. ✅ Admin user created
4. ✅ Mobile app is running
5. ⏭️ Add real government locations data
6. ⏭️ Test voice navigation features
7. ⏭️ Configure Google Maps API
8. ⏭️ Test on mobile devices

---

## 📞 Quick Reference

### Backend
- **URL**: http://localhost:3000
- **Health Check**: http://localhost:3000/health
- **Database**: mongodb://localhost:27017/guideme

### Mobile
- **Dev Server**: http://localhost:8100
- **Framework**: Ionic Angular + Capacitor

### Useful Commands
```powershell
# View backend logs
docker logs guideme-backend -f

# View database logs
docker logs guideme-db -f

# Stop all containers
docker-compose down

# Restart containers
docker-compose restart

# Access MongoDB shell
docker exec -it guideme-db mongosh guideme
```

