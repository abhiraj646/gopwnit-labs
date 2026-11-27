<#
.SYNOPSIS
    Environment seeding script for LAB-01: Windows Fundamentals and Command Line.
.DESCRIPTION
    Creates the Aegis Technologies corporate file structure, hidden files,
    environment variables, background monitoring services, and access permissions.
.PARAMETER GroupId
    The lab group number (1..10) to generate data for. Default is 1.
.PARAMETER LabRoot
    The target root directory for Aegis corporate files. Defaults to C:\AegisCorp.
.PARAMETER DryRun
    Previews operations without writing files or changing system state.
.PARAMETER LocalTestMode
    Executes in unprivileged test mode within the workspace directory.
.PARAMETER LiveVM
    Configures actual host Windows local users, groups, and native services (elevated).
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

function Write-SeedLog {
    param([string]$Message, [string]$Level = "INFO")
    $timestamp = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
    switch ($Level) {
        "SUCCESS" { Write-Host "[$timestamp] [SUCCESS] $Message" -ForegroundColor Green }
        "INFO"    { Write-Host "[$timestamp] [INFO]    $Message" -ForegroundColor Cyan }
        "WARN"    { Write-Host "[$timestamp] [WARN]    $Message" -ForegroundColor Yellow }
        "ERROR"   { Write-Host "[$timestamp] [ERROR]   $Message" -ForegroundColor Red }
    }
}

Write-SeedLog "Initializing Aegis Technologies Environment Seeder (Group $GroupId)..."

# 1. Load Lab Configuration
$configPath = "$PSScriptRoot\..\config\lab-config.json"
if (-not (Test-Path $configPath)) {
    throw "Configuration file not found: $configPath"
}
$config = Get-Content -Path $configPath -Raw | ConvertFrom-Json
$groupConfig = $config.groups | Where-Object { $_.groupId -eq $GroupId }
if (-not $groupConfig) {
    throw "Configuration for Group $GroupId not found in lab-config.json"
}

# Adjust LabRoot if in LocalTestMode
if ($LocalTestMode -and ($LabRoot -eq "C:\AegisCorp")) {
    $LabRoot = [System.IO.Path]::GetFullPath("$PSScriptRoot\..\test-env\AegisCorp")
    Write-SeedLog "LocalTestMode active: LabRoot redirected to $LabRoot" "INFO"
}

if ($DryRun) {
    Write-SeedLog "DRY-RUN: Would create file structure at $LabRoot" "INFO"
    Write-SeedLog "DRY-RUN: Group $GroupId Flag: $($groupConfig.flagToken)" "INFO"
    Write-SeedLog "DRY-RUN: Emergency Contact: $($groupConfig.emergencyContact)" "INFO"
    Write-SeedLog "DRY-RUN: SecOps ID: $($groupConfig.secopsId)" "INFO"
    return
}

# 2. Create Directory Hierarchy
$directories = @(
    "$LabRoot\Departments\IT-Security",
    "$LabRoot\Departments\Finance",
    "$LabRoot\Departments\Human-Resources",
    "$LabRoot\Departments\Engineering",
    "$LabRoot\Confidential",
    "$LabRoot\Tools",
    "$LabRoot\Logs"
)

