# PowerShell Cheatsheet for AI Coding Agents

## File Operations

### List Files
```powershell
# Basic listing
Get-ChildItem

# Recursive listing
Get-ChildItem -Recurse

# Filter by extension
Get-ChildItem -Filter "*.ts"

# Show hidden files
Get-ChildItem -Force

# List directories only
Get-ChildItem -Directory

# List files only
Get-ChildItem -File

# Sort by date
Get-ChildItem | Sort-Object LastWriteTime

# Show full paths
Get-ChildItem | Select-Object FullName
```

### Read Files
```powershell
# Read entire file
Get-Content "file.txt"

# Read with line numbers
Get-Content "file.txt" | ForEach-Object { "$($_.LineNumber): $($_.Line)" }

# Read first N lines
Get-Content "file.txt" -First 10

# Read last N lines
Get-Content "file.txt" -Last 10

# Read as single string
(Get-Content "file.txt") -join "`n"

# Read with encoding
Get-Content "file.txt" -Encoding UTF8
```

### Write Files
```powershell
# Write content
Set-Content "file.txt" "content"

# Append content
Add-Content "file.txt" "new line"

# Write with encoding
Set-Content "file.txt" "content" -Encoding UTF8

# Write without BOM
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText("file.txt", "content", $utf8NoBom)
```

### Copy/Move/Delete
```powershell
# Copy file
Copy-Item "source.txt" "dest.txt"

# Copy directory recursively
Copy-Item "source" "dest" -Recurse

# Move file
Move-Item "source.txt" "dest.txt"

# Rename file
Rename-Item "old.txt" "new.txt"

# Delete file
Remove-Item "file.txt"

# Delete directory recursively
Remove-Item "directory" -Recurse -Force

# Delete with confirmation
Remove-Item "file.txt" -Confirm
```

## Search Operations

### Find Files
```powershell
# Find by name
Get-ChildItem -Recurse -Filter "*.ts"

# Find by pattern
Get-ChildItem -Recurse -Path "src" -Filter "component*.tsx"

# Find by path
Get-ChildItem -Recurse -Path "src/components"

# Find and list names only
Get-ChildItem -Recurse -Filter "*.ts" -Name

# Find large files
Get-ChildItem -Recurse | Where-Object { $_.Length -gt 1MB }
```

### Search File Contents
```powershell
# Simple search
Select-String -Path "*.ts" -Pattern "function"

# Search recursively
Get-ChildItem -Recurse -Filter "*.ts" | Select-String -Pattern "function"

# Case insensitive
Select-String -Path "*.ts" -Pattern "function" -CaseSensitive:$false

# Multiple patterns
Select-String -Path "*.ts" -Pattern "function|class|interface"

# Show line numbers
Select-String -Path "*.ts" -Pattern "function" -SimpleMatch

# Context lines
Select-String -Path "*.ts" -Pattern "function" -Context 2,2

# Exclude matches
Select-String -Path "*.ts" -Pattern "function" | Where-Object { $_.LineNumber -ne 1 }
```

## String Operations

### Basic String Operations
```powershell
# String interpolation
$name = "World"
"Hello, $name!"
"Hello, ${name}!"

# String methods
$string = "Hello World"
$string.ToLower()
$string.ToUpper()
$string.Trim()
$string.Replace("World", "PowerShell")
$string.Split(" ")
$string.Contains("Hello")
$string.StartsWith("Hello")
$string.EndsWith("World")
$string.Substring(0, 5)
$string.IndexOf("World")
$string.Length
```

### Regex Operations
```powershell
# Match
"Hello World" -match "Hello"
"Hello World" -match "(\w+) (\w+)"

# Replace
"Hello World" -replace "World", "PowerShell"
"Hello World" -replace "(\w+)", "`$1!"

# Extract
"Hello World" | Select-String -Pattern "(\w+) (\w+)" | ForEach-Object { $_.Matches[0].Groups[1].Value }
```

## Object Operations

### Select and Filter
```powershell
# Select properties
Get-ChildItem | Select-Object Name, Length, LastWriteTime

# Filter objects
Get-ChildItem | Where-Object { $_.Length -gt 1MB }

# Sort objects
Get-ChildItem | Sort-Object Length -Descending

# Group objects
Get-ChildItem | Group-Object Extension

# Unique values
Get-ChildItem | Select-Object -ExpandProperty Extension -Unique
```

### Transform Objects
```powershell
# ForEach
Get-ChildItem | ForEach-Object { $_.Name.ToUpper() }

