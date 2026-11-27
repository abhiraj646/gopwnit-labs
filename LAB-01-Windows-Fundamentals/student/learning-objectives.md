# Learning Objectives

Upon successful completion of **LAB-01: Windows Fundamentals and Command Line**, students will be able to:

1. **Understand Windows Operating System Architecture**:
   - Identify Windows editions, kernel builds, architecture (x64), and installation parameters using both graphical tools (`winver`, `msinfo32`) and CLI tools (`systeminfo`, `Get-ComputerInfo`).

2. **Navigate the Windows Filesystem Hierarchy**:
   - Differentiate system partitions, user profiles (`C:\Users`), program installations (`C:\Program Files`), and corporate data structures.
   - Understand the core principles of NTFS (New Technology File System), including alternate data streams and metadata.

3. **Master Command Line and PowerShell Navigation**:
   - Execute directory navigation, folder creation, and file inspection in Command Prompt (`dir`, `cd`, `type`) and PowerShell (`Get-ChildItem`, `Set-Location`, `Get-Content`).
   - Identify and toggle file attributes (Hidden, Read-Only, System) using `attrib` and PowerShell property flags.

4. **Enumerate Local Users and Security Groups**:
   - Inspect local accounts, user rights, and group memberships using `whoami`, `net user`, `net localgroup`, and PowerShell's `Get-LocalUser` / `Get-LocalGroup`.
   - Distinguish built-in administrative privileges from standard corporate user boundaries.

5. **Investigate Processes and Windows Services**:
   - Enumerate running applications and background tasks using Task Manager, `tasklist`, and `Get-Process`.
   - Inspect Windows services, service states (Running/Stopped), and startup types using `services.msc`, `sc query`, and `Get-Service`.

6. **Analyze Environment Variables and System Configurations**:
   - Retrieve user-level and system-wide environment variables using `set` and `$env:`.
   - Explain the security implications of path variables and configuration variables in corporate environments.

7. **Inspect Network Configurations and Adapters**:
   - Retrieve IPv4/IPv6 addresses, subnet masks, default gateways, and DNS servers using `ipconfig /all` and `Get-NetIPConfiguration`.
   - Inspect active network connections and listening ports using `netstat -ano`.

8. **Audit NTFS File Permissions and Access Control Lists**:
   - Inspect Security descriptors, Discretionary Access Control Lists (DACLs), and inherited permissions using File Explorer Properties, `icacls`, and `Get-Acl`.
   - Identify permission boundaries between standard users and restricted corporate data.
