# Windows Fundamentals & Command Line Reference Guide

This reference guide provides a quick comparison of essential Windows administration commands across **Command Prompt (`cmd.exe`)** and **PowerShell (`powershell.exe`)**.

---

## 1. System Information & Identity

| Purpose | Command Prompt (CMD) | PowerShell |
| :--- | :--- | :--- |
| Current User & Groups | `whoami /all` | `whoami /all` or `[System.Security.Principal.WindowsIdentity]::GetCurrent()` |
| Computer Hostname | `hostname` | `$env:COMPUTERNAME` or `hostname` |
| Detailed System Specs | `systeminfo` | `Get-ComputerInfo` |
| Windows Version GUI | `winver` | `winver` |
| System Information GUI | `msinfo32` | `msinfo32` |

---

## 2. Filesystem & Directory Navigation

| Purpose | Command Prompt (CMD) | PowerShell |
| :--- | :--- | :--- |
| Print Working Directory | `cd` | `Get-Location` (alias: `pwd`) |
| Change Directory | `cd <path>` | `Set-Location <path>` (alias: `cd`) |
| List Directory Contents | `dir` | `Get-ChildItem` (aliases: `dir`, `ls`, `gci`) |
| List Hidden & System Files | `dir /a` or `dir /a:h` | `Get-ChildItem -Force -Hidden` |
| Recursive Directory Listing | `dir /s /b` | `Get-ChildItem -Recurse` |
| Inspect File Attributes | `attrib <file>` | `(Get-Item <file>).Attributes` |
| Toggle Hidden Attribute | `attrib +h <file>` / `attrib -h <file>` | `(Get-Item <file>).Attributes = 'Hidden'` |
| Read File Content | `type <file>` | `Get-Content <file>` (alias: `cat`, `type`) |
| Search Inside Text | `findstr /i "string" <file>` | `Select-String -Pattern "string" <file>` |

---

## 3. Local Users & Groups

| Purpose | Command Prompt (CMD) | PowerShell |
| :--- | :--- | :--- |
| List Local Users | `net user` | `Get-LocalUser` |
| View Specific User Details | `net user <username>` | `Get-LocalUser -Name <username> \| Format-List *` |
| List Local Groups | `net localgroup` | `Get-LocalGroup` |
| View Members of a Group | `net localgroup <groupname>` | `Get-LocalGroupMember -Group <groupname>` |

---

## 4. Processes & Windows Services

| Purpose | Command Prompt (CMD) | PowerShell |
| :--- | :--- | :--- |
| List Running Processes | `tasklist` | `Get-Process` (alias: `ps`, `gps`) |
| Filter Process by Name | `tasklist /fi "imagename eq <name>"` | `Get-Process -Name <name>` |
| Task Manager GUI | `taskmgr` | `taskmgr` |
| Query All Services | `net start` or `sc query` | `Get-Service` (alias: `gsv`) |
| Query Specific Service | `sc query <service_name>` | `Get-Service -Name <service_name>` |
| Services Management GUI | `services.msc` | `services.msc` |

---

## 5. Environment Variables & System Configuration

| Purpose | Command Prompt (CMD) | PowerShell |
| :--- | :--- | :--- |
| View All Environment Variables | `set` | `Get-ChildItem env:` |
| View Specific Variable | `echo %VARIABLE_NAME%` | `$env:VARIABLE_NAME` |
| System Configuration GUI | `msconfig` | `msconfig` |
| Computer Management GUI | `compmgmt.msc` | `compmgmt.msc` |
| Registry Editor GUI | `regedit` | `regedit` |

---

## 6. Networking Configuration

| Purpose | Command Prompt (CMD) | PowerShell |
| :--- | :--- | :--- |
| Basic IP Configuration | `ipconfig` | `Get-NetIPAddress` |
| Full Network Adapter Specs | `ipconfig /all` | `Get-NetIPConfiguration` |
| Active Network Connections | `netstat -ano` | `Get-NetTCPConnection` |
| DNS Lookup | `nslookup <domain>` | `Resolve-DnsName <domain>` |
| Ping Network Host | `ping <host>` | `Test-Connection <host>` |

---

## 7. Permissions & Access Control (NTFS)

| Purpose | Command Prompt (CMD) | PowerShell |
| :--- | :--- | :--- |
| View File/Folder ACLs | `icacls <path>` | `Get-Acl <path> \| Format-List` |
| Grant Read Permission | `icacls <path> /grant <user>:(R)` | `Set-Acl` |
| Remove Inherited Permissions | `icacls <path> /inheritance:r` | `Set-Acl` |
