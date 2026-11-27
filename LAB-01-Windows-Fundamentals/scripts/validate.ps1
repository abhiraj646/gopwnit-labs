<#
.SYNOPSIS
    Automated validator and grading script for LAB-01: Windows Fundamentals and Command Line.
.DESCRIPTION
    Compares student submissions against faculty/answers.json with robust answer normalization,
    set-matching, and case-insensitive string parsing. Emits grading reports.
.PARAMETER GroupId
    The lab group number (1..10) to validate against. Default is 1.
.PARAMETER SubmissionPath
    Path to a student answer submission JSON file.
.PARAMETER AnswerMap
    A hashtable containing answer key-value pairs (e.g. @{ Q01 = 'AEGIS-WS-01'; ... }).
.PARAMETER ReportPath
    Path to save a structured JSON grading report.
#>

[CmdletBinding()]
param(
    [ValidateRange(1, 10)]
    [int]$GroupId = 1,

    [string]$SubmissionPath,

    [hashtable]$AnswerMap,

    [string]$ReportPath
)

$ErrorActionPreference = 'Stop'

# 1. Load Question Definitions & Answers
$questionsPath = "$PSScriptRoot\..\student\questions.json"
$answersPath = "$PSScriptRoot\..\faculty\answers.json"

if (-not (Test-Path $questionsPath)) {
    throw "Questions specification not found at: $questionsPath"
}
if (-not (Test-Path $answersPath)) {
    throw "Faculty answers key not found at: $answersPath. Run generate-answers.ps1 first."
}

$questions = Get-Content -Path $questionsPath -Raw | ConvertFrom-Json
$allAnswers = Get-Content -Path $answersPath -Raw | ConvertFrom-Json
$groupAnswers = $allAnswers.groups."$GroupId"

if (-not $groupAnswers) {
    throw "Answers for Group $GroupId not found in answers.json."
}

# 2. Resolve Student Answers
$studentAnswers = @{}
if ($SubmissionPath -and (Test-Path $SubmissionPath)) {
    $rawSubmission = Get-Content -Path $SubmissionPath -Raw | ConvertFrom-Json
    foreach ($prop in $rawSubmission.PSObject.Properties) {
        $studentAnswers[$prop.Name] = $prop.Value
    }
} elseif ($AnswerMap) {
    foreach ($k in $AnswerMap.Keys) {
        $studentAnswers[$k] = $AnswerMap[$k]
    }
} else {
    Write-Host "No automated submission file provided. Reading from submission.json if available..." -ForegroundColor Yellow
    $defaultSubmission = "$PSScriptRoot\..\student\submission.json"
    if (Test-Path $defaultSubmission) {
        $rawSubmission = Get-Content -Path $defaultSubmission -Raw | ConvertFrom-Json
        foreach ($prop in $rawSubmission.PSObject.Properties) {
            $studentAnswers[$prop.Name] = $prop.Value
        }
    }
}

Write-Host "=================================================================" -ForegroundColor Cyan
Write-Host "  AEGIS TECHNOLOGIES LAB-01 — AUTOMATED ASSESSMENT VALIDATOR" -ForegroundColor Cyan
Write-Host "  Evaluation Target: Group $GroupId | Total Marks: 100" -ForegroundColor Cyan
Write-Host "=================================================================" -ForegroundColor Cyan

$totalScore = 0
$maxScore = 100
$evaluations = [System.Collections.Generic.List[PSCustomObject]]::new()

function Normalize-String {
    param([string]$inputStr)
    if ([string]::IsNullOrWhiteSpace($inputStr)) { return "" }
    return $inputStr.Trim().ToLowerInvariant()
}