# Pipe
Get-ChildItem | Where-Object { $_.Length -gt 1MB } | Sort-Object Length

# Measure
Get-ChildItem | Measure-Object -Property Length -Sum -Average -Maximum -Minimum

# Output as CSV
Get-ChildItem | Export-Csv "files.csv"

# Output as JSON
Get-ChildItem | ConvertTo-Json

# Convert from JSON
'{"name":"test"}' | ConvertFrom-Json
```

## Process Operations

### Find and Manage Processes
```powershell
# List processes
Get-Process

# Find process
Get-Process -Name "node"

# Find by ID
Get-Process -Id 1234

# Kill process
Stop-Process -Name "node" -Force

# Kill by ID
Stop-Process -Id 1234 -Force

# Start process
Start-Process "notepad.exe"

# Start with arguments
Start-Process "node" -ArgumentList "script.js"
```

## Service Operations

### Manage Services
```powershell
# List services
Get-Service

# Find service
Get-Service -Name "wuauserv"

# Start service
Start-Service -Name "wuauserv"

# Stop service
Stop-Service -Name "wuauserv"

# Restart service
Restart-Service -Name "wuauserv"

# Check service status
Get-Service -Name "wuauserv" | Select-Object Status
```

## Network Operations

### HTTP Requests
```powershell
# GET request
Invoke-WebRequest -Uri "https://api.example.com/data"

# GET with headers
Invoke-WebRequest -Uri "https://api.example.com/data" -Headers @{"Authorization"="Bearer token"}

# POST request
Invoke-WebRequest -Uri "https://api.example.com/data" -Method POST -Body '{"key":"value"}' -ContentType "application/json"

# Download file
Invoke-WebRequest -Uri "https://example.com/file.zip" -OutFile "file.zip"

# Upload file
Invoke-WebRequest -Uri "https://example.com/upload" -Method POST -InFile "file.txt"
```

### DNS and Connectivity
```powershell
# Test connection
Test-Connection -ComputerName "google.com"

# Test port
Test-NetConnection -ComputerName "google.com" -Port 443

# DNS lookup
Resolve-DnsName "google.com"

# IP configuration
Get-NetIPAddress
Get-NetAdapter
```

## Environment Variables

### Read and Set
```powershell
# Read environment variable
$env:PATH
$env:USERPROFILE

# Set for current session
$env:MY_VAR = "value"

# Set permanently (User)
[System.Environment]::SetEnvironmentVariable("MY_VAR", "value", "User")

# Set permanently (Machine - requires admin)
[System.Environment]::SetEnvironmentVariable("MY_VAR", "value", "Machine")

# List all environment variables
Get-ChildItem Env:

# Check if variable exists
[Environment]::GetEnvironmentVariable("MY_VAR", "User")
```

## Git Operations

### Common Git Commands
```powershell
# Status
git status

# Add files
git add .
git add file.txt

# Commit
git commit -m "message"

# Push
git push origin main

# Pull
git pull origin main

# Branch
git branch
git branch new-branch
git checkout new-branch

# Stash
git stash
git stash pop

# Log
git log --oneline -10

# Diff
git diff
git diff --staged
```

## Useful Aliases

### Common Aliases
```powershell
# File operations
ls -> Get-ChildItem
cd -> Set-Location
pwd -> Get-Location
cat -> Get-Content
echo -> Write-Output
mkdir -> New-Item -ItemType Directory
rm -> Remove-Item
cp -> Copy-Item
mv -> Move-Item

# Process
ps -> Get-Process
kill -> Stop-Process

# Network
curl -> Invoke-WebRequest
wget -> Invoke-WebRequest

# Help
man -> Get-Help
help -> Get-Help
```

## Tips and Tricks

### Profile Customization
```powershell
# Open profile
notepad $PROFILE

# Add to profile
Add-Content -Path $PROFILE -Value 'function prompt { "PS> " }'

# Reload profile
. $PROFILE
```

### Aliases Customization
```powershell
# Create alias
Set-Alias -Name ll -Value Get-ChildItem

# Remove alias
Remove-Alias -Name ll

# List aliases
Get-Alias
```

### Tab Completion
```powershell
# Enable Predictive IntelliSense (PowerShell 7.2+)
Install-Module PSReadLine -Force
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -EditMode Windows
```
