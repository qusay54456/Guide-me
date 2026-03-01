# Voice Recognition Troubleshooting Guide

## ⚠️ Network Error Issue

If you see this error in the console:
```
🎤 Recognition error: network
⚠️ التعرف الصوتي غير متاح حالياً - يتطلب اتصال بالإنترنت
```

This means the Web Speech API cannot connect to Google's speech recognition servers.

---

## 🔍 Why This Happens

The Web Speech API (used for speech recognition) requires:

1. **Active Internet Connection** - Speech recognition is processed by Google's servers
2. **Microphone Permissions** - Browser must have access to your microphone
3. **Secure Context** - HTTPS or localhost (you're already on localhost, so this is OK)

---

## ✅ Solutions

### Solution 1: Check Internet Connection

Make sure you have an active internet connection:

```powershell
# Test internet connectivity
ping google.com
```

If you don't have internet, the speech recognition will not work.

### Solution 2: Grant Microphone Permissions

1. When you click the voice button, your browser should ask for microphone permission
2. Click **Allow** when prompted
3. If you accidentally clicked "Block", you need to reset permissions:

**In Chrome/Edge:**
- Click the 🔒 lock icon in the address bar
- Find "Microphone" permission
- Change it to "Allow"
- Refresh the page

### Solution 3: Check Browser Console for Specific Errors

Open browser DevTools (F12) and check the Console tab for:
- Red error messages about microphone
- Permission denied errors
- Network connectivity issues

### Solution 4: Test in Different Browser

Try using:
- **Google Chrome** (best support)
- **Microsoft Edge** (Chromium-based, good support)
- Avoid Firefox (limited Web Speech API support)

### Solution 5: Use HTTPS (Production)

For production deployment, make sure your app is served over HTTPS:
- Web Speech API works best with HTTPS
- Some browsers restrict microphone access on HTTP

---

## 🎤 How to Test Voice Recognition

1. **Open the app**: http://localhost:8100
2. **Click the microphone button** on the home page
3. **Allow microphone access** when prompted
4. **Check console** for:
   ```
   🎤 Continuous listening started
   ```
5. **Speak in Arabic** and check if text appears

---

## 🔧 Alternative: Disable Voice Features Temporarily

If you want to test the app without voice recognition, you can:

1. Comment out the voice initialization in the home page
2. Or simply don't click the microphone button
3. The rest of the app (admin login, places management) will work fine

---

## 📱 For Mobile Devices

When you deploy to actual mobile devices using Capacitor:

1. **Install Capacitor Speech Recognition plugin**:
   ```bash
   npm install @capacitor-community/speech-recognition
   ```

2. **Add permissions** to native projects:
   - **Android**: Add microphone permission to AndroidManifest.xml
   - **iOS**: Add microphone usage description to Info.plist

3. **Use native speech recognition** instead of Web API (more reliable)

---

## 🎯 Current Status

- ✅ Voice service is properly configured
- ✅ Error handling prevents infinite loops
- ✅ Arabic language is set (ar-SA)
- ⚠️ Network error indicates internet/permission issue
- ℹ️ Text-to-Speech (speaking) works offline
- ℹ️ Speech-to-Text (recognition) requires internet

---

## 💡 Quick Fix for Testing

If you just want to test the admin login and other features without voice:

1. **Ignore the voice errors** - they won't affect other features
2. **Don't click the microphone button**
3. **Focus on testing**:
   - Admin login
   - Places management
   - Map features

The voice recognition is an optional feature and the app works fine without it!

---

## 🌐 Internet Connection Test

Run this in PowerShell to verify internet connectivity:

```powershell
# Test connection to Google (required for speech recognition)
Test-NetConnection -ComputerName google.com -Port 443

# Or simple ping
ping google.com
```

If these fail, you need to fix your internet connection first.

