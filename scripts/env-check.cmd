@echo off
REM Windows Dev Experience - Quick Environment Check
REM This is a CMD alternative for env-check.ps1

echo === Quick Environment Check ===
echo.

REM Check PowerShell execution policy
echo [1/5] PowerShell Execution Policy
powershell -Command "Get-ExecutionPolicy" 2>nul
if %errorlevel% neq 0 (
    echo   [ERROR] Cannot run PowerShell scripts
    echo   [FIX] Run as admin: Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
) else (
    echo   PowerShell scripts: OK
)
echo.

REM Check Git
echo [2/5] Git
where git >nul 2>&1
if %errorlevel% equ 0 (
    echo   [OK] Git found
    git config --global user.name >nul 2>&1
    if %errorlevel% equ 0 (
        echo   [OK] Git user.name configured
    ) else (
        echo   [WARN] Git user.name not set
    )
) else (
    echo   [ERROR] Git not found
)
echo.

REM Check Node.js
echo [3/5] Node.js
where node >nul 2>&1
if %errorlevel% equ 0 (
    echo   [OK] Node.js found
) else (
    echo   [INFO] Node.js not found (optional)
)
echo.

REM Check encoding
echo [4/5] Encoding
chcp | findstr "65001" >nul
if %errorlevel% equ 0 (
    echo   [OK] UTF-8 encoding active
) else (
    echo   [WARN] Current encoding may cause issues
    echo   [FIX] Run: chcp 65001
)
echo.

REM Check common AI agent tools
echo [5/5] AI Agent Tools
where claude >nul 2>&1
if %errorlevel% equ 0 (
    echo   [OK] Claude Code found
) else (
    echo   [INFO] Claude Code not found (optional)
)

where mimo >nul 2>&1
if %errorlevel% equ 0 (
    echo   [OK] MiMo Code found
) else (
    echo   [INFO] MiMo Code not found (optional)
)

where opencode >nul 2>&1
if %errorlevel% equ 0 (
    echo   [OK] Open Code found
) else (
    echo   [INFO] Open Code not found (optional)
)
echo.

echo === Check Complete ===
echo For PowerShell scripts, ensure execution policy allows them.
