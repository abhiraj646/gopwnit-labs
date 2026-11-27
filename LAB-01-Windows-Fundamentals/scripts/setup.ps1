<#
.SYNOPSIS
    Master setup script for LAB-01: Windows Fundamentals and Command Line.
.DESCRIPTION
    Orchestrates the entire provisioning workflow: preflight diagnostics,
    environment seeding, ground-truth answer generation, and post-setup health check.
.PARAMETER GroupId
    The lab group number (1..10) to deploy. Default is 1.
.PARAMETER LabRoot
    The target root directory for corporate files. Defaults to C:\AegisCorp.
.PARAMETER DryRun
    Simulates deployment without making filesystem or system changes.
.PARAMETER LocalTestMode
    Deploys safely inside the local workspace repository without requiring administrative rights.
.PARAMETER LiveVM
    Deploys to a dedicated Windows 11 lab virtual machine with native OS account & service creation.
#>

[CmdletBinding()]
param(
    [ValidateRange(1, 10)]
    [int]$GroupId = 1,

    [string]$LabRoot = "C:\AegisCorp",

    [switch]$DryRun,

    [switch]$LocalTestMode,

    [switch]$LiveVM
)

$ErrorActionPreference = 'Stop'

$scriptDir = $PSScriptRoot
$startTime = Get-Date

Write-Host "=================================================================" -ForegroundColor Cyan
Write-Host "  AEGIS TECHNOLOGIES LAB-01 DEPLOYMENT ORCHESTRATOR" -ForegroundColor Cyan
Write-Host "  Lab: Windows Fundamentals and Command Line (Group $GroupId)" -ForegroundColor Cyan
Write-Host "  Target Root: $LabRoot" -ForegroundColor Cyan
Write-Host "  Timestamp: $($startTime.ToString('yyyy-MM-dd HH:mm:ss'))" -ForegroundColor Cyan
Write-Host "=================================================================" -ForegroundColor Cyan

# 1. Run Preflight Diagnostics
Write-Host "`n>>> [Phase 1/4] Executing Preflight Diagnostics..." -ForegroundColor Yellow
$preflightParams = @{
    GroupId       = $GroupId
    DryRun        = $DryRun
    LocalTestMode = $LocalTestMode
}
& "$scriptDir\preflight.ps1" @preflightParams
if ($LASTEXITCODE -ne 0) {
    Write-Error "Preflight diagnostics failed. Aborting lab setup."
    exit 1
}

if ($DryRun) {
    Write-Host "`n[DRY-RUN] Setup complete in simulation mode. No changes were made." -ForegroundColor Green
    exit 0
}

# 2. Seed Environment
Write-Host "`n>>> [Phase 2/4] Seeding Corporate Environment..." -ForegroundColor Yellow
$seedParams = @{
    GroupId       = $GroupId
    LabRoot       = $LabRoot
    DryRun        = $DryRun
    LocalTestMode = $LocalTestMode
    LiveVM        = $LiveVM
}
& "$scriptDir\seed-environment.ps1" @seedParams
if ($LASTEXITCODE -ne 0) {
    Write-Error "Environment seeding encountered an error."
    exit 1
}

# 3. Generate Ground-Truth Answers for Current Host
Write-Host "`n>>> [Phase 3/4] Generating Ground-Truth Answer Key for Group $GroupId..." -ForegroundColor Yellow
$answerParams = @{
    GroupId       = $GroupId
    LabRoot       = $LabRoot
    LocalTestMode = $LocalTestMode
}
& "$scriptDir\generate-answers.ps1" @answerParams

# 4. Execute Post-Deployment Health Check
Write-Host "`n>>> [Phase 4/4] Verifying Deployment Health..." -ForegroundColor Yellow
$healthParams = @{
    GroupId       = $GroupId
    LabRoot       = $LabRoot
    LocalTestMode = $LocalTestMode
}
& "$scriptDir\health-check.ps1" @healthParams
$healthStatus = $LASTEXITCODE

$duration = [math]::Round(((Get-Date) - $startTime).TotalSeconds, 2)
Write-Host "`n=================================================================" -ForegroundColor Cyan
if ($healthStatus -eq 0) {
    Write-Host "  AEGIS LAB-01 DEPLOYMENT SUCCESSFUL!" -ForegroundColor Green
    Write-Host "  Status: READY FOR STUDENT INTAKE" -ForegroundColor Green
} else {
    Write-Host "  AEGIS LAB-01 DEPLOYMENT COMPLETED WITH WARNINGS" -ForegroundColor Yellow
}
Write-Host "  Elapsed Time: $duration seconds" -ForegroundColor Cyan
Write-Host "=================================================================" -ForegroundColor Cyan

exit $healthStatus
