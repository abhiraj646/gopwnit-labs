# LAB-01: Windows Fundamentals and Command Line — Official Faculty Solutions

## Confidential Notice
This document is strictly reserved for faculty instructors, teaching assistants, and authorized evaluators. Do not distribute to students.

---

## Detailed Solution Walkthrough

### Question 01: Workstation Hostname [5 Marks]
- **Target Value**: `AEGIS-WS-01` (or assigned group hostname e.g. `AEGIS-WS-0X`)
- **CMD Method**:
  ```cmd
  hostname
  ```
- **PowerShell Method**:
  ```powershell
  $env:COMPUTERNAME
  # or
  (Get-ComputerInfo).CsName
  ```
- **Explanation**: Returns the NetBIOS/DNS hostname assigned to the workstation.

---

### Question 02: Windows OS Version / Build Number [5 Marks]
- **Target Value**: `22631` (or `22621` / `23H2` / `22H2`)
- **CMD Method**:
  ```cmd
  systeminfo | findstr /B /C:"OS Version"
  ```
- **PowerShell Method**:
  ```powershell
  [System.Environment]::OSVersion.Version.Build
  # or
  (Get-ComputerInfo).OsBuildNumber
  ```
- **GUI Method**: `winver` dialog box.
- **Explanation**: Returns the kernel build number, confirming Windows 11 release specification.

---

### Question 03: System Architecture [5 Marks]
- **Target Value**: `64-bit` (or `x64` / `x86_64` / `AMD64`)
- **CMD Method**:
  ```cmd
  systeminfo | findstr /B /C:"System Type"
  # or
  echo %PROCESSOR_ARCHITECTURE%
  ```
- **PowerShell Method**:
  ```powershell
  (Get-ComputerInfo).OsArchitecture
  ```
- **Explanation**: Confirms whether the system executes in 64-bit address space.

---

### Question 04: Hidden File Identification [10 Marks]
- **Target Value**: `.emergency_contacts.txt`
- **CMD Method**:
  ```cmd
  cd C:\AegisCorp\Departments\IT-Security
  dir /a:h
  ```
- **PowerShell Method**:
  ```powershell
  Get-ChildItem -Path C:\AegisCorp\Departments\IT-Security -Force | Where-Object { $_.Attributes -match "Hidden" }
  ```
- **Explanation**: Standard directory listings filter out items with the `H` attribute. Using `dir /a` or `Get-ChildItem -Force` unmasks them.

---

### Question 05: Hidden Emergency Contact Email [10 Marks]
- **Target Value**: `secops-lead-g1@aegis.corp.internal` (parameterized per group)
- **CMD Method**:
  ```cmd
  type C:\AegisCorp\Departments\IT-Security\.emergency_contacts.txt
  ```
- **PowerShell Method**:
  ```powershell
  Get-Content C:\AegisCorp\Departments\IT-Security\.emergency_contacts.txt
  ```
- **Explanation**: Extracts plain text information from the discovered hidden configuration file.

---

### Question 06: Synthetic Employee Usernames [10 Marks]
- **Target Value**: `j.martinez, s.chen, a.patel, e.vance, m.ross, c.vaughn`
- **CMD Method**:
  ```cmd
  net user
  ```
- **PowerShell Method**:
  ```powershell
  Get-LocalUser | Where-Object { $_.Name -notmatch "Administrator|Guest|DefaultAccount|WDAGUtilityAccount" } | Select-Object -ExpandProperty Name
  ```
- **Explanation**: Distinguishes organizational user accounts from default Windows built-in utility accounts.

---

### Question 07: Finance Group Member [10 Marks]
- **Target Value**: `a.patel`
- **CMD Method**:
  ```cmd
  net localgroup Finance-Staff
  ```
- **PowerShell Method**:
  ```powershell
  Get-LocalGroupMember -Group "Finance-Staff" | Select-Object -ExpandProperty Name
  ```
- **Explanation**: Auditing group memberships identifies which principal holds role-based access rights.

---

### Question 08: Aegis Background Service Name [10 Marks]
- **Target Value**: `AegisTelemetrySvc`
- **CMD Method**:
  ```cmd
  sc query type= service state= all | findstr /i "Aegis"
  ```
- **PowerShell Method**:
  ```powershell
  Get-Service -Name *Aegis* | Select-Object -ExpandProperty Name
  ```
- **Explanation**: Identifies the short service identifier registered in the Service Control Manager.

---

### Question 09: Service Startup Type [10 Marks]
- **Target Value**: `Automatic` (or `Auto`)
- **CMD Method**:
  ```cmd
  sc qc AegisTelemetrySvc
  ```
- **PowerShell Method**:
  ```powershell
  (Get-Service -Name AegisTelemetrySvc).StartType
  ```
- **Explanation**: Identifies persistence behavior of the endpoint security service upon system reboot.

---

### Question 10: Custom Environment Variable [10 Marks]
- **Target Value**: `SEC-2026-G1-8812` (parameterized per group)
- **CMD Method**:
  ```cmd
  echo %AEGIS_SECOPS_ID%
  ```
- **PowerShell Method**:
  ```powershell
  $env:AEGIS_SECOPS_ID
  ```
- **Explanation**: Retrieves process/system-level configuration variables.

---

### Question 11: Active IPv4 Network Address [5 Marks]
- **Target Value**: `10.10.1.25` (or live active IP assigned to workstation)
- **CMD Method**:
  ```cmd
  ipconfig
  ```
- **PowerShell Method**:
  ```powershell
  (Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -notmatch "Loopback" }).IPAddress
  ```
- **Explanation**: Identifies host IP binding on the internal network segment.

---

### Question 12: Confidential Folder ACLs [10 Marks]
- **Target Value**: `SecOps-Tier1`
- **CMD Method**:
  ```cmd
  icacls C:\AegisCorp\Confidential
  ```
- **PowerShell Method**:
  ```powershell
  (Get-Acl C:\AegisCorp\Confidential).Access | Select-Object IdentityReference, FileSystemRights
  ```
- **Explanation**: Audits NTFS Discretionary Access Control Lists to verify least-privilege boundary.
