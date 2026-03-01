# 🧭 GuideMe – Project Specification

**Project Title:** GuideMe – Accessibility Navigation App for Visually Impaired Users

**Last Updated:** 2025-10-31

---

## 📋 Table of Contents

1. [Project Summary](#project-summary)
2. [Architecture Overview](#architecture-overview)
3. [Technology Stack](#technology-stack)
4. [Docker Setup](#docker-setup)
5. [Backend Structure](#backend-structure)
6. [Frontend Structure](#frontend-structure)
7. [Voice Command Logic](#voice-command-logic)
8. [Database Schema](#database-schema)
9. [Project Folder Structure](#project-folder-structure)
10. [Development Workflow](#development-workflow)
11. [Future Enhancements](#future-enhancements)

---

## 🧩 Project Summary

GuideMe is a cross-platform mobile application designed to help **visually impaired users** navigate to **government locations** (hospitals, ministries, police stations, etc.) using **voice commands** and **audio guidance**.

### Key Features:
- 🎤 Voice command input (Speech Recognition)
- 🔊 Audio feedback (Text-to-Speech)
- 🗺️ Google Maps integration for navigation
- 📍 Government places database
- 🐳 Dockerized backend and database
- ♿ Accessibility-first design

### Communication Model:
The app uses **simple HTTP requests** between the Ionic Angular frontend and Node.js backend — no complex REST API framework, just straightforward request/response patterns.

---

## ⚙️ Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                    IONIC ANGULAR APP                        │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐     │
│  │   Speech     │  │  Text-to-    │  │  Google Maps │     │
│  │ Recognition  │  │   Speech     │  │     API      │     │
│  └──────────────┘  └──────────────┘  └──────────────┘     │
│                                                             │
│              HTTP Requests (HttpClient)                     │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          ▼
┌─────────────────────────────────────────────────────────────┐
│                   NODE.JS BACKEND                           │
│                    (Express Server)                         │
│                                                             │
│  POST /get-places    POST /add-place                       │
│  POST /search        POST /get-directions                  │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          ▼
┌─────────────────────────────────────────────────────────────┐
│                    MONGODB DATABASE                         │
│                                                             │
│  Collections: places, users (future)                       │
└─────────────────────────────────────────────────────────────┘
```

---

## 🛠️ Technology Stack

### Frontend:
- **Ionic Framework** (v7+)
- **Angular** (v16+)
- **Capacitor** (for native features)
  - `@capacitor/speech-recognition`
  - `@capacitor/text-to-speech`
  - `@capacitor/haptics` (vibration feedback)
- **Google Maps JavaScript API**

### Backend:
- **Node.js** (v18+)
- **Express.js** (minimal setup)
- **Mongoose** (MongoDB ODM)
- **CORS** (for cross-origin requests)
- **dotenv** (environment variables)

### Database:
- **MongoDB** (v7)

### DevOps:
- **Docker** & **Docker Compose**
- **Git** for version control

---

## 🐳 Docker Setup

### docker-compose.yml

```yaml
version: "3.8"

services:
  backend:
    build: ./backend
    container_name: guideme-backend
    restart: always
    ports:
      - "3000:3000"
    environment:
      - MONGO_URI=mongodb://mongo:27017/guideme
      - NODE_ENV=development
    depends_on:
      - mongo
    networks:
      - guideme-network

  mongo:
    image: mongo:7
    container_name: guideme-db
    restart: always
    ports:
      - "27017:27017"
    volumes:
      - ./mongo-data:/data/db
    networks:
      - guideme-network

networks:
  guideme-network:
    driver: bridge
```

### Backend Dockerfile

```dockerfile
FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 3000

CMD ["node", "server.js"]
```

---

## 🔧 Backend Structure

### Simple HTTP Endpoints (Not REST API)

**File:** `backend/server.js`

```javascript
import express from "express";
import mongoose from "mongoose";
import cors from "cors";
import dotenv from "dotenv";

dotenv.config();
const app = express();

// Middleware
app.use(cors());
app.use(express.json());

// MongoDB Connection
mongoose.connect(process.env.MONGO_URI)
  .then(() => console.log("✅ MongoDB connected"))
  .catch(err => console.error("❌ MongoDB connection error:", err));

// Place Schema
const placeSchema = new mongoose.Schema({
  name: String,
  category: String,
  lat: Number,
  lng: Number,
  address: String,
  phone: String,
});

const Place = mongoose.model("Place", placeSchema);

// Simple HTTP Endpoints
app.post("/get-places", async (req, res) => {
  try {
    const { category } = req.body;
    const places = await Place.find(category ? { category } : {});
    res.json({ success: true, data: places });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
});

app.post("/add-place", async (req, res) => {
  try {
    const place = new Place(req.body);
    await place.save();
    res.json({ success: true, data: place });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
});

app.post("/search", async (req, res) => {
  try {
    const { query } = req.body;
    const places = await Place.find({
      name: { $regex: query, $options: "i" }
    });
    res.json({ success: true, data: places });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
});

// Health check
app.get("/health", (req, res) => {
  res.json({ status: "ok", timestamp: new Date() });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`🚀 Backend running on port ${PORT}`);
});
```

---

## 📱 Frontend Structure

### Angular Service for HTTP Communication

**File:** `mobile/src/app/services/places.service.ts`

```typescript
import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class PlacesService {
  private apiUrl = 'http://localhost:3000';

  constructor(private http: HttpClient) {}

  getPlaces(category?: string): Observable<any> {
    return this.http.post(`${this.apiUrl}/get-places`, { category });
  }

  searchPlaces(query: string): Observable<any> {
    return this.http.post(`${this.apiUrl}/search`, { query });
  }
}
```

### Voice Service

**File:** `mobile/src/app/services/voice.service.ts`

```typescript
import { Injectable } from '@angular/core';
import { SpeechRecognition } from '@capacitor-community/speech-recognition';
import { TextToSpeech } from '@capacitor-community/text-to-speech';

@Injectable({
  providedIn: 'root'
})
export class VoiceService {
  
  async startListening(): Promise<string> {
    const { available } = await SpeechRecognition.available();
    if (!available) throw new Error('Speech recognition not available');
    
    const { matches } = await SpeechRecognition.start({ language: 'ar-JO' });
    return matches[0] || '';
  }

  async speak(text: string): Promise<void> {
    await TextToSpeech.speak({
      text,
      lang: 'ar-JO',
      rate: 0.9,
      pitch: 1.0,
      volume: 1.0
    });
  }

  detectIntent(text: string): string {
    const keywords = {
      hospital: ['مستشفى', 'hospital', 'طبيب'],
      police: ['شرطة', 'police', 'أمن'],
      ministry: ['وزارة', 'ministry'],
    };

    for (const [category, words] of Object.entries(keywords)) {
      if (words.some(word => text.includes(word))) {
        return category;
      }
    }
    return 'unknown';
  }
}
```

---

## 🔊 Voice Command Logic

### User Flow:

1. **User activates voice input** (button press or voice trigger)
2. **App captures speech** using Capacitor Speech Recognition
3. **Intent detection** analyzes the spoken text for keywords
4. **HTTP request sent** to backend with detected category
5. **Backend queries MongoDB** and returns matching places
6. **App displays results** on map and speaks them using TTS
7. **User selects destination** → Google Maps navigation starts

### Example Flow:

```
User says: "أريد الذهاب إلى المستشفى" (I want to go to the hospital)
           ↓
App detects: "hospital" category
           ↓
HTTP POST: /get-places { category: "hospital" }
           ↓
Backend returns: [{ name: "King Hussein Hospital", lat: 31.95, lng: 35.93 }]
           ↓
App speaks: "وجدت مستشفى الملك حسين" (Found King Hussein Hospital)
           ↓
User confirms → Google Maps opens with directions
```

---

## 🗄️ Database Schema

### Places Collection

```javascript
{
  _id: ObjectId,
  name: String,          // "Ministry of Health"
  category: String,      // "ministry", "hospital", "police"
  lat: Number,           // 31.9522
  lng: Number,           // 35.2332
  address: String,       // "Amman, Jordan"
  phone: String,         // "+962-6-1234567"
  createdAt: Date,
  updatedAt: Date
}
```

---

## 🗂️ Project Folder Structure

```
GuideMe/
│
├── backend/
│   ├── Dockerfile
│   ├── server.js
│   ├── package.json
│   ├── .env
│   └── .dockerignore
│
├── mobile/
│   ├── src/
│   │   ├── app/
│   │   │   ├── pages/
│   │   │   │   ├── home/
│   │   │   │   ├── map/
│   │   │   │   └── settings/
│   │   │   ├── services/
│   │   │   │   ├── places.service.ts
│   │   │   │   └── voice.service.ts
│   │   │   └── app.module.ts
│   │   └── assets/
│   ├── capacitor.config.ts
│   └── package.json
│
├── docker-compose.yml
├── project-spec.md (this file)
└── README.md
```

---

## 🚀 Development Workflow

### Initial Setup:

```bash
# Clone repository
git clone <repo-url>
cd GuideMe

# Start Docker containers
docker-compose up -d

# Install mobile dependencies
cd mobile
npm install

# Run Ionic app
ionic serve
```

### Adding New Places (Manual):

```bash
curl -X POST http://localhost:3000/add-place \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Ministry of Health",
    "category": "ministry",
    "lat": 31.9522,
    "lng": 35.2332,
    "address": "Amman, Jordan"
  }'
```

---

## 🔮 Future Enhancements

- [ ] **Admin Dashboard** (Angular web app for managing places)
- [ ] **Dialogflow Integration** (advanced NLU for voice commands)
- [ ] **Emergency Location Sharing** (send location to contacts)
- [ ] **Offline Mode** (cache places locally)
- [ ] **Multi-language Support** (Arabic + English)
- [ ] **User Authentication** (save favorite places)
- [ ] **Figma Design System** (accessible UI components)

---

## ✅ AI Agent Instructions

> **When resuming this project:**
> 
> 1. Read this entire specification document
> 2. Check current project state using `view` tool
> 3. Verify Docker containers are running
> 4. Continue development based on the architecture described above
> 5. Use **simple HTTP requests** (not REST API patterns)
> 6. Prioritize **accessibility** in all UI/UX decisions
> 7. Document all changes made
> 8. Test voice commands and TTS functionality
> 9. Ensure MongoDB data persists across container restarts

---

**Project Owner:** [Your Name]  
**Repository:** f:\GuideMe  
**Status:** In Development  
**Priority:** High (Accessibility Project)

---

*This document should be updated whenever major architectural changes are made.*

