<#
.SYNOPSIS
    Teardown and cleanup script for LAB-01: Windows Fundamentals and Command Line.
.DESCRIPTION
    Safely tears down all laboratory assets, stops background jobs, deletes corporate folders,
    and unsets laboratory environment variables.
.PARAMETER GroupId
    The lab group number (1..10) to cleanup. Default is 1.
.PARAMETER LabRoot
    The target root directory for corporate files. Defaults to C:\AegisCorp.
.PARAMETER LocalTestMode
    Cleans up the local test directory.
.PARAMETER LiveVM
    Removes native Windows local user accounts and services (requires elevation).
#>

[CmdletBinding()]
param(
    [ValidateRange(1, 10)]
    [int]$GroupId = 1,

    [string]$LabRoot = "C:\AegisCorp",

    [switch]$LocalTestMode,

    [switch]$LiveVM
)

$ErrorActionPreference = 'Stop'

Write-Host "=================================================================" -ForegroundColor Magenta
Write-Host "  AEGIS LAB-01 TEARDOWN & CLEANUP" -ForegroundColor Magenta
Write-Host "  Removing Lab Artifacts for Group $GroupId..." -ForegroundColor Magenta
Write-Host "=================================================================" -ForegroundColor Magenta

# Adjust LabRoot if in LocalTestMode
if ($LocalTestMode -and ($LabRoot -eq "C:\AegisCorp")) {
    $LabRoot = [System.IO.Path]::GetFullPath("$PSScriptRoot\..\test-env\AegisCorp")
}

# Security Guardrail: Prevent destructive deletion of system paths
$canonicalLabRoot = [System.IO.Path]::GetFullPath($LabRoot).TrimEnd('\', '/')
$prohibitedPaths = @("C:", "C:\", "D:", "D:\", [System.Environment]::GetFolderPath('System'), [System.Environment]::GetFolderPath('Windows'), [System.Environment]::GetFolderPath('ProgramFiles'), [System.Environment]::GetFolderPath('ProgramFilesX86'), [System.Environment]::GetFolderPath('UserProfile'))
if ([string]::IsNullOrWhiteSpace($canonicalLabRoot) -or ($prohibitedPaths -contains $canonicalLabRoot)) {
    throw "FATAL SAFETY VIOLATION: LabRoot '$canonicalLabRoot' targets a protected root or system directory. Cleanup aborted."
}
if (-not ($canonicalLabRoot.EndsWith("AegisCorp") -or $canonicalLabRoot -like "*\test-env\*")) {
    throw "FATAL SAFETY VIOLATION: LabRoot '$canonicalLabRoot' must target an 'AegisCorp' or 'test-env' directory."
}

# 1. Stop and remove background telemetry jobs
try {
    $jobs = Get-Job -Name "AegisTelemetrySvc" -ErrorAction SilentlyContinue
    if ($jobs) {
        $jobs | Stop-Job -ErrorAction SilentlyContinue
        $jobs | Remove-Job -Force -ErrorAction SilentlyContinue
        Write-Host "[CLEANUP] Terminated background daemon jobs." -ForegroundColor Green
    }
} catch {}

# 2. Remove Corporate Directory Structure
if (Test-Path $LabRoot) {
    try {
        Remove-Item -Path $LabRoot -Recurse -Force
        Write-Host "[CLEANUP] Removed directory structure at: $LabRoot" -ForegroundColor Green
    } catch {
        Write-Host "[CLEANUP] Could not remove $($LabRoot): $_" -ForegroundColor Yellow
    }
}

# 3. Clean up Environment Variables
$envVars = @("AEGIS_ENVIRONMENT", "AEGIS_SECOPS_ID", "AEGIS_POLICY_SERVER", "AEGIS_LOG_LEVEL")
foreach ($var in $envVars) {
    [System.Environment]::SetEnvironmentVariable($var, $null, [System.EnvironmentVariableTarget]::Process)
    try {
        Remove-ItemProperty -Path "HKCU:\Environment" -Name $var -ErrorAction SilentlyContinue
    } catch {}
    if ($LiveVM -and ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        try {
            [System.Environment]::SetEnvironmentVariable($var, $null, [System.EnvironmentVariableTarget]::Machine)
        } catch {}
    }
}
Write-Host "[CLEANUP] Unset laboratory environment variables." -ForegroundColor Green

# 4. Remove Synthetic Accounts in LiveVM mode
if ($LiveVM -and ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    $configPath = "$PSScriptRoot\..\config\lab-config.json"
    if (Test-Path $configPath) {
        $config = Get-Content -Path $configPath -Raw | ConvertFrom-Json
        foreach ($usr in $config.environment.syntheticAccounts) {
            Remove-LocalUser -Name $usr.username -ErrorAction SilentlyContinue
        }
        foreach ($grp in $config.environment.localGroups) {
            Remove-LocalGroup -Name $grp.name -ErrorAction SilentlyContinue
        }
        Write-Host "[CLEANUP] Removed synthetic local accounts and groups." -ForegroundColor Green
    }
}

Write-Host "`n[CLEANUP] Lab teardown completed cleanly." -ForegroundColor Green
