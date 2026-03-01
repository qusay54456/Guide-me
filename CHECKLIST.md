# ✅ GuideMe Setup Checklist

Use this checklist to ensure everything is set up correctly.

---

## 📋 Pre-Setup Checklist

Before you begin, make sure you have:

- [ ] **Node.js v18+** installed
  - Check: `node --version`
  - Should show: v18.x.x or higher

- [ ] **npm** installed
  - Check: `npm --version`
  - Should show: 9.x.x or higher

- [ ] **Docker Desktop** installed and running
  - Check: `docker --version`
  - Check: `docker-compose --version`
  - Verify: `docker ps` (should not error)

- [ ] **Ionic CLI** installed globally
  - Check: `ionic --version`
  - If not: `npm install -g @ionic/cli`

- [ ] **Git** installed
  - Check: `git --version`

- [ ] **Code Editor** (VS Code recommended)

---

## 🚀 Initial Setup Checklist

### Step 1: Project Files
- [ ] All files are present in the project directory
- [ ] `docker-compose.yml` exists in root
- [ ] `backend/` directory exists with server.js
- [ ] `mobile/` directory exists

### Step 2: Backend Setup
- [ ] Navigate to project root: `cd f:\GuideMe`
- [ ] Docker Desktop is running
- [ ] Run: `docker-compose up -d`
- [ ] Wait 15 seconds for containers to start
- [ ] Check containers: `docker ps`
  - [ ] `guideme-backend` is running
  - [ ] `guideme-db` is running
- [ ] Check backend logs: `docker logs guideme-backend`
  - [ ] See: "✅ MongoDB connected successfully"
  - [ ] See: "🚀 GuideMe Backend running on port 3000"

### Step 3: Database Seeding
- [ ] Run: `docker exec -it guideme-backend npm run seed`
- [ ] See: "✅ Inserted 12 sample places"
- [ ] See: Database summary with counts

### Step 4: Backend Testing
- [ ] Test health: `curl http://localhost:3000/health`
  - [ ] Response includes: `"status":"ok"`
- [ ] Test places: `curl -X POST http://localhost:3000/get-places -H "Content-Type: application/json" -d '{}'`
  - [ ] Response includes: `"count":12`

### Step 5: Mobile Setup
- [ ] Navigate to mobile: `cd mobile`
- [ ] Run: `npm install`
- [ ] Wait for installation to complete (may take 5-10 minutes)
- [ ] No errors during installation

### Step 6: Mobile Testing
- [ ] Run: `ionic serve`
- [ ] Browser opens automatically at `http://localhost:8100`
- [ ] No errors in terminal
- [ ] Open browser console (F12)
  - [ ] No red errors in console
  - [ ] App loads successfully

---

## 🧪 Functionality Testing Checklist

### Backend API Tests

- [ ] **Health Check**
  ```bash
  curl http://localhost:3000/health
  ```
  Expected: `{"status":"ok",...}`

- [ ] **Get All Places**
  ```bash
  curl -X POST http://localhost:3000/get-places \
    -H "Content-Type: application/json" -d '{}'
  ```
  Expected: `{"success":true,"count":12,...}`

- [ ] **Get Hospitals**
  ```bash
  curl -X POST http://localhost:3000/get-places \
    -H "Content-Type: application/json" \
    -d '{"category":"hospital"}'
  ```
  Expected: `{"success":true,"count":3,...}`

- [ ] **Search Places**
  ```bash
  curl -X POST http://localhost:3000/search \
    -H "Content-Type: application/json" \
    -d '{"query":"مستشفى"}'
  ```
  Expected: `{"success":true,"count":3,...}`

- [ ] **Get Categories**
  ```bash
  curl http://localhost:3000/categories
  ```
  Expected: `{"success":true,"data":[...]}`

### Mobile App Tests

- [ ] App loads at `http://localhost:8100`
- [ ] No console errors (F12)
- [ ] Services are injectable (check console)

---

## 📦 Optional: Capacitor Setup Checklist

Only if you want to build native apps:

