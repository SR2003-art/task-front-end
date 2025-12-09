# Fix npm in PowerShell permanently
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Fixing npm for PowerShell" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$nodePath = "C:\Program Files\nodejs"
$currentUserPath = [Environment]::GetEnvironmentVariable("Path", "User")
$machinePath = [Environment]::GetEnvironmentVariable("Path", "Machine")

# Add to current session PATH
$env:Path += ";$nodePath"

# Add to User PATH permanently if not already there
if ($currentUserPath -notlike "*$nodePath*") {
    Write-Host "Adding Node.js to PATH permanently..." -ForegroundColor Yellow
    try {
        $newPath = $currentUserPath
        if ($newPath -and !$newPath.EndsWith(';')) {
            $newPath += ";"
        }
        $newPath += $nodePath
        [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
        Write-Host "✅ Node.js added to User PATH!" -ForegroundColor Green
    } catch {
        Write-Host "⚠️  Could not update User PATH: $_" -ForegroundColor Yellow
    }
} else {
    Write-Host "✅ Node.js already in User PATH" -ForegroundColor Green
}

# Test npm
Write-Host ""
Write-Host "Testing npm..." -ForegroundColor Yellow
try {
    $npmVersion = & "$nodePath\npm.cmd" --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ npm is working! Version: $npmVersion" -ForegroundColor Green
        
        # Try to create an alias for this session
        Set-Alias -Name npm -Value "$nodePath\npm.cmd" -Scope Global -Force -ErrorAction SilentlyContinue
        
        # Test the alias
        $testNpm = npm --version 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ npm command now works directly!" -ForegroundColor Green
        } else {
            Write-Host "⚠️  Use: & `"$nodePath\npm.cmd`" [command]" -ForegroundColor Yellow
        }
    }
} catch {
    Write-Host "❌ Error testing npm: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Installation Instructions" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "To install dependencies, run:" -ForegroundColor Yellow
Write-Host "  & `"C:\Program Files\nodejs\npm.cmd`" install" -ForegroundColor White
Write-Host ""
Write-Host "OR use the batch file (works better):" -ForegroundColor Yellow
Write-Host "  .\FIX_NPM_AND_RUN.bat" -ForegroundColor White
Write-Host ""
Write-Host "After installing, to run the app:" -ForegroundColor Yellow
Write-Host "  & `"C:\Program Files\nodejs\npm.cmd`" run dev" -ForegroundColor White
Write-Host ""
Write-Host "IMPORTANT: Close and reopen PowerShell for PATH to update fully!" -ForegroundColor Cyan
Write-Host ""

