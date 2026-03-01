# 🧭 GuideMe - Accessibility Navigation App

**GuideMe** is a voice-controlled navigation application designed to help visually impaired users navigate to government locations in Jordan using voice commands and audio guidance.

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![License](https://img.shields.io/badge/license-MIT-green)
![Platform](https://img.shields.io/badge/platform-iOS%20%7C%20Android-lightgrey)

---

## 📋 Table of Contents

- [Features](#-features)
- [Architecture](#-architecture)
- [Prerequisites](#-prerequisites)
- [Quick Start](#-quick-start)
- [Project Structure](#-project-structure)
- [API Endpoints](#-api-endpoints)
- [Development](#-development)
- [Testing](#-testing)
- [Deployment](#-deployment)
- [Contributing](#-contributing)

---

## ✨ Features

- 🎤 **Voice Commands** - Navigate using natural voice input (Arabic & English)
- 🔊 **Audio Feedback** - Text-to-speech guidance for all interactions
- 🗺️ **Google Maps Integration** - Real-time navigation and directions
- 📍 **Location-Based Search** - Find nearby government facilities
- ♿ **Accessibility First** - Designed specifically for visually impaired users
- 🐳 **Dockerized Backend** - Easy deployment and scaling
- 📱 **Cross-Platform** - Works on iOS and Android

### Supported Location Categories

- 🏥 Hospitals
- 🏛️ Ministries
- 👮 Police Stations
- ⚖️ Courts
- 🏢 Municipalities

---

## 🏗️ Architecture

```
┌─────────────────────────────────────┐
│     Ionic Angular Mobile App        │
│  (Voice Input + Google Maps)        │
└──────────────┬──────────────────────┘
               │ HTTP Requests
               ▼
┌─────────────────────────────────────┐
│    Node.js + Express Backend        │
│         (REST-like API)             │
└──────────────┬──────────────────────┘
               │ Mongoose ODM
               ▼
┌─────────────────────────────────────┐
│         MongoDB Database            │
│      (Government Places)            │
└─────────────────────────────────────┘
```

---

## 📦 Prerequisites

Before you begin, ensure you have the following installed:

- **Node.js** (v18 or higher) - [Download](https://nodejs.org/)
- **Docker** & **Docker Compose** - [Download](https://www.docker.com/)
- **Ionic CLI** - Install with: `npm install -g @ionic/cli`
- **Git** - [Download](https://git-scm.com/)

### Optional (for mobile development):
- **Android Studio** (for Android development)
- **Xcode** (for iOS development, macOS only)

---

## 🚀 Quick Start

### 1. Clone the Repository

```bash
git clone <repository-url>
cd GuideMe
```

### 2. Start Backend with Docker

```bash
# Start MongoDB and Backend containers
docker-compose up -d

# Check if containers are running
docker ps

# View backend logs
docker logs guideme-backend -f
```

The backend will be available at `http://localhost:3000`

### 3. Seed the Database

```bash
# Enter the backend container
docker exec -it guideme-backend sh

# Run the seed script
npm run seed

# Exit container
exit
```

### 4. Install Mobile Dependencies

```bash
cd mobile
npm install
```

### 5. Run the Mobile App

```bash
# Run in browser (development)
ionic serve

# Or run on Android
ionic capacitor run android

# Or run on iOS (macOS only)
ionic capacitor run ios
```

The app will open at `http://localhost:8100`

---

## 📁 Project Structure

```
GuideMe/
│
├── backend/                    # Node.js Backend
│   ├── server.js              # Main server file
│   ├── seed.js                # Database seeding script
│   ├── package.json           # Backend dependencies
│   ├── Dockerfile             # Backend container config
│   ├── .env.example           # Environment variables template
│   └── .gitignore
│
├── mobile/                     # Ionic Angular App
│   ├── src/
│   │   ├── app/
│   │   │   ├── services/      # Angular services
│   │   │   │   ├── places.service.ts
│   │   │   │   ├── voice.service.ts
│   │   │   │   └── location.service.ts
│   │   │   ├── pages/         # App pages/screens
│   │   │   └── app.module.ts
│   │   └── assets/            # Images, icons, etc.
│   ├── capacitor.config.ts    # Capacitor configuration
│   └── package.json           # Mobile dependencies
│
├── docker-compose.yml          # Docker orchestration
├── project-spec.md            # Detailed project specification
├── README.md                  # This file
└── .gitignore
```

---

## 🔌 API Endpoints

### Base URL: `http://localhost:3000`

| Method | Endpoint | Description | Request Body |
|--------|----------|-------------|--------------|
| GET | `/health` | Health check | - |
| POST | `/get-places` | Get all places or by category | `{ category?: string }` |
| POST | `/search` | Search places by name | `{ query: string }` |
| POST | `/get-place` | Get single place by ID | `{ id: string }` |
| POST | `/get-nearby` | Get nearby places | `{ lat: number, lng: number, radius?: number, category?: string }` |
| POST | `/add-place` | Add new place | `{ name, category, lat, lng, address?, phone?, description? }` |
| POST | `/update-place` | Update place | `{ id: string, ...updates }` |
| POST | `/delete-place` | Delete place (soft) | `{ id: string }` |
| GET | `/categories` | Get all categories | - |

### Example Request

```bash
# Get all hospitals
curl -X POST http://localhost:3000/get-places \
  -H "Content-Type: application/json" \
  -d '{"category": "hospital"}'

# Search for a place
curl -X POST http://localhost:3000/search \
  -H "Content-Type: application/json" \
  -d '{"query": "مستشفى"}'
```

---

## 💻 Development

### Backend Development

```bash
# Install dependencies
cd backend
npm install

# Create .env file
cp .env.example .env

# Run in development mode (with nodemon)
npm run dev

# Run in production mode
npm start
```

### Mobile Development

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

# Sync changes to native projects
ionic capacitor sync

# Open in native IDE
ionic capacitor open android
ionic capacitor open ios
```

### Install Capacitor Plugins

```bash
cd mobile

# Speech Recognition
npm install @capacitor-community/speech-recognition

# Text-to-Speech
npm install @capacitor-community/text-to-speech

# Geolocation
npm install @capacitor/geolocation

# Haptics (vibration)
npm install @capacitor/haptics

# Sync with native projects
npx cap sync
```

---

## 🧪 Testing

### Test Backend API

```bash
# Health check
curl http://localhost:3000/health

# Get all places
curl -X POST http://localhost:3000/get-places \
  -H "Content-Type: application/json" \
  -d '{}'

# Add a test place
curl -X POST http://localhost:3000/add-place \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test Hospital",
    "category": "hospital",
    "lat": 31.9539,
    "lng": 35.9106,
    "address": "Amman, Jordan"
  }'
```

### Test Mobile App

1. Open the app in browser: `ionic serve`
2. Open browser console (F12)
3. Check for any errors
4. Test voice service (mock mode in browser)
5. Test places service API calls

---

## 🚢 Deployment

### Backend Deployment (Docker)

```bash
# Build and start containers
docker-compose up -d --build

# View logs
docker-compose logs -f

# Stop containers
docker-compose down

# Stop and remove volumes
docker-compose down -v
```

### Mobile App Deployment

#### Android

```bash
cd mobile

# Build production APK
ionic capacitor build android --prod

# Generate signed APK in Android Studio
ionic capacitor open android
# Then: Build > Generate Signed Bundle/APK
```

#### iOS

```bash
cd mobile

# Build for iOS
ionic capacitor build ios --prod

# Open in Xcode
ionic capacitor open ios
# Then: Product > Archive
```

---

## 🔧 Configuration

### Environment Variables

Create `backend/.env` file:

```env
MONGO_URI=mongodb://mongo:27017/guideme
NODE_ENV=development
PORT=3000
```

### Google Maps API Key

Add your Google Maps API key in `mobile/src/index.html`:

```html
<script src="https://maps.googleapis.com/maps/api/js?key=YOUR_API_KEY"></script>
```

---

## 🐛 Troubleshooting

### Backend Issues

**Problem:** MongoDB connection error
```bash
# Solution: Restart Docker containers
docker-compose down
docker-compose up -d
```

**Problem:** Port 3000 already in use
```bash
# Solution: Change port in docker-compose.yml
ports:
  - "3001:3000"  # Use 3001 instead
```

### Mobile Issues

**Problem:** CORS errors
```bash
# Solution: Backend already has CORS enabled
# Make sure backend is running on http://localhost:3000
```

**Problem:** Capacitor plugins not working
```bash
# Solution: Sync native projects
cd mobile
npx cap sync
```

---

## 📚 Additional Resources

- [Ionic Documentation](https://ionicframework.com/docs)
- [Angular Documentation](https://angular.io/docs)
- [Capacitor Documentation](https://capacitorjs.com/docs)
- [MongoDB Documentation](https://docs.mongodb.com/)
- [Express.js Documentation](https://expressjs.com/)

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License.

---

## 👥 Team

**Project Owner:** [Your Name]  
**Repository:** f:\GuideMe  
**Status:** In Development

---

## 📞 Support

For questions or issues, please open an issue on GitHub or contact the development team.

---

**Made with ❤️ for accessibility**