### Android Setup
- [ ] Android Studio installed
- [ ] Run: `ionic capacitor add android`
- [ ] Run: `npx cap sync`
- [ ] Run: `ionic capacitor open android`
- [ ] Android Studio opens successfully

### iOS Setup (macOS only)
- [ ] Xcode installed
- [ ] Run: `ionic capacitor add ios`
- [ ] Run: `npx cap sync`
- [ ] Run: `ionic capacitor open ios`
- [ ] Xcode opens successfully

### Capacitor Plugins
- [ ] Install Speech Recognition: `npm install @capacitor-community/speech-recognition`
- [ ] Install Text-to-Speech: `npm install @capacitor-community/text-to-speech`
- [ ] Install Geolocation: `npm install @capacitor/geolocation`
- [ ] Install Haptics: `npm install @capacitor/haptics`
- [ ] Run: `npx cap sync`

---

## 🔧 Troubleshooting Checklist

If something doesn't work, check these:

### Docker Issues
- [ ] Docker Desktop is running
- [ ] No other services using port 3000
  - Windows: `netstat -ano | findstr :3000`
  - Mac/Linux: `lsof -i :3000`
- [ ] No other services using port 27017
- [ ] Restart Docker: `docker-compose down && docker-compose up -d`

### Backend Issues
- [ ] Check logs: `docker logs guideme-backend`
- [ ] MongoDB is connected (check logs)
- [ ] .env file exists in backend/
- [ ] .env has correct MONGO_URI

### Mobile Issues
- [ ] node_modules exists in mobile/
- [ ] No errors during `npm install`
- [ ] Ionic CLI is installed globally
- [ ] Port 8100 is not in use
- [ ] Try: `rm -rf node_modules package-lock.json && npm install`

### API Connection Issues
- [ ] Backend is running on port 3000
- [ ] CORS is enabled (already configured)
- [ ] Check `mobile/src/app/services/places.service.ts`
- [ ] apiUrl is set to `http://localhost:3000`

---

## 📚 Documentation Checklist

Make sure you've read:

- [ ] **README.md** - Main documentation
- [ ] **QUICKSTART.md** - Quick start guide
- [ ] **project-spec.md** - Project architecture
- [ ] **API_EXAMPLES.md** - API reference
- [ ] **PROJECT_SUMMARY.md** - What's been created

---

## 🎯 Development Readiness Checklist

You're ready to start developing when:

- [ ] ✅ Docker containers are running
- [ ] ✅ Backend responds to API calls
- [ ] ✅ Database has sample data
- [ ] ✅ Mobile app runs in browser
- [ ] ✅ No errors in logs or console
- [ ] ✅ You understand the project structure
- [ ] ✅ You've read the documentation

---

## 🚀 Next Steps Checklist

Now you can:

- [ ] Create mobile app pages (Home, Map, Settings)
- [ ] Implement voice command UI
- [ ] Add Google Maps integration
- [ ] Test on real device
- [ ] Add new features
- [ ] Customize for your needs

---

## 💾 Backup Checklist

Before making major changes:

- [ ] Commit current code: `git add . && git commit -m "Initial setup"`
- [ ] Create a branch: `git checkout -b feature/my-feature`
- [ ] Backup database: `docker exec guideme-db mongodump`
- [ ] Document your changes

---

## 🎉 Success Criteria

You've successfully set up GuideMe when:

✅ All items in "Pre-Setup Checklist" are checked  
✅ All items in "Initial Setup Checklist" are checked  
✅ All items in "Functionality Testing Checklist" pass  
✅ All items in "Development Readiness Checklist" are checked  

---

## 📞 Need Help?

If you're stuck:

1. ✅ Check this checklist again
2. ✅ Read SETUP.md for detailed instructions
3. ✅ Check Docker logs: `docker logs guideme-backend`
4. ✅ Check browser console (F12)
5. ✅ Review API_EXAMPLES.md for API usage
6. ✅ Read project-spec.md for architecture

---

**Print this checklist and check off items as you complete them!** ✅

*Last Updated: 2025-10-31*

