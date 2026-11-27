<#
.SYNOPSIS
    Preflight verification script for LAB-01: Windows Fundamentals and Command Line.
.DESCRIPTION
    Validates operating system compatibility, PowerShell version, disk space, 
    configuration files, and privilege requirements prior to lab setup.
.PARAMETER GroupId
    The lab group number (1..10) to validate configuration against. Default is 1.
.PARAMETER ConfigPath
    Path to the lab configuration JSON file.
.PARAMETER DryRun
    Simulates preflight checks without environmental side effects.
.PARAMETER LocalTestMode
    Bypasses mandatory administrative privilege requirements for local development.
#>

[CmdletBinding()]
param(
    [ValidateRange(1, 10)]
    [int]$GroupId = 1,

    [string]$ConfigPath = "$PSScriptRoot\..\config\lab-config.json",

    [switch]$DryRun,

    [switch]$LocalTestMode
)

$ErrorActionPreference = 'Stop'

function Write-CheckLog {
    param(
        [string]$Message,
        [ValidateSet("PASS", "FAIL", "WARN", "INFO")]
        [string]$Status = "INFO"
    )
    $timestamp = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
    switch ($Status) {
        "PASS" { Write-Host "[$timestamp] [PASS] $Message" -ForegroundColor Green }
        "FAIL" { Write-Host "[$timestamp] [FAIL] $Message" -ForegroundColor Red }
        "WARN" { Write-Host "[$timestamp] [WARN] $Message" -ForegroundColor Yellow }
        "INFO" { Write-Host "[$timestamp] [INFO] $Message" -ForegroundColor Cyan }
    }
}

Write-CheckLog "Starting LAB-01 Preflight Diagnostic Verification..." "INFO"
$passed = $true

# 1. Verify Configuration File Exists
if (Test-Path -Path $ConfigPath) {
    try {
        $rawConfig = Get-Content -Path $ConfigPath -Raw | ConvertFrom-Json
        Write-CheckLog "Configuration file located and valid JSON: $ConfigPath" "PASS"
    } catch {
        Write-CheckLog "Configuration file exists but failed JSON parsing: $_" "FAIL"
        $passed = $false
    }
} else {
    Write-CheckLog "Configuration file not found at: $ConfigPath" "FAIL"
    $passed = $false
}

# 2. Check PowerShell Version
$psVersion = $PSVersionTable.PSVersion
if ($psVersion.Major -ge 5) {
    Write-CheckLog "PowerShell version meets requirement: $psVersion (>= 5.1)" "PASS"
} else {
    Write-CheckLog "PowerShell version $psVersion is below minimum requirement 5.1" "FAIL"
    $passed = $false
}

# 3. Check Operating System
$os = [System.Environment]::OSVersion.Platform
$osVersion = [System.Environment]::OSVersion.Version
if ($os -eq "Win32NT") {
    Write-CheckLog "Windows NT kernel verified: Version $osVersion" "PASS"
} else {
    Write-CheckLog "Unsupported operating system platform: $os" "FAIL"
    $passed = $false
}

# 4. Check Free Disk Space on System Drive (Minimum 2GB)
try {
    $drive = Get-PSDrive -Name C -ErrorAction SilentlyContinue
    if ($drive -and ($drive.Free -gt 2GB)) {
        $freeGb = [math]::Round($drive.Free / 1GB, 2)
        Write-CheckLog "Sufficient disk space available on C:\ ($freeGb GB free, required >= 2 GB)" "PASS"
    } else {
        $freeGb = if ($drive) { [math]::Round($drive.Free / 1GB, 2) } else { 0 }
        Write-CheckLog "Insufficient disk space on C:\: $freeGb GB available (required >= 2 GB)" "WARN"
    }
} catch {
    Write-CheckLog "Unable to query disk drive metrics: $_" "WARN"
}

# 5. Check Administrative Privileges
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if ($isAdmin) {
    Write-CheckLog "Elevated Administrator privileges detected." "PASS"
} else {
    if ($LocalTestMode) {
        Write-CheckLog "Running without Administrator privileges (-LocalTestMode active: acceptable for mock testing)." "WARN"
    } else {
        Write-CheckLog "Elevated Administrator privileges required for -LiveVM provisioning. Run PowerShell as Administrator." "WARN"
    }
}

# 6. Validate Group Configuration
if ($rawConfig -and $rawConfig.groups) {
    $groupConfig = $rawConfig.groups | Where-Object { $_.groupId -eq $GroupId }
    if ($groupConfig) {
        Write-CheckLog "Group $GroupId configuration resolved: Workstation $($groupConfig.workstation), SecOps ID: $($groupConfig.secopsId)" "PASS"
    } else {
        Write-CheckLog "Group $GroupId configuration entry not found in lab-config.json" "FAIL"
        $passed = $false
    }
}

if ($DryRun) {
    Write-CheckLog "Preflight executed in -DryRun mode. No environment changes will be made." "INFO"
}

if ($passed) {
    Write-CheckLog "Preflight diagnostic check completed successfully: ALL GATES PASSED." "PASS"
    exit 0
} else {
    Write-CheckLog "Preflight diagnostic check encountered critical failures." "FAIL"
    exit 1
}
