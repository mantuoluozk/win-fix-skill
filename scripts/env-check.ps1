#Requires -Version 5.1
<#
.SYNOPSIS
    Quick environment check for AI coding agents
.DESCRIPTION
    Verifies essential tools and settings are configured
#>

param(
    [switch]$Fix
)

$errors = @()
warnings = @()

# Check PATH contains common tools
Write-Host "Checking PATH configuration..." -ForegroundColor Cyan

$requiredPaths = @(
    "C:\Program Files\Git\bin",
    "C:\Program Files\nodejs",
    "$env:APPDATA\npm",
    "$env:USERPROFILE\.cargo\bin"
)

foreach ($path in $requiredPaths) {
    if ($env:PATH -like "*$path*") {
        Write-Host "  [OK] $path in PATH" -ForegroundColor Green
    } else {
        Write-Host "  [WARN] $path not in PATH" -ForegroundColor Yellow
        $warnings += $path
    }
}

# Check encoding
Write-Host "`nChecking encoding..." -ForegroundColor Cyan
$currentEncoding = [Console]::OutputEncoding.CodePage
if ($currentEncoding -eq 65001) {
    Write-Host "  [OK] UTF-8 encoding (65001)" -ForegroundColor Green
} else {
    Write-Host "  [WARN] Current encoding: $currentEncoding (recommend 65001/UTF-8)" -ForegroundColor Yellow
    if ($Fix) {
        [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
        $OutputEncoding = [System.Text.Encoding]::UTF8
        Write-Host "  [FIXED] Set to UTF-8 for this session" -ForegroundColor Green
    }
}

# Check Git configuration
Write-Host "`nChecking Git configuration..." -ForegroundColor Cyan
$gitConfig = @("user.name", "user.email")
foreach ($config in $gitConfig) {
    $value = git config --global $config 2>$null
    if ($value) {
        Write-Host "  [OK] $config = $value" -ForegroundColor Green
    } else {
        Write-Host "  [WARN] $config not set" -ForegroundColor Yellow
    }
}

# Check for common AI agent tools
Write-Host "`nChecking AI agent tools..." -ForegroundColor Cyan
$agentTools = @(
    @{Name="Claude Code"; Command="claude"},
    @{Name="MiMo Code"; Command="mimo"},
    @{Name="Open Code"; Command="opencode"},
    @{Name="Bun"; Command="bun"},
    @{Name="Deno"; Command="deno"}
)

foreach ($tool in $agentTools) {
    $cmd = Get-Command $tool.Command -ErrorAction SilentlyContinue
    if ($cmd) {
        Write-Host "  [OK] $($tool.Name) found" -ForegroundColor Green
    } else {
        Write-Host "  [INFO] $($tool.Name) not found (optional)" -ForegroundColor Gray
    }
}

# Check PowerShell profile
Write-Host "`nChecking PowerShell profile..." -ForegroundColor Cyan
if (Test-Path $PROFILE) {
    Write-Host "  [OK] Profile exists: $PROFILE" -ForegroundColor Green
} else {
    Write-Host "  [INFO] No PowerShell profile (optional)" -ForegroundColor Gray
}

# Summary
Write-Host "`n=== Check Complete ===" -ForegroundColor Cyan
if ($errors.Count -eq 0 -and $warnings.Count -eq 0) {
    Write-Host "All checks passed!" -ForegroundColor Green
} else {
    if ($errors.Count -gt 0) {
        Write-Host "Errors: $($errors.Count)" -ForegroundColor Red
    }
    if ($warnings.Count -gt 0) {
        Write-Host "Warnings: $($warnings.Count)" -ForegroundColor Yellow
    }
    Write-Host "`nRun with -Fix to attempt automatic fixes" -ForegroundColor Gray
}
