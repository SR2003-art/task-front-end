# PowerShell script to install Node.js and run the React app
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "React App - Complete Installation" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

Write-Host "Step 1: Checking Node.js installation..." -ForegroundColor Yellow
$nodePath = Get-Command node -ErrorAction SilentlyContinue

if ($nodePath) {
    Write-Host "✅ Node.js is already installed!" -ForegroundColor Green
    node --version
    npm --version
} else {
    Write-Host "❌ Node.js is not installed." -ForegroundColor Red
    Write-Host ""
    Write-Host "Attempting to install Node.js using winget..." -ForegroundColor Yellow
    
    if (-not $isAdmin) {
        Write-Host "⚠️  Admin rights may be required. Trying installation..." -ForegroundColor Yellow
    }
    
    try {
        # Try to install Node.js LTS using winget
        Write-Host "Installing Node.js LTS version..." -ForegroundColor Yellow
        $installResult = winget install OpenJS.NodeJS.LTS --silent --accept-package-agreements --accept-source-agreements 2>&1
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ Node.js installed successfully!" -ForegroundColor Green
            
            # Refresh PATH environment variable
            $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
            
            # Wait a moment for PATH to update
            Start-Sleep -Seconds 2
            
            # Check if node is now available
            $nodeCheck = Get-Command node -ErrorAction SilentlyContinue
            if ($nodeCheck) {
                Write-Host "✅ Node.js is now available!" -ForegroundColor Green
                node --version
                npm --version
            } else {
                Write-Host "⚠️  Node.js installed but not in PATH yet." -ForegroundColor Yellow
                Write-Host "Please restart your terminal and run this script again." -ForegroundColor Yellow
                Write-Host "Or manually add Node.js to your PATH." -ForegroundColor Yellow
                exit
            }
        } else {
            Write-Host "❌ Installation failed. Please install Node.js manually." -ForegroundColor Red
            Write-Host "Download from: https://nodejs.org/" -ForegroundColor Yellow
            exit
        }
    } catch {
        Write-Host "❌ Could not install Node.js automatically." -ForegroundColor Red
        Write-Host "Error: $_" -ForegroundColor Red
        Write-Host ""
        Write-Host "Please install Node.js manually:" -ForegroundColor Yellow
        Write-Host "1. Go to: https://nodejs.org/" -ForegroundColor Yellow
        Write-Host "2. Download and install the LTS version" -ForegroundColor Yellow
        Write-Host "3. Restart your terminal" -ForegroundColor Yellow
        Write-Host "4. Run this script again" -ForegroundColor Yellow
        exit
    }
}

Write-Host ""
Write-Host "Step 2: Installing npm dependencies..." -ForegroundColor Yellow
Write-Host "This may take 2-5 minutes..." -ForegroundColor Yellow
Write-Host ""

# Navigate to project directory
Set-Location $PSScriptRoot

# Install dependencies
npm install

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Failed to install dependencies!" -ForegroundColor Red
    Write-Host "Try running: npm install" -ForegroundColor Yellow
    exit
}

Write-Host ""
Write-Host "✅ Dependencies installed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Step 3: Starting development server..." -ForegroundColor Yellow
Write-Host "The app will be available at: http://localhost:5173" -ForegroundColor Cyan
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host ""

# Start the development server
npm run dev

