<#
.SYNOPSIS
    Health-check diagnostic script for LAB-01: Windows Fundamentals and Command Line.
.DESCRIPTION
    Audits the provisioned lab environment to ensure all directories, files,
    hidden attributes, services, and environment variables are in their required states.
.PARAMETER GroupId
    The lab group number (1..10) to audit. Default is 1.
.PARAMETER LabRoot
    The root directory for Aegis corporate files. Defaults to C:\AegisCorp.
.PARAMETER LocalTestMode
    Audits the environment in the local test folder.
#>

[CmdletBinding()]
param(
    [ValidateRange(1, 10)]
    [int]$GroupId = 1,

    [string]$LabRoot = "C:\AegisCorp",

    [switch]$LocalTestMode
)

$ErrorActionPreference = 'Stop'

# Adjust LabRoot if in LocalTestMode
if ($LocalTestMode -and ($LabRoot -eq "C:\AegisCorp")) {
    $LabRoot = [System.IO.Path]::GetFullPath("$PSScriptRoot\..\test-env\AegisCorp")
}

$results = [System.Collections.Generic.List[PSCustomObject]]::new()

function Assert-Item {
    param(
        [string]$TestName,
        [bool]$Condition,
        [string]$Details = ""
    )
    $status = if ($Condition) { "PASS" } else { "FAIL" }
    $obj = [PSCustomObject]@{
        TestName = $TestName
        Status   = $status
        Details  = $Details
    }
    $results.Add($obj)
    
    if ($Condition) {
        Write-Host "  [PASS] $TestName" -ForegroundColor Green
    } else {
        Write-Host "  [FAIL] $TestName ($Details)" -ForegroundColor Red
    }
}

Write-Host "Starting Health-Check Audit for Aegis Technologies Lab (Group $GroupId)..." -ForegroundColor Cyan
Write-Host "Auditing Target Path: $LabRoot`n" -ForegroundColor Cyan

# 1. Directory Checks
Assert-Item "Root Corporate Directory" (Test-Path $LabRoot) "Path: $LabRoot"
Assert-Item "IT-Security Department" (Test-Path "$LabRoot\Departments\IT-Security")
Assert-Item "Finance Department" (Test-Path "$LabRoot\Departments\Finance")
Assert-Item "HR Department" (Test-Path "$LabRoot\Departments\Human-Resources")
Assert-Item "Engineering Department" (Test-Path "$LabRoot\Departments\Engineering")
Assert-Item "Confidential Directory" (Test-Path "$LabRoot\Confidential")
Assert-Item "Tools Directory" (Test-Path "$LabRoot\Tools")
Assert-Item "Logs Directory" (Test-Path "$LabRoot\Logs")

# 2. Hidden File & Attribute Checks
$hiddenFilePath = "$LabRoot\Departments\IT-Security\.emergency_contacts.txt"
$hiddenExists = Test-Path -Path $hiddenFilePath
Assert-Item "Hidden Emergency Contacts File Exists" $hiddenExists "Path: $hiddenFilePath"

if ($hiddenExists) {
    $item = Get-Item -Path $hiddenFilePath -Force
    $hasHidden = ($item.Attributes -band [System.IO.FileAttributes]::Hidden) -ne 0
    Assert-Item "Hidden File Attribute is Active" $hasHidden "Attribute: $($item.Attributes)"
    
    $content = Get-Content -Path $hiddenFilePath -Raw
    $hasEmail = $content -match "secops-lead"
    Assert-Item "Emergency Contact Content Valid" $hasEmail "Contains escalation contact"
}

# 3. Confidential Audit Token
$flagPath = "$LabRoot\Confidential\audit_flag.txt"
$flagExists = Test-Path -Path $flagPath
Assert-Item "Confidential Audit Flag Exists" $flagExists "Path: $flagPath"
if ($flagExists) {
    $flagContent = Get-Content -Path $flagPath -Raw
    $hasToken = $flagContent -match "AEGIS\{.*fund4m3nt4ls.*\}"
    Assert-Item "Audit Token Syntax Valid" $hasToken "Format verified"
}

# 4. Environment Variables
$envSecops = $env:AEGIS_SECOPS_ID
if (-not $envSecops) {
    $envSecops = (Get-ItemProperty -Path "HKCU:\Environment" -Name "AEGIS_SECOPS_ID" -ErrorAction SilentlyContinue).AEGIS_SECOPS_ID
}
if (-not $envSecops) {
    $envSecops = [System.Environment]::GetEnvironmentVariable("AEGIS_SECOPS_ID", [System.EnvironmentVariableTarget]::Process)
}
if (-not $envSecops) {
    $envSecops = [System.Environment]::GetEnvironmentVariable("AEGIS_SECOPS_ID", [System.EnvironmentVariableTarget]::Machine)
}
Assert-Item "AEGIS_SECOPS_ID Environment Variable" (-not [string]::IsNullOrWhiteSpace($envSecops)) "Value: $envSecops"

$envPolicy = $env:AEGIS_POLICY_SERVER
if (-not $envPolicy) {
    $envPolicy = (Get-ItemProperty -Path "HKCU:\Environment" -Name "AEGIS_POLICY_SERVER" -ErrorAction SilentlyContinue).AEGIS_POLICY_SERVER
}
if (-not $envPolicy) {
    $envPolicy = [System.Environment]::GetEnvironmentVariable("AEGIS_POLICY_SERVER", [System.EnvironmentVariableTarget]::Process)
}
if (-not $envPolicy) {
    $envPolicy = [System.Environment]::GetEnvironmentVariable("AEGIS_POLICY_SERVER", [System.EnvironmentVariableTarget]::Machine)
}
Assert-Item "AEGIS_POLICY_SERVER Environment Variable" (-not [string]::IsNullOrWhiteSpace($envPolicy)) "Value: $envPolicy"

# 5. Service / Watchdog Health
$serviceMetaPath = "$LabRoot\Tools\service_metadata.json"
$serviceRunning = (Test-Path $serviceMetaPath) -or ((Get-Job -Name "AegisTelemetrySvc" -ErrorAction SilentlyContinue | Where-Object { $_.State -eq 'Running' }) -ne $null)
Assert-Item "AegisTelemetrySvc Active & Monitored" $serviceRunning "Telemetry service metadata or job active"

$telemetryLog = "$LabRoot\Logs\telemetry.log"
Assert-Item "Telemetry Log Active" (Test-Path $telemetryLog) "Log: $telemetryLog"

# 6. Faculty Answers File
$answersPath = "$PSScriptRoot\..\faculty\answers.json"
$answersValid = Test-Path $answersPath
Assert-Item "Faculty Answer Key Generated" $answersValid "Path: $answersPath"

# Summary
$failCount = ($results | Where-Object { $_.Status -eq "FAIL" }).Count
$passCount = ($results | Where-Object { $_.Status -eq "PASS" }).Count

Write-Host "`nHealth-Check Audit Summary:" -ForegroundColor Cyan
Write-Host "  Passed Checks: $passCount" -ForegroundColor Green
Write-Host "  Failed Checks: $failCount" -ForegroundColor $(if ($failCount -gt 0) { "Red" } else { "Green" })

if ($failCount -eq 0) {
    Write-Host "`nAll environment health verification criteria PASSED." -ForegroundColor Green
    exit 0
} else {
    Write-Host "`nEnvironment health audit detected $failCount failure(s). Check logs above." -ForegroundColor Red
    exit 1
}
