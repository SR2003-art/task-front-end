# 🚀 How to Run the React App - Step by Step

## 📋 Prerequisites: Install Node.js First

Since Node.js is not installed on your system, follow these steps:

---

## **STEP 1: Install Node.js** ⬇️

1. **Open your web browser**
2. **Go to:** https://nodejs.org/
3. **Download** the **LTS version** (recommended, it's the green button)
   - Example: "20.10.0 LTS"
   - This will download a `.msi` file
4. **Run the downloaded file** and install:
   - Click "Next" through the installation wizard
   - Accept the license agreement
   - Keep default installation settings
   - **Important:** Make sure "Add to PATH" is checked (it's usually checked by default)
   - Click "Install"
   - Wait for installation to complete
5. **Restart your computer** (or close and reopen Command Prompt/PowerShell)

---

## **STEP 2: Verify Installation** ✅

After installing Node.js:

1. **Open Command Prompt** or **PowerShell**
   - Press `Win + R`, type `cmd`, press Enter
   
2. **Check if Node.js is installed:**
   ```bash
   node --version
   ```
   Should show: `v20.x.x` or similar

3. **Check if npm is installed:**
   ```bash
   npm --version
   ```
   Should show: `10.x.x` or similar

If both commands work, you're ready! ✅

---

## **STEP 3: Install Dependencies** 📦

### **Option A: Easy Way (Windows)**
1. **Open File Explorer**
2. **Navigate to:** `c:\task\`
3. **Double-click:** `INSTALL_AND_RUN.bat`
4. Wait for installation to complete

### **Option B: Manual Way**
1. **Open Command Prompt** or **PowerShell**
2. **Navigate to the project folder:**
   ```bash
   cd c:\task
   ```
3. **Install dependencies:**
   ```bash
   npm install
   ```
4. Wait for installation to complete (may take 2-5 minutes)

---

## **STEP 4: Run the Application** 🏃

### **Option A: Easy Way (Windows)**
1. **Double-click:** `RUN_APP.bat`
2. The app will start automatically

### **Option B: Manual Way**
1. **In Command Prompt/PowerShell** (in `c:\task\` folder)
2. **Run:**
   ```bash
   npm run dev
   ```
3. You'll see output like:
   ```
   VITE v5.0.8  ready in 500 ms

   ➜  Local:   http://localhost:5173/
   ➜  Network: use --host to expose
   ```

---

## **STEP 5: Open in Browser** 🌐

1. **Copy the URL** from the terminal: `http://localhost:5173`
2. **Open your browser** (Chrome, Firefox, Edge, etc.)
3. **Paste the URL** in the address bar
4. **Press Enter**

You should see your React app! 🎉

---

## **Quick Reference Commands**

Once Node.js is installed, you can use these commands in `c:\task\`:

```bash
# Install dependencies (first time only)
npm install

# Start development server
npm run dev

# Build for production
npm run build
```

---

## **Troubleshooting** 🔧

### Problem: "node is not recognized"
- **Solution:** Node.js is not installed or not in PATH
- **Fix:** Install Node.js from https://nodejs.org/ and restart your computer

### Problem: "npm is not recognized"
- **Solution:** npm comes with Node.js
- **Fix:** Reinstall Node.js and make sure to check "Add to PATH"

### Problem: "node_modules not found"
- **Solution:** Dependencies not installed
- **Fix:** Run `npm install` first

### Problem: Port 5173 already in use
- **Solution:** Another app is using that port
- **Fix:** Close other apps or change port in `vite.config.js`

### Problem: Installation takes too long
- **Solution:** This is normal! First install can take 2-5 minutes
- **Fix:** Just wait, it's downloading packages

---

## **Visual Guide** 👀

```
1. Install Node.js from nodejs.org
   ↓
2. Open Command Prompt in c:\task\
   ↓
3. Run: npm install
   ↓
4. Run: npm run dev
   ↓
5. Open http://localhost:5173 in browser
   ↓
   ✅ Your app is running!
```

---

## **Need Help?** 💬

If you encounter any issues:
1. Make sure Node.js is installed: `node --version`
2. Make sure you're in the correct folder: `c:\task\`
3. Check that `package.json` exists in the folder
4. Try deleting `node_modules` folder (if it exists) and run `npm install` again

---

**That's it! Once Node.js is installed, the app will run easily.** 🚀


