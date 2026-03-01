# 🔊 How to Install Arabic Text-to-Speech Voices on Windows

## 📋 Overview

Your GuideMe app is already configured to use Arabic voices for Text-to-Speech. However, **Windows doesn't include Arabic voices by default**. You need to install them manually.

---

## ✅ Step-by-Step Installation Guide

### Step 1: Open Windows Settings

1. Press `Windows + I` to open Settings
2. Or click **Start** → **Settings** (⚙️ gear icon)

### Step 2: Go to Language Settings

1. Click on **Time & Language**
2. Click on **Language** (or **Language & Region** on Windows 11)

### Step 3: Add Arabic Language

1. Click **Add a language** (or **Add a preferred language**)
2. In the search box, type: **Arabic** or **العربية**
3. You'll see multiple Arabic options:
   - **Arabic (Saudi Arabia)** - العربية (المملكة العربية السعودية) - **Recommended**
   - **Arabic (Egypt)** - العربية (مصر)
   - **Arabic (Jordan)** - العربية (الأردن)
   - **Arabic (United Arab Emirates)** - العربية (الإمارات)
   
4. Select **Arabic (Saudi Arabia)** (best support)
5. Click **Next**

### Step 4: Install Language Features

1. You'll see a list of optional features to install:
   - ✅ **Speech** - Check this (REQUIRED for Text-to-Speech)
   - ✅ **Text-to-speech** - Check this (REQUIRED)
   - ⬜ Basic typing (optional)
   - ⬜ Handwriting (optional)
   - ⬜ Optical character recognition (optional)

2. Click **Install**

### Step 5: Wait for Download

- The download size is approximately **50-100 MB**
- Wait for the installation to complete (may take 5-10 minutes)
- You'll see a progress indicator

### Step 6: Restart Your Browser

1. **Close all browser windows** (Chrome, Edge, etc.)
2. **Reopen your browser**
3. Navigate back to your app: `http://localhost:8100`

---

## 🧪 Test Arabic Voices

### Option 1: Use the Test Page

1. Open this file in your browser:
   ```
   file:///F:/GuideMe/mobile/src/app/test-voices.html
   ```

2. Or navigate to:
   ```
   http://localhost:8100/assets/test-voices.html
   ```
   (if you copy the file to `mobile/src/assets/`)

3. Click **"تحديث قائمة الأصوات"** (Refresh voice list)

4. You should see Arabic voices listed in green

5. Click **"اختبار الصوت العربي"** (Test Arabic voice)

### Option 2: Test in Browser Console

1. Open your app: `http://localhost:8100`
2. Press `F12` to open DevTools
3. Go to **Console** tab
4. Paste this code:

```javascript
// Get all voices
const voices = window.speechSynthesis.getVoices();
console.log('Total voices:', voices.length);

// Find Arabic voices
const arabicVoices = voices.filter(v => v.lang.startsWith('ar-'));
console.log('Arabic voices:', arabicVoices);

// Test Arabic speech
if (arabicVoices.length > 0) {
  const utterance = new SpeechSynthesisUtterance('مرحباً، هذا اختبار للصوت العربي');
  utterance.voice = arabicVoices[0];
  utterance.lang = 'ar-SA';
  window.speechSynthesis.speak(utterance);
  console.log('✅ Speaking in Arabic!');
} else {
  console.log('❌ No Arabic voices found');
}
```

---

## 🔍 Verify Installation

After installing and restarting your browser, check:

### In Browser Console:

```javascript
window.speechSynthesis.getVoices().filter(v => v.lang.startsWith('ar-'))
```

**Expected output** (if installed correctly):
```javascript
[
  {
    name: "Microsoft Hoda - Arabic (Saudi Arabia)",
    lang: "ar-SA",
    localService: true,
    default: false
  }
]
```

**If you see an empty array `[]`**, Arabic voices are not installed yet.

---

## 🎯 Available Arabic Voices by Country

| Country | Voice Name | Language Code |
|---------|------------|---------------|
| Saudi Arabia | Microsoft Hoda | ar-SA |
| Egypt | Microsoft Naayf | ar-EG |
| Jordan | - | ar-JO |
| UAE | - | ar-AE |

**Note**: Voice availability depends on your Windows version and installed language packs.

---

## ⚠️ Troubleshooting

### Problem 1: No Arabic voices after installation

**Solution**:
1. Make sure you checked **"Speech"** and **"Text-to-speech"** during installation
2. Restart your **computer** (not just browser)
3. Check Windows Update for any pending updates
4. Try installing a different Arabic variant (e.g., Egypt instead of Saudi Arabia)

### Problem 2: Voices not showing in browser

**Solution**:
1. Close **ALL** browser windows completely
2. Make sure browser process is not running (check Task Manager)
3. Reopen browser
4. Clear browser cache: `Ctrl + Shift + Delete`

### Problem 3: Installation fails

**Solution**:
1. Check your internet connection
2. Make sure you have enough disk space (at least 500 MB free)
3. Run Windows Update first
4. Try installing from **Settings** → **Apps** → **Optional features**

### Problem 4: Voice sounds robotic or wrong language

**Solution**:
1. Make sure you installed the correct Arabic variant
2. Try different Arabic voices (Saudi Arabia usually has best quality)
3. Adjust speech rate in the code (currently set to 0.9)

---

## 🚀 After Installation

Once Arabic voices are installed, your GuideMe app will automatically:

1. ✅ Detect Arabic voices on startup
2. ✅ Use Arabic voice for all speech output
3. ✅ Log which voice is being used in console:
   ```
   🔊 Using Arabic voice: Microsoft Hoda - Arabic (Saudi Arabia) ar-SA
   ```

---

## 💡 Quick Test Commands

### PowerShell (Check installed languages):
```powershell
Get-WinUserLanguageList
```

### PowerShell (Check installed speech voices):
```powershell
Add-Type -AssemblyName System.Speech
$synth = New-Object System.Speech.Synthesis.SpeechSynthesizer
$synth.GetInstalledVoices() | Select-Object -ExpandProperty VoiceInfo
```

---

## 📱 For Mobile Devices

When deploying to actual mobile devices:

- **Android**: Arabic TTS voices are usually pre-installed
- **iOS**: Arabic voices available in Settings → Accessibility → Spoken Content → Voices

No additional installation needed on mobile!

---

## 🎓 Summary

1. ✅ Open **Settings** → **Time & Language** → **Language**
2. ✅ Add **Arabic (Saudi Arabia)**
3. ✅ Install **Speech** and **Text-to-speech** features
4. ✅ Wait for download to complete
5. ✅ **Restart browser**
6. ✅ Test using the test page or browser console

After this, your GuideMe app will speak in Arabic! 🎉

