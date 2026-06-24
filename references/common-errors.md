# Common Windows Errors for AI Coding Agents

## "command not found" Errors

### grep, find, sed, awk not found
**Cause**: Unix tools not installed on Windows
**Solution**:
```powershell
# Option 1: Install Git for Windows (includes Git Bash with Unix tools)
winget install Git.Git

# Option 2: Install GnuWin32 tools
winget install GnuWin32.Grep
winget install GnuWin32.Find

# Option 3: Use PowerShell equivalents
# grep -> Select-String
# find -> Get-ChildItem -Recurse
# sed -> (Get-Content) -replace
# awk -> ForEach-Object with -split
```

### node, npm, npx not found
**Cause**: Node.js not installed or not in PATH
**Solution**:
```powershell
# Install Node.js
winget install OpenJS.NodeJS

# Or add to PATH manually
$env:PATH = "C:\Program Files\nodejs;$env:PATH"
```

## Path-Related Errors

### "The system cannot find the path specified"
**Cause**: Path uses wrong separators or contains invalid characters
**Solution**:
```powershell
# Convert forward slashes to backslashes on Windows
$path = $path -replace '/', '\'

# Or use Join-Path for cross-platform compatibility
$path = Join-Path "C:\folder" "subfolder"

# Check path exists
Test-Path $path
```

### "Path too long" or ERROR_FILE_EXISTS
**Cause**: Windows 260 character path limit
**Solution**:
```powershell
# Enable long paths (requires admin)
New-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem" `
  -Name "LongPathsEnabled" -Value 1 -PropertyType DWORD -Force

# Or use \\?\ prefix for long paths
$longPath = "\\?\C:\very\long\path\that\exceeds\260\characters"
```

## Permission Errors

### "Access is denied"
**Cause**: Insufficient permissions for file/directory
**Solution**:
```powershell
# Check current permissions
icacls "C:\path\to\file"

# Grant full control to current user
icacls "C:\path\to\file" /grant "${env:USERNAME}:(OI)(CI)F"

# Take ownership (run as admin)
takeown /F "C:\path\to\file"
icacls "C:\path\to\file" /grant "${env:USERNAME}:(OI)(CI)F"
```

### "The process cannot access the file because it is being used"
**Cause**: File locked by another process
**Solution**:
```powershell
# Find process using file
Get-Process | Where-Object { $_.Modules.FileName -like "*file*" }

# Or use handle.exe from Sysinternals
handle.exe "filename"

# Force close (use with caution)
Stop-Process -Name "processname" -Force
```

## Encoding Errors

### Chinese characters display as garbled text
**Cause**: Console encoding not set to UTF-8
**Solution**:
```powershell
# Set UTF-8 for current session
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8
chcp 65001

# Add to PowerShell profile for permanent fix
Add-Content -Path $PROFILE -Value '[Console]::OutputEncoding = [System.Text.Encoding]::UTF8'
```

### "Incorrect function" when reading files
**Cause**: BOM (Byte Order Mark) or encoding mismatch
**Solution**:
```powershell
# Read with explicit encoding
Get-Content -Path "file.txt" -Encoding UTF8

# Write without BOM
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText("file.txt", $content, $utf8NoBom)
```

## Git Errors

### "fatal:LF would be replaced by CRLF"
**Cause**: Line ending conversion enabled
**Solution**:
```powershell
# Disable automatic CRLF conversion
git config --global core.autocrlf false

# Or set per-repo
git config core.autocrlf false
```

### "Permission denied (publickey)"
**Cause**: SSH key not configured or not in ssh-agent
**Solution**:
```powershell
# Start ssh-agent
Start-Service ssh-agent

# Add key
ssh-add ~/.ssh/id_rsa

# Or use Git Credential Manager
winget install Git.Git
git config --global credential.helper manager
```

## Symlink Errors

### "Operation did not complete successfully because the file contains a virus"
**Cause**: Windows Defender blocking symlink creation
**Solution**:
```powershell
# Add exclusion for development folder
Add-MpPreference -ExclusionPath "C:\Projects"

# Or disable real-time monitoring (not recommended)
Set-MpPreference -DisableRealtimeMonitoring $true
```

### "You do not have sufficient privileges to perform this operation"
**Cause**: Developer Mode not enabled
**Solution**:
1. Open Settings > Update & Security > For developers
2. Enable Developer Mode
3. Restart terminal

## Network Errors

### "curl: (35) SSL connect error"
**Cause**: SSL/TLS configuration issue
**Solution**:
```powershell
# Use curl.exe instead of PowerShell alias
curl.exe https://example.com

# Or configure Git to use WinHTTP
git config --global http.sslBackend winhttp
```

### "Unable to connect to the remote server"
**Cause**: Proxy or firewall blocking
**Solution**:
```powershell
# Check proxy settings
netsh winhttp show proxy

# Configure proxy
netsh winhttp set proxy proxy-server="http://proxy:8080"

# Or use environment variables
$env:HTTP_PROXY = "http://proxy:8080"
$env:HTTPS_PROXY = "http://proxy:8080"
```

## Performance Issues

### Slow file operations
**Cause**: Antivirus scanning development files
**Solution**:
```powershell
# Add exclusions for common development folders
Add-MpPreference -ExclusionPath "C:\Projects"
Add-MpPreference -ExclusionPath "$env:USERPROFILE\.npm"
Add-MpPreference -ExclusionPath "$env:USERPROFILE\.cargo"
Add-MpPreference -ExclusionPath "$env:APPDATA\npm"
```

### High memory usage with Node.js
**Cause**: Node.js heap size limit
**Solution**:
```powershell
# Increase heap size
$env:NODE_OPTIONS = "--max-old-space-size=8192"

# Or set permanently
[System.Environment]::SetEnvironmentVariable("NODE_OPTIONS", "--max-old-space-size=8192", "User")
```
