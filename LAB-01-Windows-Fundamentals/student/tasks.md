# LAB-01: Windows Fundamentals and Command Line — Practical Tasks

## Task 01: Introduction & Environment Connection

### Learning Objective
Familiarize yourself with the Aegis Technologies analyst workstation interface, access methods, and operational safety rules.

### Conceptual Explanation
Windows 11 provides two primary operational interfaces:
1. **Graphical User Interface (GUI)**: Windows Explorer, Settings, and Microsoft Management Consoles (`.msc`).
2. **Command-Line Interfaces (CLI)**:
   - **Command Prompt (`cmd.exe`)**: The legacy command interpreter dating back to MS-DOS, optimized for batch execution and standard system utilities.
   - **PowerShell (`powershell.exe`)**: An object-oriented task automation and configuration management framework built on .NET. Instead of parsing raw text streams, PowerShell passes structured .NET objects down the pipeline.

### Practical Instructions
1. Launch **Windows Terminal** from the Start Menu or press `Win + R`, type `cmd`, and press Enter.
2. Open a second tab or window with **PowerShell** by typing `powershell` in the Run prompt or Terminal.
3. Test basic output in both shells:
   ```cmd
   echo Aegis Analyst Workstation Ready
   ```
   ```powershell
   Write-Host "Aegis Analyst Workstation Ready" -ForegroundColor Cyan
   ```

### Expected Observations
Both shells return the message. Notice that CMD displays the prompt in the format `C:\Users\j.martinez>`, whereas PowerShell indicates `PS C:\Users\j.martinez>`.

---

## Task 02: Inspect Windows Operating System Information

### Learning Objective
Query hardware specifications, Windows kernel versions, OS build numbers, and registered organization details using graphical and command-line utilities.

### Conceptual Explanation
Security analysts often need to determine whether an endpoint is vulnerable to kernel exploits, missing critical patches, or running an unsupported OS build. In Windows:
- `winver` provides a quick GUI snapshot of the major release and build.
- `systeminfo` queries WMI (Windows Management Instrumentation) to extract comprehensive details including OS Name, OS Version, Manufacturer, BIOS Version, Network Cards, and installed Hotfixes (QFE patches).
- In PowerShell, `Get-ComputerInfo` delivers these properties as structured key-value objects.

### Practical Instructions
1. Run `systeminfo` in Command Prompt or Windows Terminal:
   ```cmd
   systeminfo
   ```
2. In PowerShell, query specific computer properties:
   ```powershell
   Get-ComputerInfo | Select-Object CsName, WindowsProductName, WindowsVersion, OsBuildNumber, OsArchitecture
   ```
3. To view the hostname alone:
   ```cmd
   hostname
   ```

### Expected Observations
You will observe the full system profile including `Host Name`, `OS Name`, `OS Version`, `OS Manufacturer`, and `System Boot Time`.

### Assessment Questions for this Task
- **Question 01**: What is the exact Computer Name (hostname) of your assigned workstation? [5 Marks]
- **Question 02**: What is the Windows OS Version or Kernel Build number of this workstation? [5 Marks]
- **Question 03**: What is the OS Architecture of the machine (e.g. 64-bit / x64)? [5 Marks]

---

## Task 03: Understand Windows Filesystem Hierarchy

### Learning Objective
Explore the fundamental directories of a Windows 11 installation and understand the role of system drives, program installations, user profiles, and corporate application trees.

