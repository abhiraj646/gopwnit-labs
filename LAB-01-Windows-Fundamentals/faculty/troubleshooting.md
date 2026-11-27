# LAB-01: Windows Fundamentals and Command Line — Troubleshooting Guide

This guide assists instructors and lab administrators in diagnosing and resolving common student difficulties and operational environment anomalies.

---

## 1. Common Student Issues & Instructor Interventions

### Issue A: "I can't see the hidden file in IT-Security"
- **Cause**: Student is running standard `dir` or looking in File Explorer without enabling "Hidden items".
- **Intervention**: Direct the student to review Task 04. Remind them of the `/a` switch in CMD (`dir /a`) or `-Force` in PowerShell (`Get-ChildItem -Force`).

### Issue B: "net user fails with System Error 5"
- **Cause**: Student attempted to run `net user <username> /add` or modify an account without administrative privileges.
- **Intervention**: Explain that standard security analysts inspect accounts (`net user` without `/add`) rather than modifying system accounts.

### Issue C: "Powershell script execution is disabled on this system"
- **Cause**: Windows ExecutionPolicy is set to `Restricted`.
- **Intervention**:
  Launch PowerShell bypassing the restriction for the current process:
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\scripts\validate.ps1
  ```

### Issue D: "icacls output is confusing or truncated"
- **Cause**: Student is unfamiliar with inheritance flags (`(I)`, `(OI)`, `(CI)`).
- **Intervention**: Explain that `(OI)` means Object Inherit, `(CI)` means Container Inherit, and `(R)` means Read-only. Show them how to look specifically for the group name `SecOps-Tier1`.

---

## 2. Environment Diagnostic Checklist

When a workstation behaves unexpectedly, execute the following triage commands:

1. **Check Directory Integrity**:
   ```powershell
   Test-Path C:\AegisCorp\Departments\IT-Security\.emergency_contacts.txt
   Test-Path C:\AegisCorp\Confidential\audit_flag.txt
   ```

2. **Check Environment Variables**:
   ```powershell
   Get-ChildItem env:AEGIS*
   ```
   If missing, re-run `setup.ps1` or run:
   ```powershell
   [System.Environment]::SetEnvironmentVariable("AEGIS_SECOPS_ID", "SEC-2026-G1-8812", "Machine")
   ```

3. **Check Service Status**:
   ```powershell
   Get-Service -Name "AegisTelemetrySvc" -ErrorAction SilentlyContinue
   ```

4. **Run Built-in Diagnostics**:
   ```powershell
   .\scripts\health-check.ps1
   ```