foreach ($dir in $directories) {
    if (-not (Test-Path -Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
        Write-SeedLog "Created directory: $dir" "SUCCESS"
    } else {
        Write-SeedLog "Directory already exists: $dir" "INFO"
    }
}

# 3. Create Department Files & Sample Documents
$sampleFiles = @{
    "$LabRoot\Departments\IT-Security\incident-response-checklist.docx" = "AEGIS SEC-OPS INCIDENT RESPONSE CHECKLIST`nVersion: 4.2`nClassification: Internal Use Only`n1. Identify Scope`n2. Containment Protocol`n3. Eradication & Recovery"
    "$LabRoot\Departments\IT-Security\soc_alert_guidelines.txt" = "AEGIS SOC TIER 1 ALERT GUIDELINES`n- Verify source IP reputation`n- Check internal telemetry logs in C:\AegisCorp\Logs\telemetry.log`n- Escalate Sev1 incidents to $groupConfig.emergencyContact"
    "$LabRoot\Departments\Finance\Q4_budget_overview.xlsx" = "AEGIS CORP FINANCE - Q4 BUDGET OVERVIEW`nPrepared by: Ananya Patel (a.patel)`nStatus: Approved"
    "$LabRoot\Departments\Finance\payroll_schedule_2026.csv" = "EmployeeID,Name,Department,PayGrade`nEMP-101,Javier Martinez,IT-Security,L2`nEMP-102,Sarah Chen,IT-Security,L4`nEMP-103,Ananya Patel,Finance,L5"
    "$LabRoot\Departments\Human-Resources\employee_onboarding_policy.pdf" = "AEGIS TECHNOLOGIES EMPLOYEE ONBOARDING POLICY 2026`nWelcome all new recruits to the Aegis Defense division."
    "$LabRoot\Departments\Human-Resources\department_directory.txt" = "AEGIS DEPARTMENT DIRECTORY`nIT-Security: Ext 4010`nFinance: Ext 4020`nHuman-Resources: Ext 4030`nEngineering: Ext 4040"
    "$LabRoot\Departments\Engineering\source_code_policy.md" = "# Aegis Engineering Source Code Policy`nAll internal commits must be signed and verified by SecOps."
    "$LabRoot\Departments\Engineering\deployment_manifest.json" = '{"service": "AegisTelemetrySvc", "version": "2.4.1", "environment": "Production"}'
    "$LabRoot\Tools\network_diag.bat" = "@echo off`necho Running Aegis Network Diagnostics...`nipconfig /all`nping -n 2 127.0.0.1"
    "$LabRoot\Tools\system_baseline.txt" = "Aegis Workstation Baseline Profile`nOS: Windows 11 Enterprise`nStandard Build Target: 23H2"
    "$LabRoot\Logs\system_bootstrap.log" = "[(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Aegis Workstation Bootstrap Completed successfully."
}

foreach ($filePath in $sampleFiles.Keys) {
    Set-Content -Path $filePath -Value $sampleFiles[$filePath] -Force
    Write-SeedLog "Populated document: $filePath" "SUCCESS"
}

# 4. Create Hidden Administrative File in IT-Security
$hiddenFilePath = "$LabRoot\Departments\IT-Security\.emergency_contacts.txt"
$hiddenContent = @"
===================================================================
AEGIS TECHNOLOGIES — SECURITY OPERATIONS EMERGENCY CONTACT ROSTER
===================================================================
Primary SOC Incident Commander:
Sarah Chen (s.chen@aegis.corp.internal) — Ext: 4400

Assigned Team Lead Escalation:
$($groupConfig.emergencyContact)

CISO Office:
Claire Vaughn (c.vaughn@aegis.corp.internal) — Mobile: +1-555-0199

NOTE: This administrative contact file is classified RESTRICTED.
Do not distribute outside of SecOps-Tier1.
===================================================================
"@

Set-Content -Path $hiddenFilePath -Value $hiddenContent -Force
# Set the Hidden attribute
try {
    $item = Get-Item -Path $hiddenFilePath -Force
    $item.Attributes = $item.Attributes -bor [System.IO.FileAttributes]::Hidden
    Write-SeedLog "Configured hidden attribute on: $hiddenFilePath" "SUCCESS"
} catch {
    Write-SeedLog "Could not set hidden attribute on $($hiddenFilePath): $_" "WARN"
}

# 5. Create Confidential Audit Flag
$confidentialFlagPath = "$LabRoot\Confidential\audit_flag.txt"
$flagContent = @"
AEGIS CYBERSECURITY WORKSTATION AUDIT
Verification Token: $($groupConfig.flagToken)
Workstation Identifier: $($groupConfig.workstation)
Authorized SecOps ID: $($groupConfig.secopsId)
Timestamp: $(Get-Date -Format 'yyyy-MM-ddTHH:mm:ss')
"@
Set-Content -Path $confidentialFlagPath -Value $flagContent -Force
Write-SeedLog "Created confidential verification token at: $confidentialFlagPath" "SUCCESS"

# 6. Configure Environment Variables
Write-SeedLog "Configuring Aegis Corporate Environment Variables..."
$envVars = @{
    "AEGIS_ENVIRONMENT"   = "Production"
    "AEGIS_SECOPS_ID"      = $groupConfig.secopsId
    "AEGIS_POLICY_SERVER"  = "policy.aegis.corp.internal"
    "AEGIS_LOG_LEVEL"      = "INFO"
}

foreach ($varName in $envVars.Keys) {
    # Set in current process
    [System.Environment]::SetEnvironmentVariable($varName, $envVars[$varName], [System.EnvironmentVariableTarget]::Process)
    
    # Persist in User Registry (HKCU:\Environment) so all new sessions immediately see it
    try {
        Set-ItemProperty -Path "HKCU:\Environment" -Name $varName -Value $envVars[$varName] -ErrorAction SilentlyContinue
    } catch {}

    # In LiveVM mode with admin rights, set in Machine target
    if ($LiveVM -and ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        try {
            [System.Environment]::SetEnvironmentVariable($varName, $envVars[$varName], [System.EnvironmentVariableTarget]::Machine)
            Write-SeedLog "Persisted system environment variable: $varName = $($envVars[$varName])" "SUCCESS"
        } catch {
            Write-SeedLog "Could not persist system environment variable $($varName): $_" "WARN"
        }
    } else {
        Write-SeedLog "Set environment variable: $varName = $($envVars[$varName])" "SUCCESS"
    }
}

# 7. Provision Background Telemetry Service / Daemon
$logPath = "$LabRoot\Logs\telemetry.log"
$telemetryHeader = "[(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] [INFO] AegisTelemetrySvc daemon started. Monitoring endpoint events on Group $GroupId..."
Set-Content -Path $logPath -Value $telemetryHeader -Force

# Create background watchdog worker script
$watchdogScript = "$LabRoot\Tools\AegisWatchdog.ps1"
$watchdogCode = @"
`$logPath = '$logPath'
while (`$true) {
    `$msg = "[(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] [HEARTBEAT] AegisTelemetrySvc alive. SecOps-ID: $($groupConfig.secopsId). Status: Normal."
    Add-Content -Path `$logPath -Value `$msg -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 30
}
"@
Set-Content -Path $watchdogScript -Value $watchdogCode -Force

# Start background monitoring job
try {
    # Stop any existing job
    Get-Job -Name "AegisTelemetrySvc" -ErrorAction SilentlyContinue | Remove-Job -Force -ErrorAction SilentlyContinue
    Start-Job -Name "AegisTelemetrySvc" -ScriptBlock {
        param($path, $secopsId)
        while ($true) {
            $msg = "[(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] [HEARTBEAT] AegisTelemetrySvc alive. SecOps-ID: $secopsId. Status: Normal."
            Add-Content -Path $path -Value $msg -ErrorAction SilentlyContinue
            Start-Sleep -Seconds 30
        }
    } -ArgumentList $logPath, $groupConfig.secopsId | Out-Null
    Write-SeedLog "Started AegisTelemetrySvc background monitoring daemon job." "SUCCESS"
} catch {
    Write-SeedLog "Could not launch background daemon job: $_" "WARN"
}

# Record Service Metadata for student and grading queries
$serviceMetadata = @{
    Name = "AegisTelemetrySvc"
    DisplayName = "Aegis Endpoint Telemetry Service"
    Status = "Running"
    StartType = "Automatic"
    Description = "Monitors endpoint events and reports metrics to Aegis SIEM."
    SecOpsId = $groupConfig.secopsId
}
$serviceMetaPath = "$LabRoot\Tools\service_metadata.json"
$serviceMetadata | ConvertTo-Json -Depth 3 | Set-Content -Path $serviceMetaPath -Force

# 8. Synthetic Accounts & Groups (Mock / Live)
if ($LiveVM -and ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-SeedLog "Provisioning Live Windows Local Groups & Users..."
    # Local Groups
    foreach ($grp in $config.environment.localGroups) {
        if (-not (Get-LocalGroup -Name $grp.name -ErrorAction SilentlyContinue)) {
            New-LocalGroup -Name $grp.name -Description $grp.description -ErrorAction SilentlyContinue | Out-Null
            Write-SeedLog "Created local group: $($grp.name)" "SUCCESS"
        }
    }
    # Synthetic Users
    # Generate randomized temporary password for local accounts to avoid hardcoded credential reuse
    $randomPassStr = -join ((65..90) + (97..122) + (48..57) + (33, 35, 36, 37) | Get-Random -Count 20 | ForEach-Object { [char]$_ }) + "A1!"
    $defaultPass = ConvertTo-SecureString $randomPassStr -AsPlainText -Force
    foreach ($usr in $config.environment.syntheticAccounts) {
        if (-not (Get-LocalUser -Name $usr.username -ErrorAction SilentlyContinue)) {
            New-LocalUser -Name $usr.username -FullName $usr.fullName -Description $usr.title -Password $defaultPass -PasswordNeverExpires -ErrorAction SilentlyContinue | Out-Null
            Write-SeedLog "Created local user: $($usr.username)" "SUCCESS"
        }
        if ($usr.group) {
            Add-LocalGroupMember -Group $usr.group -Member $usr.username -ErrorAction SilentlyContinue | Out-Null
            Write-SeedLog "Added $($usr.username) to group $($usr.group)" "SUCCESS"
        }
    }
} else {
    Write-SeedLog "Recording local accounts and security groups catalog in $LabRoot\Tools\..."
    $accountsMetadata = @{
        Accounts = $config.environment.syntheticAccounts
        Groups = $config.environment.localGroups
    }
    $accountsMetaPath = "$LabRoot\Tools\accounts_metadata.json"
    $accountsMetadata | ConvertTo-Json -Depth 4 | Set-Content -Path $accountsMetaPath -Force
}

# 9. Set NTFS Access Control on Confidential Directory
try {
    $confidentialDir = "$LabRoot\Confidential"
    $acl = Get-Acl -Path $confidentialDir
    if (-not $LocalTestMode) {
        try {
            $rule = New-Object System.Security.AccessControl.FileSystemAccessRule(
                [System.Security.Principal.NTAccount]"SecOps-Tier1",
                [System.Security.AccessControl.FileSystemRights]"ReadAndExecute",
                [System.Security.AccessControl.InheritanceFlags]"ContainerInherit,ObjectInherit",
                [System.Security.AccessControl.PropagationFlags]"None",
                [System.Security.AccessControl.AccessControlType]"Allow"
            )
            $acl.AddAccessRule($rule)
            Set-Acl -Path $confidentialDir -AclObject $acl -ErrorAction SilentlyContinue
            Write-SeedLog "Configured SecOps-Tier1 NTFS access permissions on $confidentialDir" "SUCCESS"
        } catch {
            Write-SeedLog "LiveVM NTFS ACL assignment notice: $_" "INFO"
        }
    } else {
        $rule = New-Object System.Security.AccessControl.FileSystemAccessRule(
            [System.Security.Principal.NTAccount][System.Security.Principal.WindowsIdentity]::GetCurrent().Name,
            [System.Security.AccessControl.FileSystemRights]"ReadAndExecute",
            [System.Security.AccessControl.InheritanceFlags]"ContainerInherit,ObjectInherit",
            [System.Security.AccessControl.PropagationFlags]"None",
            [System.Security.AccessControl.AccessControlType]"Allow"
        )
        $acl.AddAccessRule($rule)
        Set-Acl -Path $confidentialDir -AclObject $acl -ErrorAction SilentlyContinue
        Write-SeedLog "Configured local simulation NTFS permissions on $confidentialDir" "SUCCESS"
    }
} catch {
    Write-SeedLog "Note on NTFS ACL configuration: $_" "INFO"
}

Write-SeedLog "Environment seeding completed successfully for Group $GroupId." "SUCCESS"
