<#
.SYNOPSIS
    Recovery and idempotency test suite for LAB-01 (Phase F).
.DESCRIPTION
    Executes two complete reset-retest cycles to verify that reset.ps1,
    setup.ps1, and health-check.ps1 behave deterministically without data corruption.
#>

[CmdletBinding()]
param(
    [ValidateRange(1, 10)]
    [int]$GroupId = 1,

    [string]$LabRoot = "C:\AegisCorp",

    [switch]$LocalTestMode
)

$ErrorActionPreference = 'Stop'

if ($LocalTestMode -and ($LabRoot -eq "C:\AegisCorp")) {
    $LabRoot = [System.IO.Path]::GetFullPath("$PSScriptRoot\..\..\test-env\AegisCorp")
}

Write-Host "=================================================================" -ForegroundColor Cyan
Write-Host "  RUNNING RECOVERY & IDEMPOTENCY TEST SUITE (PHASE F)" -ForegroundColor Cyan
Write-Host "  Target Lab Root: $LabRoot | Group: $GroupId" -ForegroundColor Cyan
Write-Host "=================================================================" -ForegroundColor Cyan

$scriptDir = "$PSScriptRoot\..\..\scripts"

# Cycle 1
Write-Host "`n>>> [Cycle 1/2] Executing Lab Reset & Health Audit..." -ForegroundColor Yellow
& "$scriptDir\reset.ps1" -GroupId $GroupId -LabRoot $LabRoot -LocalTestMode:$LocalTestMode
if ($LASTEXITCODE -ne 0) {
    Write-Error "Cycle 1 Reset failed."
    exit 1
}

& "$scriptDir\health-check.ps1" -GroupId $GroupId -LabRoot $LabRoot -LocalTestMode:$LocalTestMode
if ($LASTEXITCODE -ne 0) {
    Write-Error "Cycle 1 Health Check failed."
    exit 1
}
Write-Host ">>> Cycle 1 Passed Successfully." -ForegroundColor Green

# Introduce transient scratch artifact (simulating student activity)
$scratchFile = "$LabRoot\Departments\IT-Security\student_scratch_notes.txt"
Set-Content -Path $scratchFile -Value "Student temporary notes testing reset removal."
Write-Host "`nSimulated student modification created: $scratchFile" -ForegroundColor Cyan

# Cycle 2
Write-Host "`n>>> [Cycle 2/2] Executing Second Lab Reset & Cleanup Audit..." -ForegroundColor Yellow
& "$scriptDir\reset.ps1" -GroupId $GroupId -LabRoot $LabRoot -LocalTestMode:$LocalTestMode
if ($LASTEXITCODE -ne 0) {
    Write-Error "Cycle 2 Reset failed."
    exit 1
}

if (Test-Path $scratchFile) {
    Write-Error "Reset failed to remove student scratch file: $scratchFile"
    exit 1
} else {
    Write-Host "Confirmed student scratch file was cleaned up by reset." -ForegroundColor Green
}

& "$scriptDir\health-check.ps1" -GroupId $GroupId -LabRoot $LabRoot -LocalTestMode:$LocalTestMode
if ($LASTEXITCODE -ne 0) {
    Write-Error "Cycle 2 Health Check failed."
    exit 1
}

Write-Host "`n=================================================================" -ForegroundColor Green
Write-Host "  RECOVERY & IDEMPOTENCY TEST SUITE PASSED (2/2 CYCLES VERIFIED)" -ForegroundColor Green
Write-Host "=================================================================" -ForegroundColor Green

exit 0
