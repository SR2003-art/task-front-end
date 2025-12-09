# How to Get Your RapidAPI Key - Step by Step Guide

## Step 1: Go to RapidAPI Website
Visit: https://rapidapi.com/

## Step 2: Sign Up (Free)
1. Click **"Sign Up"** button (top right)
2. Choose one of these options:
   - Sign up with **Google** (easiest)
   - Sign up with **GitHub**
   - Sign up with **Email**
3. Complete the registration process

## Step 3: Subscribe to Google Translate API
1. After logging in, go to: https://rapidapi.com/googlecloud/api/google-translate1
2. You'll see different subscription plans
3. Click on **"Basic"** or **"Free"** plan (usually has free tier)
4. Click **"Subscribe"** button
5. Read and accept the terms if prompted

## Step 4: Get Your API Key
1. Once subscribed, you'll see your **API Key** on the same page
2. Look for a section that says:
   - **"X-RapidAPI-Key"**
   - Or **"Your RapidAPI Key"**
   - It will look like: `abc123def456ghi789...` (long string of letters and numbers)
3. **Copy this key** (it's usually shown in a code block)

## Step 5: Paste in .env File
1. The `.env` file should be open in Notepad now
2. Replace `your_rapidapi_key_here` with your actual key
3. Example:
   ```
   VITE_RAPIDAPI_KEY=abc123def456ghi789jkl012mno345pqr678stu901vwx234yz
   ```
4. **Save the file** (Ctrl+S)
5. Close Notepad

## Visual Guide

When you visit the RapidAPI Google Translate page, you'll see:
```
┌─────────────────────────────────────┐
│  Google Translate                   │
│  API Endpoint: translate/v2         │
│                                     │
│  Your RapidAPI Key:                 │
│  ┌─────────────────────────────┐   │
│  │ abc123def456ghi789...       │   │ ← COPY THIS
│  └─────────────────────────────┘   │
│                                     │
│  [Subscribe] [Test Endpoint]        │
└─────────────────────────────────────┘
```

## Alternative: If You Can't Find Free Tier

Some APIs require payment. If Google Translate requires payment, you can:

### Option 1: Use a Different Free Translation API
- **LibreTranslate**: https://rapidapi.com/digiwalls/api/libretranslate
- **MyMemory Translation**: https://rapidapi.com/worldapi/api/mymemory-translation-memory-v1

### Option 2: Use Google Translate Free Alternative
I can modify the code to use a different free translation service.

## After Getting Your Key

1. Open `.env` file in Notepad (I've opened it for you)
2. Replace the placeholder with your actual key
3. Save and close
4. Run `npm run dev` to start the app

## Need Help?
If you encounter any issues, let me know and I can:
- Modify the code to use a different free API
- Help troubleshoot any errors
- Create a mock version for testing without API


