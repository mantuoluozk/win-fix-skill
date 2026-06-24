---
name: windows-dev-experience
description: >
  Automatically handle Windows platform issues for AI coding agents. Triggers when:
  - Shell commands fail on Windows (grep, find, sed, awk, etc.)
  - Path errors (backslash issues, long paths >260 chars)
  - Encoding problems (Chinese garbled, UTF-8 issues)
  - Permission denied errors
  - PowerShell/cmd compatibility issues
  - Any Windows-specific error not found on Mac/Linux
  - "command not found" on Windows
  - CRLF/LF line ending problems
---

# Windows Dev Experience - Auto-Handle

**This skill auto-triggers on Windows errors. No manual setup needed.**

## Auto-Detection

When ANY command fails, first check if it's Windows-specific:

```
1. Is this a Unix command? (grep, find, sed, awk, curl, wget, chmod, etc.)
2. Is the error path-related? (backslash, forward slash, long path)
3. Is the error encoding-related? (Chinese characters, garbled output)
4. Is the error permission-related? (access denied, chmod)
```

If YES to any → Apply Windows fix below.

## Auto-Fix: Unix Commands

When Unix command fails, use PowerShell equivalent:

```powershell
# Instead of: grep "pattern" file
Select-String -Path "file" -Pattern "pattern"

# Instead of: find . -name "*.ts"
Get-ChildItem -Recurse -Filter "*.ts"

# Instead of: sed 's/old/new/g' file
(Get-Content "file") -replace "old", "new" | Set-Content "file"

# Instead of: cat file
Get-Content "file"

# Instead of: head -n 10 file
Get-Content "file" -First 10

# Instead of: tail -n 10 file
Get-Content "file" -Last 10

# Instead of: wc -l file
(Get-Content "file").Count

# Instead of: sort file | uniq
Get-Content "file" | Sort-Object -Unique

# Instead of: curl https://example.com
Invoke-WebRequest -Uri "https://example.com"

# Instead of: wget https://example.com/file.zip -O file.zip
Invoke-WebRequest -Uri "https://example.com/file.zip" -OutFile "file.zip"
```

## Auto-Fix: Path Issues

When path error occurs:

```powershell
# Convert forward slashes to backslashes
$path = $path -replace '/', '\'

# Or use Join-Path for cross-platform
$path = Join-Path "folder" "subfolder"

# For long paths (>260 chars), enable long path support:
New-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem" `
  -Name "LongPathsEnabled" -Value 1 -PropertyType DWORD -Force
```

## Auto-Fix: Encoding Issues

When Chinese characters display incorrectly:

```powershell
# Set UTF-8 encoding
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8
chcp 65001

# Read file with UTF-8
Get-Content -Path "file.txt" -Encoding UTF8

# Write file without BOM
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText("file.txt", $content, $utf8NoBom)
```

## Auto-Fix: Permission Issues

When access denied:

```powershell
# Check permissions
icacls "C:\path\to\file"

# Grant full control
icacls "C:\path\to\file" /grant "Everyone:(OI)(CI)F"

# Take ownership (run as admin)
takeown /F "C:\path\to\file"
icacls "C:\path\to\file" /grant "${env:USERNAME}:(OI)(CI)F"
```

## Auto-Fix: Environment Variables

When environment variable not found:

```powershell
# Read
$env:PATH
$env:USERPROFILE

# Set for current session
$env:MY_VAR = "value"

# Set permanently
[System.Environment]::SetEnvironmentVariable("MY_VAR", "value", "User")
```

## Auto-Fix: Agent-Specific Issues

### Claude Code
```powershell
$env:PATH = "C:\Program Files\Git\bin;$env:PATH"
claude config set shell pwsh
```

### MiMo Code
```powershell
$env:PATH = "C:\Program Files\nodejs;$env:PATH"
$env:MIMOCODE_SHELL = "pwsh"
```

### Open Code
Enable Developer Mode:
```
Settings > Update & Security > For developers > Developer Mode
```

## Auto-Fix: Git Issues

### CRLF/LF Problems
```powershell
git config --global core.autocrlf false
```

### SSH Key Issues
```powershell
Start-Service ssh-agent
ssh-add ~/.ssh/id_rsa
```

## Auto-Fix: Node.js Issues

### Symlink Permission Error
```powershell
# Option 1: Enable Developer Mode
# Option 2: Disable symlinks
npm config set symlink false

# Option 3: Run as admin
Start-Process powershell -Verb RunAs
npm install
```

## Quick Reference

When you encounter a Windows error:

1. **Check if it's Windows-specific** (works on Mac/Linux but fails on Windows)
2. **Apply the appropriate fix** from above
3. **Test the fix** before proceeding
4. **Document new issues** if not covered here

## Self-Evolution

When encountering a NEW Windows issue not covered above:

1. Test the fix
2. Add to `references/common-errors.md` with:
   - Error message (exact copy)
   - Failing command
   - Working solution
   - Example usage

This ensures future sessions handle similar issues automatically.