### Conceptual Explanation
The root drive (`C:\`) houses standardized operating system directories:
- `C:\Windows`: Contains the operating system binaries, kernel (`ntoskrnl.exe`), device drivers (`System32\drivers`), and core administrative libraries (`System32`).
- `C:\Program Files` & `C:\Program Files (x86)`: Default installation locations for 64-bit and 32-bit software.
- `C:\Users`: Stores individual user profile directories, including `AppData` (application configuration), Desktop, Documents, and Downloads.
- `C:\AegisCorp`: The dedicated organizational directory established by Aegis Technologies IT and security management.

### Practical Instructions
1. Navigate to the system root:
   ```cmd
   cd C:\
   dir
   ```
2. Inspect the subfolders within `C:\AegisCorp`:
   ```cmd
   cd C:\AegisCorp
   dir
   ```
3. In PowerShell, list all department folders:
   ```powershell
   Get-ChildItem -Path C:\AegisCorp\Departments
   ```

### Expected Observations
You will notice departmental folders: `IT-Security`, `Finance`, `Human-Resources`, and `Engineering`, alongside special directories like `Confidential`, `Tools`, and `Logs`.

---

## Task 04: Investigate Directories & Hidden Files using CMD and PowerShell

### Learning Objective
Identify hidden files, inspect file attributes, and analyze sensitive administrative documentation.

### Conceptual Explanation
NTFS files and directories carry metadata flags called **attributes**:
- `R`: Read-only
- `H`: Hidden (not displayed in standard `dir` or File Explorer by default)
- `S`: System (reserved for critical OS components)
- `A`: Archive (used by backup utilities)

Malicious actors frequently apply the `+h` attribute to conceal tools and persistence scripts. Similarly, administrators occasionally hide sensitive configuration files.
- In CMD: `dir /a` displays all files regardless of attributes; `dir /a:h` displays only hidden files; `attrib <filename>` views or sets attributes.
- In PowerShell: `Get-ChildItem -Force` reveals hidden items; `Get-ChildItem -Hidden` filters specifically for hidden files.

### Practical Instructions
1. Navigate to the `IT-Security` department folder:
   ```cmd
   cd C:\AegisCorp\Departments\IT-Security
   dir
   ```
   Notice that standard `dir` shows normal documents like `incident-response-checklist.docx`.
2. Now run `dir` with the all-attributes flag:
   ```cmd
   dir /a
   ```
   Look for files prepended with a dot or flagged with the `H` attribute.
3. In PowerShell, inspect the hidden file directly:
   ```powershell
   Get-ChildItem -Path C:\AegisCorp\Departments\IT-Security -Force | Where-Object { $_.Attributes -match "Hidden" }
   ```
4. Read the contents of the discovered hidden file:
   ```cmd
   type .emergency_contacts.txt
   ```
   *(Or in PowerShell: `Get-Content .emergency_contacts.txt`)*

### Assessment Questions for this Task
- **Question 04**: What is the name of the hidden text file located in the `IT-Security` department folder? [10 Marks]
- **Question 05**: What is the emergency contact email address specified inside that hidden file? [10 Marks]

---

## Task 05: Inspect Local Users and Groups

### Learning Objective
Enumerate local user accounts, determine account status, and audit local security group memberships.

### Conceptual Explanation
Windows security relies on Security Identifiers (SIDs) and Access Tokens. User accounts represent principals that authenticate to the system, while Groups allow scalable permission assignment:
- **Built-in Accounts**: `Administrator`, `Guest`, `DefaultAccount`, `WDAGUtilityAccount`.
- **Local Groups**: Built-in groups like `Administrators`, `Users`, and `Remote Desktop Users`, as well as custom organizational groups created by enterprise administrators.
- In Command Prompt: `whoami /groups` reveals your active token memberships. `net user` lists accounts; `net localgroup` lists groups.
- In PowerShell: `Get-LocalUser`, `Get-LocalGroup`, and `Get-LocalGroupMember` provide structured administrative inspection.

### Practical Instructions
1. Check your own user context:
   ```cmd
   whoami
   whoami /groups
   ```
2. Enumerate all local user accounts:
   ```cmd
   net user
   ```
   Or in PowerShell:
   ```powershell
   Get-LocalUser | Select-Object Name, Enabled, Description
   ```
3. Inspect the members of departmental groups:
   ```cmd
   net localgroup Finance-Staff
   net localgroup SecOps-Tier1
   ```
   Or in PowerShell:
   ```powershell
   Get-LocalGroupMember -Group "Finance-Staff"
   ```

### Assessment Questions for this Task
- **Question 06**: Name all active synthetic employee accounts created for Aegis Technologies on this workstation. [10 Marks]
- **Question 07**: Which synthetic employee username is a designated member of the `Finance-Staff` local group? [10 Marks]

---

## Task 06: Investigate Running Processes and Services

### Learning Objective
Identify active applications, running processes, and Windows service configurations.

### Conceptual Explanation
Every executable running on Windows operates as a **process** with a unique Process Identifier (PID), parent PID, memory allocations, and security token.
A **Windows Service** is a long-running executable that runs in the background without requiring an interactive user session (managed by the Service Control Manager `services.exe`).
- Command Prompt: `tasklist` displays processes; `sc query` queries service status.
- PowerShell: `Get-Process` inspects running tasks; `Get-Service` inspects service states and startup behaviors.
- GUI: `taskmgr` (Task Manager) and `services.msc` (Services).

### Practical Instructions
1. List running processes in Command Prompt:
   ```cmd
   tasklist
   ```
2. Filter for Aegis-related background monitoring processes:
   ```cmd
   tasklist | findstr /i "Aegis"
   ```
   Or in PowerShell:
   ```powershell
   Get-Process | Where-Object { $_.ProcessName -like "*Aegis*" }
   ```
3. Query the Aegis endpoint telemetry service:
   ```powershell
   Get-Service -Name "AegisTelemetrySvc" | Select-Object Name, DisplayName, Status, StartType
   ```
   Or in Command Prompt:
   ```cmd
   sc query AegisTelemetrySvc
   sc qc AegisTelemetrySvc
   ```

### Assessment Questions for this Task
- **Question 08**: What is the Service Name of the custom Aegis background service running on this workstation? [10 Marks]
- **Question 09**: What is the configured Startup Type (e.g. Automatic, Manual, Disabled) of this Aegis telemetry service? [10 Marks]

---

## Task 07: Inspect Environment Variables & System Configuration

### Learning Objective
Query and evaluate process, user, and system-wide environment variables for security reconnaissance.

### Conceptual Explanation
**Environment Variables** store dynamic values utilized by the operating system, scripts, and software applications (e.g. `PATH`, `USERPROFILE`, `TEMP`).
Attackers and defenders frequently inspect environment variables because developers and configuration tools often inject operational credentials, API endpoints, license tokens, or internal server hostnames into system variables.
- In Command Prompt: `set` prints all variables; `echo %VARIABLE%` prints a single variable.
- In PowerShell: `Get-ChildItem env:` prints all variables; `$env:VARIABLE` prints a specific variable.

### Practical Instructions
1. In Command Prompt, print all environment variables:
   ```cmd
   set
   ```
2. Filter for variables belonging to Aegis Technologies:
   ```cmd
   set AEGIS
   ```
3. In PowerShell, inspect the Aegis SecOps identifier:
   ```powershell
   Get-ChildItem env:AEGIS*
   echo $env:AEGIS_SECOPS_ID
   ```

### Assessment Questions for this Task
- **Question 10**: What is the exact value stored in the `AEGIS_SECOPS_ID` environment variable? [10 Marks]

---

## Task 08: Examine Network Interfaces and Configuration

### Learning Objective
Retrieve network adapter settings, IP configurations, default gateways, and DNS resolvers.

### Conceptual Explanation
Understanding network topology is vital for incident containment.
- `ipconfig` displays basic IPv4/IPv6 addresses and subnet masks.
- `ipconfig /all` provides detailed interface parameters including physical (MAC) address, DHCP status, lease times, and DNS servers.
- `netstat -ano` displays all active TCP/UDP listening ports and active socket connections with associated Process IDs.
- PowerShell's `Get-NetIPConfiguration` delivers equivalent detailed networking metrics in object form.

### Practical Instructions
1. Run `ipconfig /all` in Command Prompt:
   ```cmd
   ipconfig /all
   ```
2. Look for the primary active network adapter (e.g., Ethernet or Wi-Fi). Note the IPv4 Address, Subnet Mask, and Default Gateway.
3. In PowerShell:
   ```powershell
   Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -notmatch "Loopback" }
   ```

### Assessment Questions for this Task
- **Question 11**: What is the IPv4 Address assigned to the primary active network adapter on this workstation? [5 Marks]

---

## Task 09: Inspect Basic File Permissions (NTFS ACLs)

### Learning Objective
Analyze file system security descriptors, Discretionary Access Control Lists (DACLs), and permission boundaries using `icacls` and `Get-Acl`.

### Conceptual Explanation
NTFS controls file and folder access through **Access Control Lists (ACLs)** composed of **Access Control Entries (ACEs)**:
- Common rights: `F` (Full access), `M` (Modify), `RX` (Read and execute), `R` (Read-only), `W` (Write).
- Inherited vs Explicit Permissions: By default, child items inherit permissions from parent folders. When inheritance is disabled, explicit permissions govern access.
- In Command Prompt: `icacls <path>` reveals the assigned rights.
- In PowerShell: `Get-Acl <path> | Format-List AccessToString` translates security descriptors into human-readable strings.

### Practical Instructions
1. Check permissions on the general `Departments` directory:
   ```cmd
   icacls C:\AegisCorp\Departments
   ```
2. Now inspect the restricted `C:\AegisCorp\Confidential` folder:
   ```cmd
   icacls C:\AegisCorp\Confidential
   ```
   Or in PowerShell:
   ```powershell
   (Get-Acl C:\AegisCorp\Confidential).Access | Select-Object IdentityReference, FileSystemRights, AccessControlType
   ```
3. Observe which departmental group or administrative role has explicit permissions assigned to the `Confidential` folder.

### Assessment Questions for this Task
- **Question 12**: Which local group or security role is explicitly granted access rights on the `C:\AegisCorp\Confidential` directory? [10 Marks]

---

## Task 10: Final Workstation Investigation & Evidence Submission

### Learning Objective
Synthesize your findings, recover the final security audit verification token, and submit your completed assessment.

### Practical Instructions
1. Open the confidential security audit document inside `C:\AegisCorp\Confidential\` or locate the verification flag:
   ```powershell
   Get-ChildItem -Path C:\AegisCorp\Confidential -Force
   Get-Content -Path C:\AegisCorp\Confidential\audit_flag.txt
   ```
2. Validate your collected answers using the local validation tool:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\validate.ps1
   ```
3. Review your total score and ensure all 100 marks have been accounted for before submitting your final report to faculty.
