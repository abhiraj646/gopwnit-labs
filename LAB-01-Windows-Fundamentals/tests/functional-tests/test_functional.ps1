<#
.SYNOPSIS
    Functional test suite for LAB-01: Windows Fundamentals and Command Line.
.DESCRIPTION
    Executes student-level investigative commands against the provisioned environment
    and verifies that expected objects, properties, and outputs are returned.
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
Write-Host "  RUNNING FUNCTIONAL TEST SUITE (PHASE C)" -ForegroundColor Cyan
Write-Host "  Lab Root: $LabRoot | Group: $GroupId" -ForegroundColor Cyan
Write-Host "=================================================================" -ForegroundColor Cyan

$testResults = [System.Collections.Generic.List[PSCustomObject]]::new()

function Test-Assertion {
    param([string]$Name, [scriptblock]$TestBlock)
    try {
        $result = & $TestBlock
        if ($result) {
            Write-Host "  [PASS] $Name" -ForegroundColor Green
            $testResults.Add([PSCustomObject]@{ Test = $Name; Status = "PASS"; Details = "Assertion succeeded" })
        } else {
            Write-Host "  [FAIL] $Name" -ForegroundColor Red
            $testResults.Add([PSCustomObject]@{ Test = $Name; Status = "FAIL"; Details = "Returned false" })
        }
    } catch {
        Write-Host "  [ERROR] $Name : $_" -ForegroundColor Red
        $testResults.Add([PSCustomObject]@{ Test = $Name; Status = "FAIL"; Details = $_.ToString() })
    }
}

# 1. System Info Functional Test
Test-Assertion "Task 02: Hostname Query" {
    $h = hostname
    return (-not [string]::IsNullOrWhiteSpace($h))
}

Test-Assertion "Task 02: OS Build Number Retrieval" {
    $build = [System.Environment]::OSVersion.Version.Build
    return ($build -gt 0)
}

# 2. Filesystem Hierarchy & Hidden Files
Test-Assertion "Task 03: Corporate Department Hierarchy Inspection" {
    $dirs = Get-ChildItem -Path "$LabRoot\Departments" -Directory
    return ($dirs.Count -ge 4)
}

Test-Assertion "Task 04: Hidden File Discovery in IT-Security" {
    $hidden = Get-ChildItem -Path "$LabRoot\Departments\IT-Security" -Force | Where-Object { $_.Name -like ".*" -or ($_.Attributes -match "Hidden") }
    return ($hidden -ne $null -and $hidden.Name -eq ".emergency_contacts.txt")
}

Test-Assertion "Task 04: Read Content of Hidden Emergency Contacts" {
    $content = Get-Content -Path "$LabRoot\Departments\IT-Security\.emergency_contacts.txt" -Raw
    return ($content -match "secops-lead" -and $content -match "@aegis\.corp\.internal")
}

# 3. Environment Variables
Test-Assertion "Task 07: Retrieve AEGIS_SECOPS_ID" {
    $secops = $env:AEGIS_SECOPS_ID
    if (-not $secops) {
        $secops = (Get-ItemProperty -Path "HKCU:\Environment" -Name "AEGIS_SECOPS_ID" -ErrorAction SilentlyContinue).AEGIS_SECOPS_ID
    }
    if (-not $secops) { $secops = [System.Environment]::GetEnvironmentVariable("AEGIS_SECOPS_ID", "Process") }
    return (-not [string]::IsNullOrWhiteSpace($secops) -and $secops -match "SEC-2026")
}

Test-Assertion "Task 07: Retrieve AEGIS_POLICY_SERVER" {
    $policy = $env:AEGIS_POLICY_SERVER
    if (-not $policy) {
        $policy = (Get-ItemProperty -Path "HKCU:\Environment" -Name "AEGIS_POLICY_SERVER" -ErrorAction SilentlyContinue).AEGIS_POLICY_SERVER
    }
    return ($policy -eq "policy.aegis.corp.internal")
}

# 4. Telemetry Service & Heartbeat Log
Test-Assertion "Task 06: Background Telemetry Service State" {
    $meta = "$LabRoot\Tools\service_metadata.json"
    $hasMeta = Test-Path $meta
    $hasJob = (Get-Job -Name "AegisTelemetrySvc" -ErrorAction SilentlyContinue | Where-Object { $_.State -eq 'Running' }) -ne $null
    return ($hasMeta -or $hasJob)
}

Test-Assertion "Task 06: Heartbeat Telemetry Log Ingestion" {
    $log = "$LabRoot\Logs\telemetry.log"
    return (Test-Path $log)
}

# 5. Confidential Audit Flag
Test-Assertion "Task 10: Confidential Audit Token Recovery" {
    $flag = "$LabRoot\Confidential\audit_flag.txt"
    if (Test-Path $flag) {
        $c = Get-Content -Path $flag -Raw
        return ($c -match "AEGIS\{.*fund4m3nt4ls.*\}")
    }
    return $false
}

$failures = ($testResults | Where-Object { $_.Status -eq "FAIL" }).Count
Write-Host "`nFunctional Test Suite Summary: $($testResults.Count - $failures) Passed, $failures Failed." -ForegroundColor $(if ($failures -eq 0) { "Green" } else { "Red" })

if ($failures -eq 0) { exit 0 } else { exit 1 }