foreach ($q in $questions) {
    $qId = $q.id
    $qMarks = [int]$q.marks
    $earned = 0
    $feedback = "Incorrect"
    $studentVal = $studentAnswers[$qId]
    $groundTruth = $groupAnswers.$qId

    if ($null -eq $studentVal) {
        $feedback = "No submission provided"
    } else {
        switch ($q.validationType) {
            "exact_case_insensitive" {
                $normStudent = Normalize-String ([string]$studentVal)
                $normTruth = Normalize-String ([string]$groundTruth)
                if ($normStudent -eq $normTruth) {
                    $earned = $qMarks
                    $feedback = "Correct"
                }
            }
            "exact_filename" {
                $rawStudent = [string]$studentVal
                $fileNameOnly = [System.IO.Path]::GetFileName($rawStudent)
                $normStudent = Normalize-String $fileNameOnly
                $normTruth = Normalize-String ([System.IO.Path]::GetFileName([string]$groundTruth))
                if ($normStudent -eq $normTruth -or (Normalize-String $rawStudent) -eq $normTruth) {
                    $earned = $qMarks
                    $feedback = "Correct"
                }
            }
            "email_normalized" {
                $normStudent = Normalize-String ([string]$studentVal)
                $normTruth = Normalize-String ([string]$groundTruth)
                $validEmails = @($normTruth, "s.chen@aegis.corp.internal", "c.vaughn@aegis.corp.internal", "secops-lead-g$($GroupId)@aegis.corp.internal")
                if ($validEmails -contains $normStudent -or ($normStudent -match [regex]::Escape($normTruth))) {
                    $earned = $qMarks
                    $feedback = "Correct"
                }
            }
            "regex_or_build" {
                $normStudent = Normalize-String ([string]$studentVal)
                $isMatch = $false
                if ($groundTruth -is [System.Array]) {
                    foreach ($opt in $groundTruth) {
                        if ($normStudent -like "*$(Normalize-String $opt)*") { $isMatch = $true; break }
                    }
                } else {
                    if ($normStudent -like "*$(Normalize-String ([string]$groundTruth))*") { $isMatch = $true }
                }
                if ($isMatch) {
                    $earned = $qMarks
                    $feedback = "Correct"
                }
            }
            "architecture" {
                $normStudent = Normalize-String ([string]$studentVal)
                $isMatch = $false
                foreach ($val in @("64", "64-bit", "x64", "amd64", "x86_64")) {
                    if ($normStudent -eq $val -or ($normStudent -like "*$val*")) { $isMatch = $true; break }
                }
                if ($isMatch) {
                    $earned = $qMarks
                    $feedback = "Correct"
                }
            }
            "set_match" {
                # Q06: User accounts
                $studentAccounts = @()
                if ($studentVal -is [System.Array]) {
                    $studentAccounts = $studentVal
                } else {
                    $studentAccounts = ([string]$studentVal -split '[,;\s]+') | Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
                }
                $normStudentSet = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::InvariantCultureIgnoreCase)
                foreach ($acc in $studentAccounts) { $normStudentSet.Add((Normalize-String $acc)) | Out-Null }
                
                $truthSet = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::InvariantCultureIgnoreCase)
                foreach ($acc in $groundTruth) { $truthSet.Add((Normalize-String $acc)) | Out-Null }
                
                $matchCount = 0
                foreach ($item in $truthSet) {
                    if ($normStudentSet.Contains($item)) { $matchCount++ }
                }
                
                if ($matchCount -ge 6) {
                    $earned = 10
                    $feedback = "Correct (All 6 synthetic accounts matched)"
                } elseif ($matchCount -ge 4) {
                    $earned = 7
                    $feedback = "Partial Credit ($($matchCount)/6 accounts matched)"
                } elseif ($matchCount -ge 2) {
                    $earned = 4
                    $feedback = "Partial Credit ($($matchCount)/6 accounts matched)"
                } else {
                    $earned = 0
                    $feedback = "Incorrect ($($matchCount)/6 accounts matched)"
                }
            }
            "ipv4_address" {
                $normStudent = Normalize-String ([string]$studentVal)
                $normTruth = Normalize-String ([string]$groundTruth)
                if ($normStudent -eq $normTruth -or ($normStudent -like "*$normTruth*")) {
                    $earned = $qMarks
                    $feedback = "Correct"
                }
            }
            default {
                $normStudent = Normalize-String ([string]$studentVal)
                $normTruth = Normalize-String ([string]$groundTruth)
                if ($normStudent -eq $normTruth) {
                    $earned = $qMarks
                    $feedback = "Correct"
                }
            }
        }
    }

    $totalScore += $earned
    $evalObj = [PSCustomObject]@{
        QuestionId = $qId
        Title      = $q.title
        MarksAwarded = $earned
        MarksMax   = $qMarks
        Result     = if ($earned -eq $qMarks) { "PASS" } elseif ($earned -gt 0) { "PARTIAL" } else { "FAIL" }
        Feedback   = $feedback
        Submitted  = if ($studentVal) { [string]$studentVal } else { "<EMPTY>" }
    }
    $evaluations.Add($evalObj)

    $color = if ($evalObj.Result -eq "PASS") { "Green" } elseif ($evalObj.Result -eq "PARTIAL") { "Yellow" } else { "Red" }
    Write-Host "  [$($evalObj.Result)] $qId ($($q.title)): $earned / $qMarks Marks — $feedback" -ForegroundColor $color
}

$percentage = [math]::Round(($totalScore / $maxScore) * 100, 1)
$grade = if ($percentage -ge 90) { "Distinction" } elseif ($percentage -ge 75) { "Proficient" } elseif ($percentage -ge 70) { "Pass" } else { "Needs Remediation" }

Write-Host "`n-----------------------------------------------------------------" -ForegroundColor Cyan
Write-Host "  FINAL SCORE: $totalScore / $maxScore ($percentage%)" -ForegroundColor $(if ($percentage -ge 70) { "Green" } else { "Red" })
Write-Host "  GRADE BAND:  $grade" -ForegroundColor $(if ($percentage -ge 70) { "Green" } else { "Red" })
Write-Host "  STATUS:      $(if ($percentage -ge 70) { 'PASS' } else { 'FAIL' })" -ForegroundColor $(if ($percentage -ge 70) { 'Green' } else { 'Red' })
Write-Host "-----------------------------------------------------------------" -ForegroundColor Cyan

# Output Structured Report if requested
$reportData = @{
    labId        = "LAB-01"
    groupId      = $GroupId
    timestamp    = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ss")
    totalScore   = $totalScore
    maxScore     = $maxScore
    percentage   = $percentage
    grade        = $grade
    passed       = ($percentage -ge 70)
    evaluations  = $evaluations
}

if ($ReportPath) {
    $reportData | ConvertTo-Json -Depth 5 | Set-Content -Path $ReportPath -Force
    Write-Host "Validation report saved to: $ReportPath" -ForegroundColor Cyan
}

if ($percentage -ge 70) { exit 0 } else { exit 1 }
