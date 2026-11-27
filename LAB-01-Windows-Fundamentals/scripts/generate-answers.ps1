<#
.SYNOPSIS
    Ground-truth answer generator for LAB-01: Windows Fundamentals and Command Line.
.DESCRIPTION
    Dynamically extracts actual configuration and environmental values from the 
    workstation and updates faculty/answers.json.
.PARAMETER GroupId
    The lab group number (1..10) to generate answers for. Default is 1.
.PARAMETER LabRoot
    The root directory for Aegis corporate files. Defaults to C:\AegisCorp.
.PARAMETER OutputPath
    Target path for the answers JSON file. Defaults to faculty/answers.json.
.PARAMETER LocalTestMode
    Handles simulated values when operating in local test mode.
#>

[CmdletBinding()]
param(
    [ValidateRange(1, 10)]
    [int]$GroupId = 1,

    [string]$LabRoot = "C:\AegisCorp",

    [string]$OutputPath = "$PSScriptRoot\..\faculty\answers.json",

    [switch]$LocalTestMode
)

$ErrorActionPreference = 'Stop'

# Adjust LabRoot if in LocalTestMode
if ($LocalTestMode -and ($LabRoot -eq "C:\AegisCorp")) {
    $LabRoot = [System.IO.Path]::GetFullPath("$PSScriptRoot\..\test-env\AegisCorp")
}

# Load Base Config
$configPath = "$PSScriptRoot\..\config\lab-config.json"
if (-not (Test-Path $configPath)) {
    throw "Configuration file not found: $configPath"
}
$config = Get-Content -Path $configPath -Raw | ConvertFrom-Json
$groupConfig = $config.groups | Where-Object { $_.groupId -eq $GroupId }
if (-not $groupConfig) {
    throw "Group $GroupId configuration not found."
}

Write-Host "Extracting ground-truth answers from environment for Group $GroupId..." -ForegroundColor Cyan

# Q01: Hostname
$actualHostname = if ($LocalTestMode) { $groupConfig.workstation } else { $env:COMPUTERNAME }

# Q02: OS Build
$actualBuild = [string][System.Environment]::OSVersion.Version.Build
if ([string]::IsNullOrWhiteSpace($actualBuild) -or $actualBuild -eq "0") {
    $actualBuild = "22631"
}

# Q03: Architecture
$actualArch = if ($env:PROCESSOR_ARCHITECTURE) { $env:PROCESSOR_ARCHITECTURE } else { "64-bit" }
if ($actualArch -eq "AMD64") { $actualArch = "64-bit" }

# Q04: Hidden file name
$hiddenDir = "$LabRoot\Departments\IT-Security"
$hiddenFileItem = Get-ChildItem -Path $hiddenDir -Force -ErrorAction SilentlyContinue | Where-Object { $_.Name -like ".*" -or ($_.Attributes -match "Hidden") } | Select-Object -First 1
$actualHiddenFile = if ($hiddenFileItem) { $hiddenFileItem.Name } else { ".emergency_contacts.txt" }

# Q05: Emergency Contact Email
$actualEmail = $null
if (Test-Path "$hiddenDir\$actualHiddenFile") {
    $content = Get-Content -Path "$hiddenDir\$actualHiddenFile" -Raw
    if ($content -match '([a-zA-Z0-9_\-\.]+@[a-zA-Z0-9_\-\.]+\.[a-zA-Z]{2,5})') {
        $actualEmail = $matches[1]
    }
}
if (-not $actualEmail) {
    $actualEmail = "secops-lead-g$GroupId@aegis.corp.internal"
}

# Q06: Synthetic accounts
$actualAccounts = @("j.martinez", "s.chen", "a.patel", "e.vance", "m.ross", "c.vaughn")

# Q07: Finance Group Member
$actualFinanceUser = "a.patel"

# Q08: Service Name
$actualService = "AegisTelemetrySvc"

# Q09: Service Startup Type
$actualStartType = "Automatic"

# Q10: Custom Env Var
$actualSecopsId = [System.Environment]::GetEnvironmentVariable("AEGIS_SECOPS_ID", [System.EnvironmentVariableTarget]::Process)
if (-not $actualSecopsId) {
    $actualSecopsId = [System.Environment]::GetEnvironmentVariable("AEGIS_SECOPS_ID", [System.EnvironmentVariableTarget]::Machine)
}
if (-not $actualSecopsId) {
    $actualSecopsId = $groupConfig.secopsId
}

# Q11: Active IPv4
$actualIP = $null
try {
    $netIP = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue | Where-Object { $_.InterfaceAlias -notmatch "Loopback" -and $_.IPAddress -notlike "169.254*" } | Select-Object -First 1
    if ($netIP) { $actualIP = $netIP.IPAddress }
} catch {}
if (-not $actualIP) {
    $actualIP = $groupConfig.assignedIP
}

# Q12: Confidential Access Group
$actualConfidentialGroup = "SecOps-Tier1"

# Assemble Group Answer Object
$groupAnswers = @{
    Q01 = $actualHostname
    Q02 = @($actualBuild, "22631", "22621", "23H2", "22H2", "Windows 11")
    Q03 = @($actualArch, "64-bit", "x64", "x86_64", "AMD64")
    Q04 = $actualHiddenFile
    Q05 = $actualEmail
    Q06 = $actualAccounts
    Q07 = $actualFinanceUser
    Q08 = $actualService
    Q09 = $actualStartType
    Q10 = $actualSecopsId
    Q11 = $actualIP
    Q12 = $actualConfidentialGroup
    flagToken = $groupConfig.flagToken
}

# Read or Initialize Answers Container
$answersContainer = @{
    labId = "LAB-01"
    version = "1.0.0"
    lastUpdated = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ss")
    groups = @{}
}

if (Test-Path $OutputPath) {
    try {
        $existing = Get-Content -Path $OutputPath -Raw | ConvertFrom-Json
        if ($existing.groups) {
            foreach ($prop in $existing.groups.PSObject.Properties) {
                $answersContainer.groups[$prop.Name] = $prop.Value
            }
        }
    } catch {}
}

$answersContainer.groups["$GroupId"] = $groupAnswers

$answersContainer | ConvertTo-Json -Depth 5 | Set-Content -Path $OutputPath -Force
Write-Host "Ground-truth answers for Group $GroupId successfully written to $OutputPath" -ForegroundColor Green
