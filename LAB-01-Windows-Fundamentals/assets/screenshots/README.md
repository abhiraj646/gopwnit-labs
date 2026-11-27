# Laboratory Visual Landmarks & Screenshots Guide

This directory stores reference screenshot metadata and graphical landmarks corresponding to Windows 11 tasks in LAB-01:

## Visual Landmarks Reference Table

| Figure | Associated Task | Target Interface | Expected Visual Elements |
| :--- | :--- | :--- | :--- |
| `fig01_winver.png` | Task 02 | `winver.exe` Dialog | Windows 11 Enterprise logo, Version 23H2 (OS Build 22631.x), Licensed user Javier Martinez. |
| `fig02_systeminfo.png` | Task 02 | Windows Terminal (CMD) | `systeminfo` command output highlighting Host Name (`AEGIS-WS-01`), OS Configuration, and Hotfix list. |
| `fig03_explorer_hidden.png` | Task 04 | File Explorer (IT-Security) | File Explorer ribbon with "Hidden items" checked; `.emergency_contacts.txt` shown with dimmed icon. |
| `fig04_cmd_attrib.png` | Task 04 | Windows Terminal (CMD) | `attrib .emergency_contacts.txt` displaying the `A   H        ` attribute flags. |
| `fig05_services_msc.png` | Task 06 | `services.msc` MMC | `Aegis Endpoint Telemetry Service` highlighted, Status: Running, Startup Type: Automatic. |
| `fig06_taskmgr_processes.png` | Task 06 | Task Manager | Details tab showing `powershell.exe` background worker process associated with Aegis Watchdog. |
| `fig07_env_vars.png` | Task 07 | Windows Terminal (PowerShell) | `Get-ChildItem env:AEGIS*` displaying `AEGIS_ENVIRONMENT` and `AEGIS_SECOPS_ID`. |
| `fig08_icacls_permissions.png` | Task 09 | Windows Terminal (CMD) | `icacls C:\AegisCorp\Confidential` displaying `AEGIS-CORP\SecOps-Tier1:(OI)(CI)(RX)` permissions. |
| `fig09_validator_pass.png` | Task 10 | Windows Terminal (PowerShell) | `validate.ps1` output showing 12/12 PASS, Final Score: 100/100, Grade: Distinction. |
