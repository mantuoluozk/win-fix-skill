#Requires -Version 5.1
<#
.SYNOPSIS
    Diagnose Windows environment for AI coding agents
.DESCRIPTION
    Checks common issues and suggests fixes for Claude Code, MiMo Code, Open Code
#>

Write-Host "=== Windows Dev Environment Diagnosis ===" -ForegroundColor Cyan
Write-Host ""

# Check OS version
Write-Host "[1/8] Operating System" -ForegroundColor Yellow
$os = Get-CimInstance Win32_OperatingSystem
Write-Host "  Version: $($os.Caption) $($os.Version)"
Write-Host "  Build: $($os.BuildNumber)"

# Check PowerShell version
Write-Host "`n[2/8] PowerShell" -ForegroundColor Yellow
Write-Host "  Version: $($PSVersionTable.PSVersion)"
Write-Host "  Edition: $($PSVersionTable.PSEdition)"

# Check encoding
Write-Host "`n[3/8] Encoding" -ForegroundColor Yellow
$encoding = [Console]::OutputEncoding.EncodingName
Write-Host "  Output Encoding: $encoding"
if ($encoding -ne "Unicode (UTF-8)") {
    Write-Host "  [WARN] Recommend setting UTF-8: [Console]::OutputEncoding = [System.Text.Encoding]::UTF8" -ForegroundColor Red
}

# Check Git
Write-Host "`n[4/8] Git" -ForegroundColor Yellow
$git = Get-Command git -ErrorAction SilentlyContinue
if ($git) {
    Write-Host "  Path: $($git.Source)"
    Write-Host "  Version: $(git --version)"
} else {
    Write-Host "  [ERROR] Git not found. Install: winget install Git.Git" -ForegroundColor Red
}

# Check Node.js
Write-Host "`n[5/8] Node.js" -ForegroundColor Yellow
$node = Get-Command node -ErrorAction SilentlyContinue
if ($node) {
    Write-Host "  Path: $($node.Source)"
    Write-Host "  Version: $(node --version)"
    $npm = Get-Command npm -ErrorAction SilentlyContinue
    if ($npm) { Write-Host "  npm: $(npm --version)" }
} else {
    Write-Host "  [WARN] Node.js not found. Install: winget install OpenJS.NodeJS" -ForegroundColor Yellow
}

# Check for Unix tools
Write-Host "`n[6/8] Unix Tools (Git Bash)" -ForegroundColor Yellow
$gitBash = "C:\Program Files\Git\bin\bash.exe"
if (Test-Path $gitBash) {
    Write-Host "  Git Bash: Found at $gitBash"
    $env:PATH = "C:\Program Files\Git\bin;$env:PATH"
} else {
    Write-Host "  [WARN] Git Bash not found. Some Unix commands may not work." -ForegroundColor Yellow
}

# Check common Unix tools
$tools = @("grep", "find", "sed", "awk", "curl", "wget")
foreach ($tool in $tools) {
    $cmd = Get-Command $tool -ErrorAction SilentlyContinue
    if ($cmd) {
        Write-Host "  $tool : $($cmd.Source)" -ForegroundColor Green
    } else {
        Write-Host "  $tool : Not found" -ForegroundColor Gray
    }
}

# Check long paths
Write-Host "`n[7/8] Long Path Support" -ForegroundColor Yellow
$longPaths = Get-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem" -Name "LongPathsEnabled" -ErrorAction SilentlyContinue
if ($longPaths -and $longPaths.LongPathsEnabled -eq 1) {
    Write-Host "  Long paths: Enabled" -ForegroundColor Green
} else {
    Write-Host "  [WARN] Long paths not enabled. Run as Admin:" -ForegroundColor Yellow
    Write-Host "    New-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem' -Name 'LongPathsEnabled' -Value 1 -PropertyType DWORD -Force" -ForegroundColor Gray
}

# Check Developer Mode (for symlinks)
Write-Host "`n[8/8] Developer Mode (Symlinks)" -ForegroundColor Yellow
$devMode = Get-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock" -Name "AllowDevelopmentWithoutDevLicense" -ErrorAction SilentlyContinue
if ($devMode -and $devMode.AllowDevelopmentWithoutDevLicense -eq 1) {
    Write-Host "  Developer Mode: Enabled" -ForegroundColor Green
} else {
    Write-Host "  [INFO] Developer Mode not enabled. Symlinks may require elevated privileges." -ForegroundColor Yellow
    Write-Host "    Enable: Settings > Update & Security > For developers > Developer Mode" -ForegroundColor Gray
}

# Summary
Write-Host "`n=== Summary ===" -ForegroundColor Cyan
Write-Host "Run this script periodically to ensure your environment is optimized."
Write-Host "For agent-specific fixes, see the SKILL.md file."
