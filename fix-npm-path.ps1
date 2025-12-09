# Fix npm PATH issue permanently
Write-Host "Fixing npm PATH..." -ForegroundColor Yellow

# Add Node.js to system PATH permanently
$nodePath = "C:\Program Files\nodejs"
$currentPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
$userPath = [Environment]::GetEnvironmentVariable("Path", "User")

# Check if already in PATH
if ($currentPath -notlike "*$nodePath*" -and $userPath -notlike "*$nodePath*") {
    Write-Host "Adding Node.js to PATH..." -ForegroundColor Yellow
    try {
        [Environment]::SetEnvironmentVariable("Path", $userPath + ";$nodePath", "User")
        Write-Host "✅ Node.js added to PATH!" -ForegroundColor Green
    } catch {
        Write-Host "⚠️  Could not update PATH automatically." -ForegroundColor Yellow
        Write-Host "Please restart your terminal after running this script." -ForegroundColor Yellow
    }
} else {
    Write-Host "✅ Node.js is already in PATH!" -ForegroundColor Green
}

# Add to current session
$env:Path += ";$nodePath"

# Test npm
Write-Host ""
Write-Host "Testing npm..." -ForegroundColor Yellow
& "$nodePath\npm.cmd" --version
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ npm is working!" -ForegroundColor Green
    Write-Host ""
    Write-Host "You can now use 'npm' commands directly." -ForegroundColor Cyan
    Write-Host ""
    Write-Host "To install dependencies, run:" -ForegroundColor Yellow
    Write-Host "  npm install" -ForegroundColor White
    Write-Host ""
    Write-Host "To run the app, run:" -ForegroundColor Yellow
    Write-Host "  npm run dev" -ForegroundColor White
} else {
    Write-Host "❌ npm still not working. Please restart your terminal." -ForegroundColor Red
}

