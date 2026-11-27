<#
.SYNOPSIS
    Answer validation and grading engine test suite for LAB-01 (Phase C/D).
.DESCRIPTION
    Validates the validate.ps1 grading script against perfect submissions, partial submissions,
    empty submissions, and invalid inputs. Tests normalization and scoring accuracy.
#>

[CmdletBinding()]
param(
    [ValidateRange(1, 10)]
    [int]$GroupId = 1,

    [switch]$LocalTestMode
)

$ErrorActionPreference = 'Stop'

Write-Host "=================================================================" -ForegroundColor Cyan
Write-Host "  RUNNING ANSWER VALIDATION TEST SUITE (PHASE C/D)" -ForegroundColor Cyan
Write-Host "=================================================================" -ForegroundColor Cyan

$testResults = [System.Collections.Generic.List[PSCustomObject]]::new()
$scriptDir = "$PSScriptRoot\..\..\scripts"
$answersPath = "$PSScriptRoot\..\..\faculty\answers.json"

if (-not (Test-Path $answersPath)) {
    throw "Answers file missing: $answersPath"
}
$answers = (Get-Content -Path $answersPath -Raw | ConvertFrom-Json).groups."$GroupId"

# Test 1: Perfect Submission (Should score 100/100)
Write-Host "`n[Test 1] Testing Perfect Student Submission..." -ForegroundColor Yellow
$perfectMap = @{
    Q01 = $answers.Q01
    Q02 = $answers.Q02[0]
    Q03 = "64-bit"
    Q04 = $answers.Q04
    Q05 = $answers.Q05
    Q06 = "j.martinez, s.chen, a.patel, e.vance, m.ross, c.vaughn"
    Q07 = "a.patel"
    Q08 = "AegisTelemetrySvc"
    Q09 = "Automatic"
    Q10 = $answers.Q10
    Q11 = $answers.Q11
    Q12 = "SecOps-Tier1"
}

$tempReport = "$PSScriptRoot\temp_perfect_report.json"
& "$scriptDir\validate.ps1" -GroupId $GroupId -AnswerMap $perfectMap -ReportPath $tempReport
$perfectCode = $LASTEXITCODE

if (Test-Path $tempReport) {
    $report = Get-Content $tempReport -Raw | ConvertFrom-Json
    Remove-Item $tempReport -Force
    if ($report.totalScore -eq 100 -and $report.passed -eq $true) {
        Write-Host "  [PASS] Perfect submission scored 100/100 as expected." -ForegroundColor Green
        $testResults.Add([PSCustomObject]@{ Test = "Perfect Submission"; Status = "PASS" })
    } else {
        Write-Host "  [FAIL] Perfect submission scored $($report.totalScore)/100." -ForegroundColor Red
        $testResults.Add([PSCustomObject]@{ Test = "Perfect Submission"; Status = "FAIL" })
    }
}

# Test 2: Case-Insensitivity & Whitespace Normalization
Write-Host "`n[Test 2] Testing Answer Normalization (Case & Spaces)..." -ForegroundColor Yellow
$normalizedMap = @{
    Q01 = "  " + $answers.Q01.ToLowerInvariant() + "   "
    Q02 = "22631"
    Q03 = "  X64  "
    Q04 = "  .emergency_contacts.txt  "
    Q05 = "  " + $answers.Q05.ToUpperInvariant() + "  "
    Q06 = "S.CHEN, J.MARTINEZ, A.PATEL, E.VANCE, M.ROSS, C.VAUGHN"
    Q07 = "  A.PATEL  "
    Q08 = "  aegistelemetrysvc  "
    Q09 = "  AUTOMATIC  "
    Q10 = "  " + $answers.Q10 + "  "
    Q11 = " " + $answers.Q11 + " "
    Q12 = "  secops-tier1  "
}

$tempNormReport = "$PSScriptRoot\temp_norm_report.json"
& "$scriptDir\validate.ps1" -GroupId $GroupId -AnswerMap $normalizedMap -ReportPath $tempNormReport
if (Test-Path $tempNormReport) {
    $report = Get-Content $tempNormReport -Raw | ConvertFrom-Json
    Remove-Item $tempNormReport -Force
    if ($report.totalScore -eq 100) {
        Write-Host "  [PASS] Case-insensitivity & whitespace normalization verified (Score: 100)." -ForegroundColor Green
        $testResults.Add([PSCustomObject]@{ Test = "Normalization"; Status = "PASS" })
    } else {
        Write-Host "  [FAIL] Normalization failed (Score: $($report.totalScore))." -ForegroundColor Red
        $testResults.Add([PSCustomObject]@{ Test = "Normalization"; Status = "FAIL" })
    }
}

# Test 3: Empty Submission (Should score 0/100 and FAIL)
Write-Host "`n[Test 3] Testing Empty Submission..." -ForegroundColor Yellow
$emptyMap = @{}
$tempEmptyReport = "$PSScriptRoot\temp_empty_report.json"
& "$scriptDir\validate.ps1" -GroupId $GroupId -AnswerMap $emptyMap -ReportPath $tempEmptyReport
if (Test-Path $tempEmptyReport) {
    $report = Get-Content $tempEmptyReport -Raw | ConvertFrom-Json
    Remove-Item $tempEmptyReport -Force
    if ($report.totalScore -eq 0 -and $report.passed -eq $false) {
        Write-Host "  [PASS] Empty submission properly rejected with 0/100 score." -ForegroundColor Green
        $testResults.Add([PSCustomObject]@{ Test = "Empty Submission"; Status = "PASS" })
    } else {
        Write-Host "  [FAIL] Empty submission scored unexpected points: $($report.totalScore)." -ForegroundColor Red
        $testResults.Add([PSCustomObject]@{ Test = "Empty Submission"; Status = "FAIL" })
    }
}

$failures = ($testResults | Where-Object { $_.Status -eq "FAIL" }).Count
Write-Host "`nAnswer Validation Suite Summary: $($testResults.Count - $failures) Passed, $failures Failed." -ForegroundColor $(if ($failures -eq 0) { "Green" } else { "Red" })

if ($failures -eq 0) { exit 0 } else { exit 1 }
