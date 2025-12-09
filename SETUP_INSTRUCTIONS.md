# Setup Instructions

## Step 1: Install Node.js
Node.js is not currently installed on your system. Please:
1. Download Node.js from https://nodejs.org/
2. Install it (this will also install npm)
3. Restart your terminal/command prompt after installation

## Step 2: Install Dependencies
Once Node.js is installed, run:
```bash
npm install
```

## Step 3: Create .env File
Create a `.env` file in the root directory (`c:\task\.env`) with the following content:

```
VITE_RAPIDAPI_KEY=your_rapidapi_key_here
```

Replace `your_rapidapi_key_here` with your actual RapidAPI key from:
https://rapidapi.com/googlecloud/api/google-translate1

## Step 4: Run the Development Server
```bash
npm run dev
```


