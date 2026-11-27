<#
.SYNOPSIS
    Environment reset script for LAB-01: Windows Fundamentals and Command Line.
.DESCRIPTION
    Restores the lab environment to baseline without affecting system files.
    Cleans student-created scratch items, re-seeds all files, resets attributes, and restarts services.
.PARAMETER GroupId
    The lab group number (1..10) to reset. Default is 1.
.PARAMETER LabRoot
    The target root directory for corporate files. Defaults to C:\AegisCorp.
.PARAMETER LocalTestMode
    Operates in the local test directory.
#>

[CmdletBinding()]
param(
    [ValidateRange(1, 10)]
    [int]$GroupId = 1,

    [string]$LabRoot = "C:\AegisCorp",

    [switch]$LocalTestMode
)

$ErrorActionPreference = 'Stop'

Write-Host "=================================================================" -ForegroundColor Yellow
Write-Host "  AEGIS LAB-01 ENVIRONMENT RESET" -ForegroundColor Yellow
Write-Host "  Resetting Workstation Baseline for Group $GroupId..." -ForegroundColor Yellow
Write-Host "=================================================================" -ForegroundColor Yellow

# Adjust LabRoot if in LocalTestMode
if ($LocalTestMode -and ($LabRoot -eq "C:\AegisCorp")) {
    $LabRoot = [System.IO.Path]::GetFullPath("$PSScriptRoot\..\test-env\AegisCorp")
}

# Security Guardrail: Prevent destructive deletion of system paths
$canonicalLabRoot = [System.IO.Path]::GetFullPath($LabRoot).TrimEnd('\', '/')
$prohibitedPaths = @("C:", "C:\", "D:", "D:\", [System.Environment]::GetFolderPath('System'), [System.Environment]::GetFolderPath('Windows'), [System.Environment]::GetFolderPath('ProgramFiles'), [System.Environment]::GetFolderPath('ProgramFilesX86'), [System.Environment]::GetFolderPath('UserProfile'))
if ([string]::IsNullOrWhiteSpace($canonicalLabRoot) -or ($prohibitedPaths -contains $canonicalLabRoot)) {
    throw "FATAL SAFETY VIOLATION: LabRoot '$canonicalLabRoot' targets a protected root or system directory. Reset aborted."
}
if (-not ($canonicalLabRoot.EndsWith("AegisCorp") -or $canonicalLabRoot -like "*\test-env\*")) {
    throw "FATAL SAFETY VIOLATION: LabRoot '$canonicalLabRoot' must target an 'AegisCorp' or 'test-env' directory."
}

# 1. Stop background telemetry job
try {
    Get-Job -Name "AegisTelemetrySvc" -ErrorAction SilentlyContinue | Stop-Job -ErrorAction SilentlyContinue
    Get-Job -Name "AegisTelemetrySvc" -ErrorAction SilentlyContinue | Remove-Job -Force -ErrorAction SilentlyContinue
    Write-Host "[RESET] Stopped telemetry background jobs." -ForegroundColor Cyan
} catch {}

# 2. Clean scratch files in LabRoot
if (Test-Path $LabRoot) {
    Write-Host "[RESET] Cleaning transient and modified files in $LabRoot..." -ForegroundColor Cyan
    # Remove files in Departments, Tools, Logs, Confidential
    Get-ChildItem -Path $LabRoot -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
}

# 3. Re-seed Environment
Write-Host "[RESET] Re-seeding baseline files, tokens, and services..." -ForegroundColor Cyan
$seedParams = @{
    GroupId       = $GroupId
    LabRoot       = $LabRoot
    LocalTestMode = $LocalTestMode
}
& "$PSScriptRoot\seed-environment.ps1" @seedParams

# 4. Refresh Ground-Truth Answers
Write-Host "[RESET] Refreshing ground-truth answers..." -ForegroundColor Cyan
$answerParams = @{
    GroupId       = $GroupId
    LabRoot       = $LabRoot
    LocalTestMode = $LocalTestMode
}
& "$PSScriptRoot\generate-answers.ps1" @answerParams

# 5. Run Health Check
Write-Host "[RESET] Running verification health check..." -ForegroundColor Cyan
$healthParams = @{
    GroupId       = $GroupId
    LabRoot       = $LabRoot
    LocalTestMode = $LocalTestMode
}
& "$PSScriptRoot\health-check.ps1" @healthParams
$healthStatus = $LASTEXITCODE

if ($healthStatus -eq 0) {
    Write-Host "`n[RESET] Lab environment successfully restored to pristine baseline." -ForegroundColor Green
    exit 0
} else {
    Write-Host "`n[RESET] Lab reset completed with warnings." -ForegroundColor Yellow
    exit $healthStatus
}
