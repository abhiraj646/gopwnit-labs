# LAB-01: Windows Fundamentals and Command Line — Faculty Deployment Guide

## 1. Prerequisites & System Requirements

- **Operating System**: Windows 11 Pro / Enterprise (or Windows Server 2022 Desktop Experience).
- **PowerShell**: Version 5.1 or PowerShell 7+ with Script Execution Policy set to `RemoteSigned` or `Bypass`.
- **Administrative Privileges**: Required for Live VM deployment (`setup.ps1 -LiveVM`). Not required for `-LocalTestMode`.
- **Disk Space**: Minimum 2.0 GB free disk space on system volume (`C:\`).

---

## 2. Parameterized Deployment

The lab automation suite supports multi-group deployments (Groups 1 through 10):

### Standard Automated Provisioning:
Open an elevated PowerShell prompt on the target lab virtual machine and execute:
```powershell
# Deploy for Group 01 in Live VM mode
powershell.exe -ExecutionPolicy Bypass -File .\scripts\setup.ps1 -GroupId 1 -LiveVM
```

### Supported Parameters:
- `-GroupId <1..10>`: Selects the group profile from `config/lab-config.json` (Default: `1`).
- `-LabRoot <string>`: Overrides target corporate folder (Default: `C:\AegisCorp`).
- `-DryRun`: Previews actions and changes without writing to disk or altering accounts.
- `-LocalTestMode`: Safe developer mode that simulates accounts, services, and directories inside the local repository workspace without administrative elevation.
- `-LiveVM`: Configures the host OS directly (creates local user accounts, local groups, real Windows service, and registry keys).

---

## 3. Post-Deployment Verification

After running `setup.ps1`, verify system readiness:
```powershell
powershell.exe -ExecutionPolicy Bypass -File .\scripts\health-check.ps1 -GroupId 1
```
All checks should report `[PASS]`.

Next, dynamically generate or refresh the answer key:
```powershell
powershell.exe -ExecutionPolicy Bypass -File .\scripts\generate-answers.ps1 -GroupId 1
```
This inspects the live machine and updates `faculty/answers.json`.

---

## 4. Student Distribution Package

Before granting access to students:
1. Ensure `faculty/` directory is **NOT** present in the student's accessible user profile or path.
2. Grant student credentials (`j.martinez` with assigned temporary password).
3. Provide the student folder:
   - `student/introduction.md`
   - `student/scenario.md`
   - `student/learning-objectives.md`
   - `student/tasks.md`
   - `student/questions.json`
   - `student/hints.json`
   - `student/command-reference.md`
   - `scripts/validate.ps1` (for self-checking)

---

## 5. Lab Teardown & Reset

To reset the workstation between student cohorts:
```powershell
# Reset to clean baseline
powershell.exe -ExecutionPolicy Bypass -File .\scripts\reset.ps1 -GroupId 1

# Complete teardown (removes all corporate files, accounts, and services)
powershell.exe -ExecutionPolicy Bypass -File .\scripts\cleanup.ps1 -GroupId 1
```
