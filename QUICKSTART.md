# ⚡ GuideMe - Quick Start (5 Minutes)

Get GuideMe up and running in just 5 minutes!

---

## 🎯 For Windows Users

```bash
# 1. Open PowerShell or Command Prompt in the project folder
cd f:\GuideMe

# 2. Run the quick start script
start.bat

# 3. Wait for setup to complete (about 2 minutes)

# 4. Start the mobile app
cd mobile
npm install
ionic serve
```

**Done!** 🎉 The app will open at `http://localhost:8100`

---

## 🎯 For Mac/Linux Users

```bash
# 1. Open Terminal in the project folder
cd /path/to/GuideMe

# 2. Make the script executable
chmod +x start.sh

# 3. Run the quick start script
./start.sh

# 4. Start the mobile app
cd mobile
npm install
ionic serve
```

**Done!** 🎉 The app will open at `http://localhost:8100`

---

## 🧪 Test the Backend

Open a new terminal and try these commands:

```bash
# Health check
curl http://localhost:3000/health

# Get all places
curl -X POST http://localhost:3000/get-places \
  -H "Content-Type: application/json" \
  -d '{}'

# Search for hospitals
curl -X POST http://localhost:3000/get-places \
  -H "Content-Type: application/json" \
  -d '{"category":"hospital"}'
```

---

## 📱 What You Get

After running the quick start:

✅ **Backend API** running on `http://localhost:3000`  
✅ **MongoDB** with 12 sample government places  
✅ **Docker containers** for easy management  
✅ **Mobile app** ready to develop  

### Sample Data Includes:

- 🏥 3 Hospitals (مستشفيات)
- 🏛️ 3 Ministries (وزارات)
- 👮 3 Police Stations (مراكز شرطة)
- ⚖️ 1 Court (محكمة)
- 🏢 2 Municipalities (بلديات)

---

## 🎮 Try These Features

### 1. Voice Commands (Mock Mode in Browser)

The voice service is ready but uses mock data in browser mode. To test:

1. Open browser console (F12)
2. Type: `voiceService.startListening()`
3. See mock response: "أريد الذهاب إلى المستشفى"

### 2. Search Places

```typescript
// In browser console
placesService.searchPlaces('مستشفى').subscribe(console.log);
```

### 3. Get Nearby Places

```typescript
// In browser console
placesService.getNearbyPlaces(31.9539, 35.9106, 10).subscribe(console.log);
```

---

## 🛑 Stop Everything

```bash
# Stop Docker containers
docker-compose down

# Stop Ionic dev server
# Press Ctrl+C in the terminal running ionic serve
```

---

## 🔄 Restart Everything

```bash
# Windows
start.bat

# Mac/Linux
./start.sh

# Then start mobile app
cd mobile
ionic serve
```

---

## 📚 Learn More

- **Full Documentation**: See `README.md`
- **Detailed Setup**: See `SETUP.md`
- **Project Architecture**: See `project-spec.md`

---

## 🆘 Having Issues?

### Backend won't start?
```bash
docker logs guideme-backend
```

### Database connection error?
```bash
docker-compose down
docker-compose up -d
```

### Port already in use?
```bash
# Windows
netstat -ano | findstr :3000

# Mac/Linux
lsof -i :3000
```

### Mobile app errors?
```bash
cd mobile
rm -rf node_modules package-lock.json
npm install
ionic serve
```

---

## ✨ What's Next?

1. **Explore the code** in `mobile/src/app/services/`
2. **Add new places** using the API
3. **Customize categories** in `backend/server.js`
4. **Build native apps** with `ionic capacitor add android/ios`
5. **Add real voice recognition** by installing Capacitor plugins

---

**Ready to build something amazing? Let's go! 🚀**

