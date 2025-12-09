# Where to Create the .env File

## Current Project Structure

```
c:\task\                          ← YOU ARE HERE (Root Directory)
│
├── .env                          ← CREATE THE .env FILE HERE (Same level as package.json)
├── index.html
├── package.json                  ← Same level as .env
├── postcss.config.js
├── tailwind.config.js
├── vite.config.js
├── README.md
│
└── src\                          ← NOT HERE (Inside src folder)
    ├── App.jsx
    ├── main.jsx
    ├── index.css
    │
    └── components\
        ├── Layout.jsx
        ├── Translator.jsx
        └── RandomStringGenerator.jsx
```

## Step-by-Step Instructions

### Location:
The `.env` file should be created in the **ROOT DIRECTORY** of your project, which is:
```
c:\task\.env
```

### Why here?
The `.env` file must be at the same level as:
- `package.json`
- `vite.config.js`
- `index.html`

This is because Vite (our build tool) looks for environment variables in the root directory.

## How to Create the .env File

### Method 1: Using Windows Explorer
1. Open Windows Explorer
2. Navigate to: `c:\task\`
3. Right-click in the folder
4. Select "New" → "Text Document"
5. Rename it to exactly: `.env` (including the dot at the start)
   - Windows might warn you about changing the extension, click "Yes"
6. Right-click the `.env` file → "Edit" or "Open with Notepad"
7. Add this content:
   ```
   VITE_RAPIDAPI_KEY=your_rapidapi_key_here
   ```
8. Save and close

### Method 2: Using Command Prompt / PowerShell
1. Open Command Prompt or PowerShell
2. Navigate to the project:
   ```powershell
   cd c:\task
   ```
3. Create the file:
   ```powershell
   echo VITE_RAPIDAPI_KEY=your_rapidapi_key_here > .env
   ```
4. Or use Notepad:
   ```powershell
   notepad .env
   ```
   Then paste the content and save.

### Method 3: Using VS Code / Your Editor
1. In VS Code, right-click in the left sidebar on `c:\task\`
2. Select "New File"
3. Name it: `.env`
4. Add the content:
   ```
   VITE_RAPIDAPI_KEY=your_rapidapi_key_here
   ```
5. Save (Ctrl+S)

## Important Notes

✅ **Correct Location**: `c:\task\.env` (same folder as package.json)  
❌ **Wrong Location**: `c:\task\src\.env` (don't put it inside src folder)

✅ **File name**: `.env` (with the dot at the start)  
❌ **File name**: `env.txt` or `.env.txt` (no extension)

## Content of .env File

Once created, your `.env` file should contain:
```
VITE_RAPIDAPI_KEY=your_rapidapi_key_here
```

Replace `your_rapidapi_key_here` with your actual RapidAPI key from:
https://rapidapi.com/googlecloud/api/google-translate1

## Verify It's Created

After creating, your folder structure should show:
```
c:\task\
  ├── .env          ← This file should now exist here
  ├── package.json
  ├── index.html
  └── src\
      └── ...
```


