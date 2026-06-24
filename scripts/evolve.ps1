#Requires -Version 5.1
<#
.SYNOPSIS
    Self-evolution script for Windows Dev Experience skill
.DESCRIPTION
    Captures new Windows-specific issues and adds them to the skill's knowledge base
.PARAMETER ErrorType
    Type of error: shell, path, encoding, permission, network, tool, other
.PARAMETER Command
    The failing command
.PARAMETER ErrorMessage
    The exact error message
.PARAMETER Solution
    The working solution
.PARAMETER Example
    Optional example of the issue
#>

param(
    [Parameter(Mandatory=$true)]
    [ValidateSet("shell", "path", "encoding", "permission", "network", "tool", "other")]
    [string]$ErrorType,
    
    [Parameter(Mandatory=$true)]
    [string]$Command,
    
    [Parameter(Mandatory=$true)]
    [string]$ErrorMessage,
    
    [Parameter(Mandatory=$true)]
    [string]$Solution,
    
    [string]$Example = "",
    
    [switch]$Interactive
)

$SkillDir = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$ErrorFile = Join-Path $SkillDir "references\common-errors.md"

# Function to generate error title
function Get-ErrorTitle {
    param($ErrorType, $Command)
    
    $commandParts = $Command -split '\s+'
    $baseCommand = $commandParts[0]
    
    switch ($ErrorType) {
        "shell" { return "$baseCommand command not found or fails on Windows" }
        "path" { return "Path issue with $baseCommand" }
        "encoding" { return "Encoding problem in $baseCommand" }
        "permission" { return "Permission denied for $baseCommand" }
        "network" { return "Network error in $baseCommand" }
        "tool" { return "Tool-specific issue: $baseCommand" }
        default { return "Windows issue with: $baseCommand" }
    }
}

# Function to format the error entry
function Format-ErrorEntry {
    param($Title, $Command, $ErrorMessage, $Solution, $Example, $ErrorType)
    
    $timestamp = Get-Date -Format "yyyy-MM-dd"
    
    $entry = @"
### $Title
**Cause**: Windows-specific $ErrorType issue
**Error Message**: 
``````
$ErrorMessage
``````
**Failing Command**: 
``````
$Command
``````
**Solution**:
``````
$Solution
``````
**Example**: $Example
**Added**: $timestamp
**Prevention**: Always check Windows compatibility before using Unix-style commands

"@
    
    return $entry
}

# Function to add entry to common-errors.md
function Add-ErrorEntry {
    param($Entry)
    
    # Read existing content
    $content = Get-Content -Path $ErrorFile -Raw -Encoding UTF8
    
    # Find the insertion point (before the last section or at end)
    $insertPoint = $content.LastIndexOf("## Tips and Tricks")
    if ($insertPoint -eq -1) {
        $insertPoint = $content.Length
    }
    
    # Insert the new entry
    $newContent = $content.Insert($insertPoint, "`n`n$Entry")
    
    # Write back to file
    Set-Content -Path $ErrorFile -Value $newContent -Encoding UTF8
    
    return $true
}

# Function to check if error already exists
function Test-ErrorExists {
    param($ErrorMessage, $Command)
    
    $content = Get-Content -Path $ErrorFile -Raw -Encoding UTF8
    
    # Check for similar error messages or commands
    $similarPatterns = @(
        [regex]::Escape($ErrorMessage.Substring(0, [Math]::Min(50, $ErrorMessage.Length))),
        [regex]::Escape($Command)
    )
    
    foreach ($pattern in $similarPatterns) {
        if ($content -match $pattern) {
            return $true
        }
    }
    
    return $false
}

# Main execution
try {
    Write-Host "=== Windows Dev Experience Evolution ===" -ForegroundColor Cyan
    Write-Host ""
    
    # Check if error already exists
    if (Test-ErrorExists -ErrorMessage $ErrorMessage -Command $Command) {
        Write-Host "[INFO] Similar error already documented in knowledge base" -ForegroundColor Yellow
        Write-Host "No changes made." -ForegroundColor Gray
        exit 0
    }
    
    # Generate title
    $title = Get-ErrorTitle -ErrorType $ErrorType -Command $Command
    
    Write-Host "New Windows Issue Detected:" -ForegroundColor Yellow
    Write-Host "  Type: $ErrorType"
    Write-Host "  Command: $Command"
    Write-Host "  Title: $title"
    Write-Host ""
    
    # Format the entry
    $entry = Format-ErrorEntry -Title $title -Command $Command -ErrorMessage $ErrorMessage -Solution $Solution -Example $Example -ErrorType $ErrorType
    
    # Add to knowledge base
    if (Interactive) {
        Write-Host "Proposed entry:" -ForegroundColor Cyan
        Write-Host $entry
        Write-Host ""
        
        $confirm = Read-Host "Add this entry? (Y/N)"
        if ($confirm -ne "Y" -and $confirm -ne "yes") {
            Write-Host "Aborted." -ForegroundColor Red
            exit 0
        }
    }
    
    if (Add-ErrorEntry -Entry $entry) {
        Write-Host "[SUCCESS] Issue documented in knowledge base" -ForegroundColor Green
        Write-Host "File: $ErrorFile"
        Write-Host ""
        Write-Host "The skill has evolved! This issue will be prevented in future sessions." -ForegroundColor Green
    } else {
        Write-Host "[ERROR] Failed to add entry" -ForegroundColor Red
        exit 1
    }
    
} catch {
    Write-Host "[ERROR] $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
