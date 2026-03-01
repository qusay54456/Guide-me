# 🎤 Voice Commands Guide

## Overview

The GuideMe app supports voice commands in both Arabic and English for hands-free navigation and simulation control.

---

## 🏠 Home Page Voice Commands

### Navigation Commands

**Purpose**: Find and navigate to the nearest place of a specific category

**Arabic Commands**:
- "أريد الذهاب إلى أقرب مستشفى" (I want to go to the nearest hospital)
- "أريد الذهاب إلى أقرب شرطة" (I want to go to the nearest police station)
- "أريد الذهاب إلى أقرب وزارة" (I want to go to the nearest ministry)
- "أريد الذهاب إلى أقرب بلدية" (I want to go to the nearest municipality)

**English Commands**:
- "I want to go to the nearest hospital"
- "I want to go to the nearest police station"
- "I want to go to the nearest ministry"
- "I want to go to the nearest municipality"

**Supported Categories**:
- 🏥 **Hospital** (مستشفى)
- 👮 **Police** (شرطة)
- 🏛️ **Ministry** (وزارة)
- 🏢 **Municipality** (بلدية)
- ⚖️ **Court** (محكمة)

---

## 🗺️ Map View Voice Commands

### Simulation Control

#### Start Simulation

**Arabic Commands**:
- "ابدأ المحاكاة" (Start simulation)
- "ابدا المحاكاة" (Start simulation - without hamza)
- "بدء المحاكاة" (Begin simulation)
- "start simulation"

**What Happens**:
- ✅ Simulation mode starts
- ✅ Marker begins moving along route
- ✅ Route line progressively disappears
- ✅ Progress bar updates
- 🔊 Voice feedback: "بدء المحاكاة"

---

#### Stop Simulation

**Arabic Commands**:
- "إيقاف" (Stop)
- "ايقاف" (Stop - without hamza)
- "توقف" (Stop)
- "قف" (Stop)
- "stop"

**What Happens**:
- ⏹️ Simulation stops completely
- ⏹️ Marker stops moving
- ⏹️ Route remains visible
- 🔊 Voice feedback: "إيقاف المحاكاة"

---

#### Pause Simulation

**Arabic Commands**:
- "وقف مؤقت" (Pause)
- "توقف مؤقت" (Temporary stop)
- "pause"

**What Happens**:
- ⏸️ Simulation pauses temporarily
- ⏸️ Can be resumed later
- 🔊 Voice feedback: "تم إيقاف المحاكاة مؤقتاً"

---

#### Resume Simulation

**Arabic Commands**:
- "استئناف" (Resume)
- "استمر" (Continue)
- "كمل" (Complete/Continue)
- "resume"

**What Happens**:
- ▶️ Simulation resumes from current position
- ▶️ Marker continues moving
- 🔊 Voice feedback: "تم استئناف المحاكاة"

---

#### Speed Control

**Increase Speed**:

**Arabic Commands**:
- "سرعة أسرع" (Faster speed)
- "أسرع" (Faster)
- "faster"

**What Happens**:
- ⚡ Speed increases by 0.5x
- ⚡ Maximum speed: 5x
- 🔊 Voice feedback: "السرعة [number]"

**Decrease Speed**:

**Arabic Commands**:
- "سرعة أبطأ" (Slower speed)
- "أبطأ" (Slower)
- "slower"

**What Happens**:
- 🐌 Speed decreases by 0.5x
- 🐌 Minimum speed: 0.5x
- 🔊 Voice feedback: "السرعة [number]"

---

### Navigation Control

#### Start Navigation

**Arabic Commands**:
- "ابدأ الملاحة" (Start navigation)
- "بدء الملاحة" (Begin navigation)
- "start navigation"

**What Happens**:
- 🧭 Voice-guided navigation starts
- 🧭 Real-time location tracking begins
- 🧭 Turn-by-turn voice instructions
- 🔊 Voice feedback: Navigation instructions

---

#### Stop Navigation

**Arabic Commands**:
- "إيقاف الملاحة" (Stop navigation)
- "توقف" (Stop)
- "stop"

**What Happens**:
- ⏹️ Navigation stops
- ⏹️ Location tracking stops
- ⏹️ Voice instructions stop

---

## 🎯 How to Use Voice Commands

### Step 1: Enable Voice Recognition

1. Open the GuideMe app
2. Make sure microphone icon is **ON** (not red)
3. Grant microphone permissions if asked

