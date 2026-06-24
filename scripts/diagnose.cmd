@echo off
REM Windows Dev Experience - Environment Diagnosis
REM This is a CMD alternative for diagnose.ps1

echo === Windows Dev Environment Diagnosis ===
echo.

REM Check OS version
echo [1/8] Operating System
ver
echo.

REM Check PowerShell availability
echo [2/8] PowerShell Availability
where powershell >nul 2>&1
if %errorlevel% equ 0 (
    echo   PowerShell: Found
    powershell -Command "$PSVersionTable.PSVersion"
) else (
    echo   PowerShell: NOT FOUND
    echo   [WARN] PowerShell not available, some features may not work
)
echo.

REM Check Git
echo [3/8] Git
where git >nul 2>&1
if %errorlevel% equ 0 (
    echo   Git: Found
    git --version
) else (
    echo   Git: NOT FOUND
    echo   [ERROR] Install Git: winget install Git.Git
)
echo.

REM Check Node.js
echo [4/8] Node.js
where node >nul 2>&1
if %errorlevel% equ 0 (
    echo   Node.js: Found
    node --version
    where npm >nul 2>&1
    if %errorlevel% equ 0 (
        echo   npm: Found
        call npm --version
    )
) else (
    echo   Node.js: NOT FOUND
    echo   [WARN] Install Node.js: winget install OpenJS.NodeJS
)
echo.

REM Check for common Unix tools
echo [5/8] Unix Tools
where grep >nul 2>&1
if %errorlevel% equ 0 (
    echo   grep: Found
) else (
    echo   grep: NOT FOUND
)

where find >nul 2>&1
if %errorlevel% equ 0 (
    echo   find: Found
) else (
    echo   find: NOT FOUND
)

where sed >nul 2>&1
if %errorlevel% equ 0 (
    echo   sed: Found
) else (
    echo   sed: NOT FOUND
)

where curl >nul 2>&1
if %errorlevel% equ 0 (
    echo   curl: Found
) else (
    echo   curl: NOT FOUND
)
echo.

REM Check PATH
echo [6/8] PATH Configuration
echo   %PATH% | findstr /i "git" >nul
if %errorlevel% equ 0 (
    echo   Git in PATH: Yes
) else (
    echo   Git in PATH: No
)

echo   %PATH% | findstr /i "nodejs" >nul
if %errorlevel% equ 0 (
    echo   Node.js in PATH: Yes
) else (
    echo   Node.js in PATH: No
)
echo.

REM Check long path support
echo [7/8] Long Path Support
reg query "HKLM\SYSTEM\CurrentControlSet\Control\FileSystem" /v LongPathsEnabled 2>nul | findstr /i "0x1" >nul
if %errorlevel% equ 0 (
    echo   Long paths: Enabled
) else (
    echo   Long paths: NOT Enabled
    echo   [INFO] Enable with admin: reg add "HKLM\SYSTEM\CurrentControlSet\Control\FileSystem" /v LongPathsEnabled /t REG_DWORD /d 1 /f
)
echo.

REM Check Developer Mode
echo [8/8] Developer Mode
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock" /v AllowDevelopmentWithoutDevLicense 2>nul | findstr /i "0x1" >nul
if %errorlevel% equ 0 (
    echo   Developer Mode: Enabled
) else (
    echo   Developer Mode: NOT Enabled
    echo   [INFO] Enable: Settings ^> Update ^& Security ^> For developers ^> Developer Mode
)
echo.

echo === Summary ===
echo Run this script periodically to ensure your environment is optimized.
echo For PowerShell scripts, ensure execution policy allows running them:
echo   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
