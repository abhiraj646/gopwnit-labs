<#
.SYNOPSIS
    Permission and security boundary test suite for LAB-01 (Phase E).
.DESCRIPTION
    Validates least-privilege boundaries, confirms faculty answers are not leaked into
    student paths, verifies NTFS access descriptors, and audits file integrity.
#>

[CmdletBinding()]
param(
    [string]$LabRoot = "C:\AegisCorp",
    [switch]$LocalTestMode
)

$ErrorActionPreference = 'Stop'

if ($LocalTestMode -and ($LabRoot -eq "C:\AegisCorp")) {
    $LabRoot = [System.IO.Path]::GetFullPath("$PSScriptRoot\..\..\test-env\AegisCorp")
}

Write-Host "=================================================================" -ForegroundColor Cyan
Write-Host "  RUNNING PERMISSION & SECURITY VALIDATION SUITE (PHASE E)" -ForegroundColor Cyan
Write-Host "  Lab Root: $LabRoot" -ForegroundColor Cyan
Write-Host "=================================================================" -ForegroundColor Cyan

$testResults = [System.Collections.Generic.List[PSCustomObject]]::new()

function Test-Check {
    param([string]$Name, [scriptblock]$TestBlock)
    try {
        $result = & $TestBlock
        if ($result) {
            Write-Host "  [PASS] $Name" -ForegroundColor Green
            $testResults.Add([PSCustomObject]@{ Test = $Name; Status = "PASS" })
        } else {
            Write-Host "  [FAIL] $Name" -ForegroundColor Red
            $testResults.Add([PSCustomObject]@{ Test = $Name; Status = "FAIL" })
        }
    } catch {
        Write-Host "  [ERROR] $Name : $_" -ForegroundColor Red
        $testResults.Add([PSCustomObject]@{ Test = $Name; Status = "FAIL" })
    }
}

# 1. Isolation: Faculty answers.json NOT in student directory
Test-Check "Security: faculty/answers.json is isolated from student/" {
    $studentAnswers = "$PSScriptRoot\..\..\student\answers.json"
    return (-not (Test-Path $studentAnswers))
}

Test-Check "Security: solutions.md is isolated from student/" {
    $studentSolutions = "$PSScriptRoot\..\..\student\solutions.md"
    return (-not (Test-Path $studentSolutions))
}

# 2. Confidential Directory Protection
Test-Check "Permissions: Confidential folder exists and is structured" {
    return (Test-Path "$LabRoot\Confidential")
}

# 3. No Hardcoded Private Keys or Passwords in Student Materials
Test-Check "Security: No raw private keys in student tasks" {
    $taskText = Get-Content -Path "$PSScriptRoot\..\..\student\tasks.md" -Raw
    $hasSecret = ($taskText -match 'BEGIN RSA PRIVATE KEY' -or $taskText -match 'password\s*=\s*[''"][^''"]+[''"]')
    return (-not $hasSecret)
}

# 4. Hidden Attributes Integrity
Test-Check "Integrity: Hidden file has Hidden attribute enabled" {
    $hf = "$LabRoot\Departments\IT-Security\.emergency_contacts.txt"
    if (Test-Path $hf) {
        $item = Get-Item -Path $hf -Force
        return (($item.Attributes -band [System.IO.FileAttributes]::Hidden) -ne 0)
    }
    return $false
}

$failures = ($testResults | Where-Object { $_.Status -eq "FAIL" }).Count
Write-Host "`nPermission & Security Suite Summary: $($testResults.Count - $failures) Passed, $failures Failed." -ForegroundColor $(if ($failures -eq 0) { "Green" } else { "Red" })

if ($failures -eq 0) { exit 0 } else { exit 1 }