### Step 2: Speak Clearly

- **Speak in Arabic or English**
- **Use clear pronunciation**
- **Wait for the app to process**
- **Listen for voice feedback**

### Step 3: Check Console Logs

Open browser console (F12) to see:
- `🎤 Recognized: [your speech]`
- `🎤 Processing command: [command]`
- `🎮 Voice command: [action]`

---

## 📋 Command Reference Table

| Action | Arabic | English | Context |
|--------|--------|---------|---------|
| **Find Hospital** | أريد الذهاب إلى أقرب مستشفى | I want to go to nearest hospital | Home Page |
| **Find Police** | أريد الذهاب إلى أقرب شرطة | I want to go to nearest police | Home Page |
| **Start Simulation** | ابدأ المحاكاة | start simulation | Map View |
| **Stop** | إيقاف / توقف / قف | stop | Map View |
| **Pause** | وقف مؤقت | pause | Map View |
| **Resume** | استئناف / استمر | resume | Map View |
| **Faster** | أسرع | faster | Map View |
| **Slower** | أبطأ | slower | Map View |
| **Start Navigation** | ابدأ الملاحة | start navigation | Map View |

---

## 🔧 Technical Details

### Voice Recognition

**Technology**: Web Speech API (webkitSpeechRecognition)

**Language**: Arabic (ar-SA) with English fallback

**Mode**: Continuous listening

**Requirements**:
- ✅ Internet connection (for speech-to-text)
- ✅ Microphone permissions
- ✅ HTTPS or localhost

### Text-to-Speech

**Technology**: SpeechSynthesis API

**Language**: Arabic (ar-SA)

**Voice**: System Arabic voice (if installed)

**Fallback**: Default system voice

---

## 🐛 Troubleshooting

### Voice Commands Not Working

**Problem**: App doesn't respond to voice commands

**Solutions**:
1. ✅ Check microphone permissions
2. ✅ Verify internet connection
3. ✅ Check browser console for errors
4. ✅ Try speaking louder/clearer
5. ✅ Use alternative command phrases

### Network Error

**Problem**: "Network error - Speech recognition requires HTTPS or localhost"

**Solutions**:
1. ✅ Make sure you're on `localhost:8100`
2. ✅ Check internet connection
3. ✅ Restart the app

### No Arabic Voice

**Problem**: App speaks in English instead of Arabic

**Solutions**:
1. ✅ Install Arabic language pack on Windows
2. ✅ See `INSTALL_ARABIC_VOICES.md` for instructions
3. ✅ Restart browser after installation

---

## 💡 Tips for Best Results

### 1. Speak Naturally
- Don't shout or whisper
- Use normal conversational tone
- Pause briefly between words

### 2. Use Keywords
- Include key words like "ابدأ" (start), "إيقاف" (stop)
- Don't need to say exact phrase
- App detects intent from keywords

### 3. Wait for Feedback
- Listen for voice confirmation
- Check visual feedback on screen
- Wait for action to complete

### 4. Check Console
- Open browser console (F12)
- Watch for recognition logs
- Debug issues easily

---

## 🚀 Examples

### Example 1: Start Simulation

**You say**: "ابدأ المحاكاة"

**App does**:
1. 🎤 Recognizes: "ابدأ المحاكاة"
2. 🎮 Starts simulation
3. 🔊 Says: "بدء المحاكاة"
4. ▶️ Marker starts moving

### Example 2: Stop Simulation

**You say**: "قف" or "stop"

**App does**:
1. 🎤 Recognizes: "قف"
2. ⏹️ Stops simulation
3. 🔊 Says: "إيقاف المحاكاة"
4. ⏹️ Marker stops

### Example 3: Speed Control

**You say**: "أسرع"

**App does**:
1. 🎤 Recognizes: "أسرع"
2. ⚡ Increases speed by 0.5x
3. 🔊 Says: "السرعة 1.5" (or current speed)
4. 🏃 Simulation moves faster

---

## 📝 Summary

Voice commands are now fully integrated into the GuideMe app:

✅ **Home Page**: Find nearest places by voice  
✅ **Map View**: Control simulation by voice  
✅ **Arabic & English**: Both languages supported  
✅ **Hands-free**: Complete control without touching screen  
✅ **Voice Feedback**: Confirms every action  

**Ready to use!** Just speak and the app will respond! 🎉

