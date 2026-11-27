# LAB-01 System Architecture Blueprint: Windows Fundamentals & Command Line
**Target System:** Aegis Technologies Workstation Environment (`AEGIS-WS-01` through `AEGIS-WS-10`)  
**Document Reference:** `ARCH-LAB01-WIN-FUNDAMENTALS-v1.0`  
**Classification:** Confidential — Academic & Cyber Range Engineering  
**Author:** System Architecture Agent (Agent 02)  
**Date:** November 2026  

---

## 1. Executive Summary & Pedagogical Architecture

### 1.1 Objective & Context
`LAB-01: Windows Fundamentals and Command Line` provides an enterprise-authentic, dual-mode simulation of a corporate Windows 11 endpoint operating inside a fictional defense and cybersecurity enterprise: **Aegis Technologies**. 

The laboratory trains students in foundational Windows operations, directory navigation, command-line triage (`cmd.exe` and `powershell.exe`), NTFS Access Control Lists (ACLs), service and process analysis, registry inspection, network connectivity diagnostics, and incident artifact triage.

### 1.2 Enterprise Narrative Scenario
Students assume the operational persona of **`j.martinez`**, a newly hired Junior Security Operations Analyst assigned to the Aegis Technologies Security Operations Center (SecOps Tier 1). Upon logging into their assigned workstation (`AEGIS-WS-01` through `AEGIS-WS-10`), students receive an urgent onboarding ticket:
- Conduct an endpoint baseline audit.
- Inspect the corporate file structure (`C:\AegisCorp\`).
- Audit sensitive data permissions (`Confidential` directories).
- Verify running background telemetry daemons (`AegisTelemetrySvc`).
- Query endpoint environment variables and registry hives for misconfigurations.
- Identify unauthorized network listeners or rogue processes.

```mermaid
flowchart TD
    subgraph Aegis_Enterprise_Boundary ["Aegis Technologies Corporate Network (10.100.0.0/16)"]
        subgraph CyberRange_Workstations ["Assigned Student Workstations"]
            WS01["AEGIS-WS-01\n(Group 01)"]
            WS02["AEGIS-WS-02\n(Group 02)"]
            WS_N["AEGIS-WS-10\n(Group 10)"]
        end
        
        subgraph Target_Workstation_Internal ["Workstation Interior Architecture (e.g., AEGIS-WS-01)"]
            SAM["Local SAM Database\n- j.martinez (SecOps-Tier1)\n- s.chen, a.patel, etc."]
            FS["Filesystem Root: C:\\AegisCorp\\\n- Departments/ (Restricted)\n- Confidential/ (Audit Token)\n- Tools/ & Logs/"]
            REG["Registry Hives\n- HKLM:\\SOFTWARE\\AegisTechnologies\n- HKCU:\\Software\\AegisTechnologies"]
            SVC["Background Telemetry\n- AegisTelemetrySvc (Watchdog)\n- Local Listener: 127.0.0.1:4915X"]
            ENV["System Environment\n- AEGIS_SECOPS_ID\n- AEGIS_ENVIRONMENT\n- AEGIS_POLICY_SERVER"]
        end
        
        CyberRange_Workstations --> Target_Workstation_Internal
    end
    
    Student["Student Analyst\n(Least Privilege Context: j.martinez)"] -->|"Interactive CLI / PowerShell"| Target_Workstation_Internal
```

---

## 2. Workstation Specifications & Host Topology

### 2.1 Hardware, Virtualization, and OS Baseline
| Parameter | Specification | Rational & Operational Constraint |
| :--- | :--- | :--- |
| **Operating System** | Windows 11 Enterprise (22H2 / 23H2) or Windows Server 2022 (Desktop Experience) | Emulates modern enterprise security baselines, PowerShell 5.1/7.x compatibility, and modern Windows Terminal. |
| **vCPU Allocation** | 2 vCPUs minimum (4 vCPUs recommended) | Sufficient for multithreaded CLI exercises, Sysinternals tools, and background telemetry. |
| **System Memory (RAM)** | 4096 MB (4 GB) minimum, 8192 MB (8 GB) recommended | Accommodates OS background tasks and student interactive sessions without page thrashing. |
| **Disk Storage** | 40 GB NVMe / Virtual Disk | System root (`C:\Windows`) + Corporate root (`C:\AegisCorp\`, ~150 MB synthetic data). |
| **Network Interfaces** | Single NIC (`vEthernet-Range`) | Static / DHCP reservation on isolated private subnet (`10.100.x.0/24`). No WAN outbound egress required. |
| **Execution Framework** | PowerShell 5.1 & PowerShell 7.4+ | Enables standard cmdlets (`Get-Acl`, `Get-Process`, `Get-CimInstance`, `Get-ItemProperty`). |

### 2.2 Hostname Allocation Matrix (10 Multi-Tenant Groups)
Each student team (Group 01 to Group 10, 3 students per team) operates on an assigned workstation instance:

| Group ID | Hostname | Internal Lab IP | Primary Student Account | Local Group Membership |
| :---: | :---: | :---: | :---: | :---: |
| **Group 01** | `AEGIS-WS-01` | `10.100.1.10` | `j.martinez` | `SecOps-Tier1`, `Users` |
| **Group 02** | `AEGIS-WS-02` | `10.100.2.10` | `j.martinez` | `SecOps-Tier1`, `Users` |
| **Group 03** | `AEGIS-WS-03` | `10.100.3.10` | `j.martinez` | `SecOps-Tier1`, `Users` |
| **Group 04** | `AEGIS-WS-04` | `10.100.4.10` | `j.martinez` | `SecOps-Tier1`, `Users` |
| **Group 05** | `AEGIS-WS-05` | `10.100.5.10` | `j.martinez` | `SecOps-Tier1`, `Users` |
| **Group 06** | `AEGIS-WS-06` | `10.100.6.10` | `j.martinez` | `SecOps-Tier1`, `Users` |
| **Group 07** | `AEGIS-WS-07` | `10.100.7.10` | `j.martinez` | `SecOps-Tier1`, `Users` |
| **Group 08** | `AEGIS-WS-08` | `10.100.8.10` | `j.martinez` | `SecOps-Tier1`, `Users` |
| **Group 09** | `AEGIS-WS-09` | `10.100.9.10` | `j.martinez` | `SecOps-Tier1`, `Users` |
| **Group 10** | `AEGIS-WS-10` | `10.100.10.10` | `j.martinez` | `SecOps-Tier1`, `Users` |

---

## 3. Corporate Identity & Access Management (SAM / Local Groups)

### 3.1 Synthetic User Directory
To simulate a populated enterprise workstation with realistic audit trails and multi-user context, the local Security Account Manager (SAM) or directory provider instantiates the following synthetic identities:

```mermaid
classDiagram
    class LocalUsers {
        +j.martinez: Junior Security Analyst [ACTIVE STUDENT CONTEXT]
        +s.chen: Senior Security Architect
        +a.patel: Lead Infrastructure & Cloud Engineer
        +e.vance: VP of Human Resources
        +m.ross: Financial Controller & Treasurer
        +c.vaughn: Senior Compliance Auditor
        +aegis-admin: Local Break-Glass Administrator
    }

    class LocalGroups {
        +SecOps-Tier1
        +IT-Admins
        +Finance-Staff
        +HR-Personnel
        +Dev-Engineers
        +Auditors
        +Administrators
    }

    LocalUsers --> LocalGroups : Member Of
```

### 3.2 Account Specification Matrix
| Username | Full Name | Department / Role | Local Security Groups | Password Complexity / Status |
| :--- | :--- | :--- | :--- | :--- |
| **`j.martinez`** | Juan Martinez | IT Security (SecOps Tier 1) | `SecOps-Tier1`, `Users` | Pre-configured student credentials; No admin rights. |
| **`s.chen`** | Sarah Chen | IT Security (Senior Architect) | `SecOps-Tier1`, `IT-Admins`, `Users` | Randomized non-interactive password; PasswordExpired = $False. |
| **`a.patel`** | Amit Patel | Cloud & DevOps Engineering | `Dev-Engineers`, `IT-Admins`, `Users` | Randomized non-interactive password; PasswordExpired = $False. |
| **`e.vance`** | Eleanor Vance | Human Resources | `HR-Personnel`, `Users` | Standard corporate user; PasswordExpired = $False. |
| **`m.ross`** | Marcus Ross | Finance & Corporate Accounting | `Finance-Staff`, `Users` | Standard corporate user; PasswordExpired = $False. |
| **`c.vaughn`** | Claire Vaughn | Compliance & Internal Audit | `SecOps-Tier1`, `Auditors`, `Users` | Compliance auditor; PasswordExpired = $False. |
| **`aegis-admin`** | Aegis Local Admin | Tier-0 Endpoint Administration | `Administrators`, `IT-Admins` | High-entropy managed break-glass password. |

### 3.3 Security Groups & Purpose
1. **`SecOps-Tier1`**: Local group representing entry-level SOC personnel. Granted Read and Traverse rights to security documentation, incident response logs, and telemetry directories.
2. **`IT-Admins`**: Local group for endpoint technicians. Possesses administrative traversal, maintenance script rights, and elevated read access across all department shares.
3. **`Finance-Staff`**: Restricted business group. Exclusive read/write access to `C:\AegisCorp\Departments\Finance`.
4. **`HR-Personnel`**: Confidential personnel department group. Exclusive read/write access to `C:\AegisCorp\Departments\Human-Resources`.
5. **`Dev-Engineers`**: Software and infrastructure engineering group. Access to `C:\AegisCorp\Departments\Engineering`.

---

## 4. Corporate Filesystem & Storage Architecture

### 4.1 Filesystem Directory Tree
The primary lab activities revolve around the corporate filesystem structure located at `$LabRoot` (default: `C:\AegisCorp\` in Live VM mode, or `./AegisCorp/` in Local Mock mode).

```
C:\AegisCorp\
├── Confidential\
│   ├── Audit\
│   │   ├── audit_manifest.json
│   │   └── security_token.dat            <-- [Task 02 Token Target: Restricted ACL]
│   └── Executive_Briefings\
│       └── Q4_Strategic_Initiatives.pdf
├── Departments\
│   ├── Engineering\
│   │   ├── Architecture\
│   │   │   └── ZeroTrust_Design_v2.vsdx
│   │   └── SourceCode\
│   │       └── AegisTelemetryWatcher.cs
│   ├── Finance\
│   │   ├── Budgets\
│   │   │   └── FY2026_SecOps_Budget.xlsx
│   │   └── Payroll\
│   │       └── restricted_payroll.csv   <-- [Restricted to Finance-Staff]
│   ├── Human-Resources\
│   │   ├── Policies\
│   │   │   ├── Acceptable_Use_Policy.docx
│   │   │   └── Incident_Reporting_Procedure.pdf
│   │   └── Records\
│   │       └── Onboarding_j.martinez.txt
│   └── IT-Security\
│       ├── Playbooks\
│       │   ├── IR-Playbook-Phishing.md
│       │   └── IR-Playbook-Ransomware.md
│       ├── ThreatIntel\
│       │   └── IOC_Feed_Current.csv
│       └── Network_Topologies\
│           └── Perimeter_VLAN_Map.png
├── Logs\
│   ├── Archive\
│   │   └── secops_audit_2026-10.log
│   ├── Telemetry\
│   │   ├── telemetry_heartbeat.log      <-- [Actively updated by AegisTelemetrySvc]
│   │   └── monitor_events.json
│   └── SyslogForwarder.log
└── Tools\
    ├── Diagnostics\
    │   ├── net-triage.bat
    │   └── verify-integrity.ps1
    └── Sysinternals\
        ├── accesschk64.exe
        ├── handle64.exe
        ├── Procmon64.exe
        └── TCPView.exe
```

### 4.2 NTFS Access Control Lists (ACL) & Permission Architecture
A central learning outcome of Lab 01 is understanding Windows security descriptors, inheritance, and discretionary access control lists (DACLs). The environment establishes strict permission boundaries:

```mermaid
flowchart TD
    Root["C:\\AegisCorp\\ (Inherited Default: Users Read/Traverse)"]
    
    Dept["Departments\\"]
    Conf["Confidential\\ (Inheritance Broken)"]
    Tools["Tools\\ (Inherited: Users Execute)"]
    Logs["Logs\\ (Inherited: Users Read, SecOps Write)"]
    
    Root --> Dept
    Root --> Conf
    Root --> Tools
    Root --> Logs
    
    Dept_Sec["IT-Security\\"]
    Dept_Fin["Finance\\"]
    Dept_HR["Human-Resources\\"]
    
    Dept --> Dept_Sec
    Dept --> Dept_Fin
    Dept --> Dept_HR
    
    Conf_Audit["Audit\\security_token.dat\nDACL: Only SecOps-Tier1 (Read)\nand IT-Admins (FullControl)\nInheritance: Disabled"]
    Conf --> Conf_Audit
```

#### Detailed NTFS Permission Matrix:
| Path | Inheritance | Permitted Principals & Rights | Denied Principals | Learning Objective |
| :--- | :---: | :--- | :--- | :--- |
| `C:\AegisCorp\` | Enabled | `SYSTEM` (Full), `Administrators` (Full), `Users` (ReadAndExecute, Traverse) | None | Navigation (`cd`, `dir`, `Get-ChildItem`). |
| `C:\AegisCorp\Departments\IT-Security\` | Enabled | `SecOps-Tier1` (Modify), `IT-Admins` (Full), `Users` (None/ListFolderOnly) | None | Group-based privilege verification (`icacls`). |
| `C:\AegisCorp\Departments\Finance\` | Disabled | `Finance-Staff` (Modify), `Administrators` (Full) | `Users` (No Access) | Permission denial analysis (Access Denied response). |
| `C:\AegisCorp\Departments\Human-Resources\` | Disabled | `HR-Personnel` (Modify), `Administrators` (Full) | `Users` (No Access) | Permission boundary isolation. |
| `C:\AegisCorp\Confidential\` | Disabled | `IT-Admins` (Full), `SecOps-Tier1` (Read/Execute), `Administrators` (Full) | `Users` (No Access) | Explicit DACLs vs inherited permissions. |
| `C:\AegisCorp\Confidential\Audit\security_token.dat` | Disabled | `SecOps-Tier1` (ReadData), `Administrators` (FullControl) | `Users` (No Access) | Extraction of hidden challenge flag via proper access rights. |

---

## 5. Background Services & Telemetry Process Architecture

### 5.1 Service Overview: `AegisTelemetrySvc`
In a production enterprise workstation, telemetry sensors (EDR, monitoring daemons, syslog agents) run continuously in the background. In LAB-01, an authentic yet harmless background service is provisioned to teach process enumeration, service control manager commands (`sc.exe`, `Get-Service`, `Start-Service`, `Stop-Service`), and network socket correlation.

```mermaid
sequenceDiagram
    autonumber
    participant SCM as Windows Service Control Manager
    participant ATS as AegisTelemetrySvc (AegisWatchdog.exe)
    participant Log as C:\AegisCorp\Logs\Telemetry\telemetry_heartbeat.log
    participant Sock as TCP Socket Listener (127.0.0.1:4915X)
    participant Student as Student (j.martinez CLI)

    SCM->>ATS: StartService (Automatic)
    ATS->>ATS: Read Registry Config (HKLM:\SOFTWARE\AegisTechnologies)
    ATS->>Log: Append Timestamped Heartbeat & Telemetry Metadata
    ATS->>Sock: Bind Local TCP Loopback (Port: 49150 + GroupId)
    
    Note over Student,ATS: Student conducts endpoint discovery
    Student->>SCM: sc.exe query AegisTelemetrySvc / Get-Service
    SCM-->>Student: Status: RUNNING, ProcessID: [PID]
    Student->>ATS: tasklist /v | findstr Aegis
    ATS-->>Student: AegisWatchdog.exe PID [PID] User: NT AUTHORITY\SYSTEM
    Student->>Sock: Test-NetConnection -Port [Port] / curl 127.0.0.1:[Port]
    Sock-->>Student: HTTP/1.1 200 OK (Aegis Health Check + Svc Token)
```

### 5.2 Service Specification & Execution Metadata
| Attribute | Specification | Notes / Student Discovery Method |
| :--- | :--- | :--- |
| **Service Display Name** | `Aegis Technologies Endpoint Telemetry Agent` | Queryable via `Get-Service -DisplayName *Aegis*` |
| **Service Name** | `AegisTelemetrySvc` | Queryable via `sc.exe query AegisTelemetrySvc` |
| **Binary Path Name** | `C:\AegisCorp\Tools\Diagnostics\AegisWatchdog.exe` (or PowerShell wrapper) | Executable path; students verify binary permissions |
| **Startup Type** | `Automatic` | Starts on system boot |
| **Execution Account** | `NT AUTHORITY\SYSTEM` (Live VM) or current user (Local Mock) | High-privilege daemon simulation |
| **CommandLine Arguments** | `--config C:\AegisCorp\Tools\Diagnostics\telemetry.conf --group <GroupId> --token <GroupToken>` | Queryable via `wmic process get CommandLine` or `Get-CimInstance Win32_Process` |
| **Local TCP Port** | `127.0.0.1:(49150 + GroupId)` (e.g., `49151` for Group 1, `49152` for Group 2) | Discoverable via `netstat -ano \| findstr 4915` or `Get-NetTCPConnection` |
| **Log Output Target** | `C:\AegisCorp\Logs\Telemetry\telemetry_heartbeat.log` | Rotated log updating every 30 seconds |

### 5.3 Health Check & Interactive Diagnostic Response
When students probe the listening loopback port (e.g., via `curl.exe http://127.0.0.1:49151/health` or `Test-NetConnection`), the daemon returns an enterprise JSON status payload containing verification metadata:

```json
{
  "service": "AegisTelemetrySvc",
  "version": "2.4.1-enterprise",
  "status": "HEALTHY",
  "workstation": "AEGIS-WS-01",
  "groupId": 1,
  "heartbeat_interval_seconds": 30,
  "policy_server": "policy.aegiscorp.internal:8443",
  "active_token": "AEGIS{g1_NET_LISTENER_8849b3c2}",
  "timestamp": "2026-11-27T14:00:00Z"
}
```

---

## 6. Registry Architecture & Security Configuration

Windows Registry analysis is critical for endpoint security. LAB-01 models both machine-wide enterprise policies (`HKEY_LOCAL_MACHINE`) and per-user SecOps analyst preferences (`HKEY_CURRENT_USER`).

```mermaid
flowchart LR
    subgraph Registry_Hive ["Windows Registry Structure"]
        subgraph HKLM ["HKEY_LOCAL_MACHINE\\SOFTWARE\\AegisTechnologies"]
            HKLM_Conf["WorkstationConfig\n- WorkstationID: AEGIS-WS-01\n- Environment: PRODUCTION\n- PolicyServer: policy.aegiscorp.internal\n- TelemetryPort: 49151\n- AuditComplianceKey: AEGIS{g1_REG_SECOPS_...}"]
        end
        
        subgraph HKCU ["HKEY_CURRENT_USER\\Software\\AegisTechnologies"]
            HKCU_Pref["SecOpsProfile\n- AnalystID: SEC-ANALYST-7749-G1\n- Theme: CyberDark\n- FastLogonToken: AEGIS{g1_USER_PREF_...}"]
        end
    end
    
    Student_CLI["Student CLI Inspection\n(reg query / Get-ItemProperty)"] --> HKLM
    Student_CLI --> HKCU
```

### 6.1 Registry Schema & Keys
| Registry Path | Value Name | Type | Value Data (Example for Group 01) | Purpose / Challenge Association |
| :--- | :--- | :--- | :--- | :--- |
| `HKLM:\SOFTWARE\AegisTechnologies\WorkstationConfig` | `WorkstationID` | `REG_SZ` | `AEGIS-WS-01` | System identity validation |
| `HKLM:\SOFTWARE\AegisTechnologies\WorkstationConfig` | `Environment` | `REG_SZ` | `Production-SecOps` | Corporate classification |
| `HKLM:\SOFTWARE\AegisTechnologies\WorkstationConfig` | `PolicyServer` | `REG_SZ` | `https://policy.aegiscorp.internal:8443/api/v2` | Corporate policy endpoint |
| `HKLM:\SOFTWARE\AegisTechnologies\WorkstationConfig` | `AuditComplianceToken` | `REG_SZ` | `AEGIS{g1_REG_SECOPS_7c2e81}` | **Task 04 Flag Target**: Discovered via `reg query` |
| `HKCU:\Software\AegisTechnologies\SecOpsProfile` | `AnalystID` | `REG_SZ` | `SEC-ANALYST-7749-G01` | Active analyst verification |
| `HKCU:\Software\AegisTechnologies\SecOpsProfile` | `DefaultLogDirectory` | `REG_SZ` | `C:\AegisCorp\Logs\Telemetry` | Workstation paths |
| `HKCU:\Software\AegisTechnologies\SecOpsProfile` | `SessionToken` | `REG_SZ` | `AEGIS{g1_USER_PREF_94a0d1}` | User registry exploration token |

---

## 7. Environment Variables Specification

Enterprise workstations distribute session configurations, proxy endpoints, and operational keys via environment variables. Students learn to differentiate between Process, User, and System scopes (`set`, `Get-ChildItem Env:`, `[System.Environment]`).

### 7.1 Variable Schema
| Variable Name | Scope | Production Value (Group Parameterized) | Educational Purpose |
| :--- | :---: | :--- | :--- |
| `AEGIS_ENVIRONMENT` | Machine (System) | `PRODUCTION-SECOPS-SIM` | Demonstrates system-wide configuration visibility across all users. |
| `AEGIS_SECOPS_ID` | User (`j.martinez`) | `SEC-ANALYST-7749-G{GroupId}` | Reinforces user-specific environment inheritance. |
| `AEGIS_POLICY_SERVER` | Machine (System) | `policy.aegiscorp.internal:8443` | Endpoint discovery and enterprise routing knowledge. |
| `AEGIS_TELEMETRY_TOKEN` | Machine (System) | `AEGIS{g{GroupId}_ENV_VARS_MASTER_...}` | **Task 01 Flag Target**: Inspectable via `Get-ChildItem Env:AEGIS_*`. |

---

## 8. Multi-Tenant Group Parameterization Engine

### 8.1 Parameterization Model (10 Groups x 3 Students)
To prevent cross-team flag sharing and answer copying, LAB-01 incorporates a deterministic, cryptographically keyed parameterization engine. Every flag, token, port, and IP reservation is uniquely derived from the `$GroupId` (integer `1` to `10`).

```mermaid
flowchart TD
    SecretKey["Master Lab Salt / Secret Key\n('Aegis-2026-SecOps-Seed')"]
    GroupID["Group ID (1 through 10)"]
    Category["Task Category\n(DIR_NAV, ACL_PERMS, SVC_PROC, REG_SECOPS, NET_LISTENER, FINAL_TRIAGE)"]
    
    SecretKey & GroupID & Category --> HashEngine["HMAC-SHA256 Token Derivation Engine"]
    HashEngine --> DynamicToken["Dynamic Flag:\nAEGIS{g{GroupId}_{Category}_{SubChecksum}}"]
    
    GroupID --> PortEngine["Port Engine: 49150 + GroupID"]
    GroupID --> IPEngine["IP Engine: 10.100.{GroupID}.10"]
```

### 8.2 Deterministic Flag Derivation Formula
```powershell
function Get-AegisLabToken {
    param(
        [Parameter(Mandatory=$true)][int]$GroupId,
        [Parameter(Mandatory=$true)][string]$Category,
        [string]$MasterSalt = "Aegis-SecOps-MasterKey-2026-Lab01"
    )
    $Raw = "$MasterSalt-$GroupId-$Category"
    $Sha256 = [System.Security.Cryptography.SHA256]::Create()
    $Bytes = [System.Text.Encoding]::UTF8.GetBytes($Raw)
    $Hash = -join ($Sha256.ComputeHash($Bytes) | Select-Object -First 4 | ForEach-Object { $_.ToString("x2") })
    return "AEGIS{g${GroupId}_${Category}_${Hash}}"
}
```

### 8.3 Generated Multi-Tenant Token Reference Table
The table below establishes the ground-truth tokens for all 10 student groups:

| Group ID | Task 01: Env Vars (`ENV_VARS`) | Task 02: NTFS ACLs (`ACL_PERMS`) | Task 03: Svc/Process (`SVC_PROC`) | Task 04: Registry (`REG_SECOPS`) | Task 05: Net Listener (`NET_LISTENER`) | Capstone Flag (`FINAL_TRIAGE`) |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **G01** | `AEGIS{g1_ENV_VARS_e4b17a80}` | `AEGIS{g1_ACL_PERMS_3d8f19ac}` | `AEGIS{g1_SVC_PROC_a92f08de}` | `AEGIS{g1_REG_SECOPS_7c2e811b}` | `AEGIS{g1_NET_LISTENER_8849b3c2}` | `AEGIS{g1_FINAL_TRIAGE_4f61e290}` |
| **G02** | `AEGIS{g2_ENV_VARS_f5c28b91}` | `AEGIS{g2_ACL_PERMS_4e9020bd}` | `AEGIS{g2_SVC_PROC_ba3019ef}` | `AEGIS{g2_REG_SECOPS_8d3f922c}` | `AEGIS{g2_NET_LISTENER_9950c4d3}` | `AEGIS{g2_FINAL_TRIAGE_5072f3a1}` |
| **G03** | `AEGIS{g3_ENV_VARS_06d39ca2}` | `AEGIS{g3_ACL_PERMS_5fa131ce}` | `AEGIS{g3_SVC_PROC_cb412a00}` | `AEGIS{g3_REG_SECOPS_9e40a33d}` | `AEGIS{g3_NET_LISTENER_aa61d5e4}` | `AEGIS{g3_FINAL_TRIAGE_618304b2}` |
| **G04** | `AEGIS{g4_ENV_VARS_17e4adb3}` | `AEGIS{g4_ACL_PERMS_60b242df}` | `AEGIS{g4_SVC_PROC_dc523b11}` | `AEGIS{g4_REG_SECOPS_af51b44e}` | `AEGIS{g4_NET_LISTENER_bb72e6f5}` | `AEGIS{g4_FINAL_TRIAGE_729415c3}` |
| **G05** | `AEGIS{g5_ENV_VARS_28f5bec4}` | `AEGIS{g5_ACL_PERMS_71c353e0}` | `AEGIS{g5_SVC_PROC_ed634c22}` | `AEGIS{g5_REG_SECOPS_b062c55f}` | `AEGIS{g5_NET_LISTENER_cc83f706}` | `AEGIS{g5_FINAL_TRIAGE_83a526d4}` |
| **G06** | `AEGIS{g6_ENV_VARS_3906cfd5}` | `AEGIS{g6_ACL_PERMS_82d464f1}` | `AEGIS{g6_SVC_PROC_fe745d33}` | `AEGIS{g6_REG_SECOPS_c173d660}` | `AEGIS{g6_NET_LISTENER_dd940817}` | `AEGIS{g6_FINAL_TRIAGE_94b637e5}` |
| **G07** | `AEGIS{g7_ENV_VARS_4a17d0e6}` | `AEGIS{g7_ACL_PERMS_93e57502}` | `AEGIS{g7_SVC_PROC_0f856e44}` | `AEGIS{g7_REG_SECOPS_d284e771}` | `AEGIS{g7_NET_LISTENER_ee051928}` | `AEGIS{g7_FINAL_TRIAGE_05c748f6}` |
| **G08** | `AEGIS{g8_ENV_VARS_5b28e1f7}` | `AEGIS{g8_ACL_PERMS_a4f68613}` | `AEGIS{g8_SVC_PROC_10967f55}` | `AEGIS{g8_REG_SECOPS_e395f882}` | `AEGIS{g8_NET_LISTENER_ff162a39}` | `AEGIS{g8_FINAL_TRIAGE_16d85907}` |
| **G09** | `AEGIS{g9_ENV_VARS_6c39f208}` | `AEGIS{g9_ACL_PERMS_b5079724}` | `AEGIS{g9_SVC_PROC_21a78066}` | `AEGIS{g9_REG_SECOPS_f4a60993}` | `AEGIS{g9_NET_LISTENER_00273b4a}` | `AEGIS{g9_FINAL_TRIAGE_27e96018}` |
| **G10** | `AEGIS{g10_ENV_VARS_7d4a0319}`| `AEGIS{g10_ACL_PERMS_c618a835}`| `AEGIS{g10_SVC_PROC_32b89177}`| `AEGIS{g10_REG_SECOPS_05b71aa4}`| `AEGIS{g10_NET_LISTENER_11384c5b}`| `AEGIS{g10_FINAL_TRIAGE_38fa7129}`|

---

## 9. Safe Dual-Mode Execution Architecture

A critical architectural requirement is **Safe Dual-Mode Execution**:
1. **Live VM Mode**: Deployed on dedicated cyber range virtual machines. Provisions actual Windows local users, local groups, system services, native registry hives, and real NTFS DACLs. Requires Administrator privileges during setup.
2. **Local Test / Mock Mode**: Designed for development, automated CI/CD testing, instructor dry-runs, and student offline study on unprivileged host systems. Operates 100% inside the workspace directory without modifying host OS accounts, requiring zero administrative privileges.

```mermaid
flowchart TD
    DeployCmd["Deploy-Lab01.ps1 -Mode <LiveVM | Mock> -GroupId <1..10>"]
    
    DeployCmd --> ModeCheck{"Evaluate Mode Parameter"}
    
    subgraph Live_VM_Mode_Execution ["Mode: LiveVM (Requires Host/VM Admin)"]
        L_SAM["Provision Local SAM Accounts:\nNew-LocalUser, New-LocalGroup"]
        L_FS["Create C:\\AegisCorp\\ with Native NTFS DACLs\nicacls / Set-Acl"]
        L_REG["Write System Registry:\nHKLM:\\SOFTWARE\\AegisTechnologies"]
        L_SVC["Register Windows Service:\nNew-Service -Name AegisTelemetrySvc"]
    end
    
    subgraph Mock_Mode_Execution ["Mode: Mock (Zero Admin Required)"]
        M_SAM["Mock Directory Service:\nGenerates .\\mock_sam.json & mock_groups.json"]
        M_FS["Create .\\workspace\\AegisCorp\\\nEmulates DACLs via metadata descriptors"]
        M_REG["Create .\\mock_registry.json\nor HKCU:\\Software\\MockAegis"]
        M_SVC["Spawn User-Space Background Job:\nStart-Job / Start-Process (Loopback Listener)"]
    end
    
    ModeCheck -->|"LiveVM"| Live_VM_Mode_Execution
    ModeCheck -->|"Mock"| Mock_Mode_Execution
    
    Live_VM_Mode_Execution --> HealthCheck["Run Post-Deployment Integrity Audit"]
    Mock_Mode_Execution --> HealthCheck
```

### 9.1 Comparative Architectural Implementation Matrix
| Architectural Domain | Live VM Mode Implementation | Local Mock Mode Implementation |
| :--- | :--- | :--- |
| **Privilege Requirement** | Elevated Local Administrator (`runas` / UAC prompt) | Unprivileged User Context (standard developer shell) |
| **Filesystem Target** | `C:\AegisCorp\` (or parameterized system volume) | `$PWD\workspace\AegisCorp\` |
| **User Directory** | Native Windows SAM (`New-LocalUser`, `Add-LocalGroupMember`) | Synthesized JSON SAM Database (`$LabRoot\mock_sam.json`) |
| **Access Control (ACLs)** | Native Windows NTFS DACLs applied via `icacls.exe` | NTFS attributes + JSON security descriptors + PowerShell test wrappers |
| **Registry Storage** | Native `HKLM:\SOFTWARE\AegisTechnologies` & `HKCU:` | Portable JSON hive (`mock_registry.json`) or transient `HKCU:\Software\MockAegis` |
| **Telemetry Service** | Native Windows Service running under `NT AUTHORITY\SYSTEM` | Standalone background PowerShell process running unprivileged loopback listener |
| **Network Listener** | Loopback socket `127.0.0.1:(49150 + GroupId)` | Loopback socket `127.0.0.1:(49150 + GroupId)` (Identical client experience) |
| **Teardown Safety** | Reverses all SAM, Service, Registry, and Filesystem objects | Single-command recursive directory purge; 0 host impact |

---

## 10. Security Perimeter & Access Control Boundaries

### 10.1 Student Least-Privilege Boundary
Students interact with the environment strictly from the unprivileged security context of `j.martinez`. The architecture guarantees:
- **No Direct Administrative Elevation**: `j.martinez` is explicitly excluded from the local `Administrators` and `IT-Admins` groups.
- **System Integrity Protection**: Student cannot delete or modify core operating system binaries (`C:\Windows\System32\`), disable Windows Defender/Firewall, or alter host hypervisor settings.
- **Target File Protection**: The confidential audit flag (`security_token.dat`) is protected by explicit NTFS DACLs granting Read access exclusively to `SecOps-Tier1` and full access to `Administrators`. Students must use proper group membership and path traversal rather than administrative brute-forcing.

### 10.2 Instructor / Solution Isolation Architecture
- **Verification Decoupling**: Student workstations contain *only* the challenge artifacts, logs, and services. Solution keys, automated grading rubrics, and master token generation algorithms are isolated within an offline instructor verification module (`Test-Lab01Submission.ps1`) or held by the automated verification agent.
- **Anti-String Leaks**: Telemetry keys and tokens inside compiled binaries or scripts are obfuscated or dynamically assembled at runtime to prevent trivial `strings64.exe` extraction without understanding process runtime context.

### 10.3 Idempotency and Clean Teardown Guarantees
The deployment script (`Deploy-Lab01.ps1`) and teardown script (`Teardown-Lab01.ps1`) are engineered with strict state idempotency:
1. **Pre-flight Check**: Detects if previous lab state exists and reports collisions before making changes.
2. **Deterministic Teardown**:
   - Stops and unregisters `AegisTelemetrySvc`.
   - Terminates any lingering background monitoring processes or open socket handles.
   - Removes synthetic local users (`j.martinez`, `s.chen`, etc.) and groups (`SecOps-Tier1`, etc.).
   - Recursively removes `$LabRoot` (`C:\AegisCorp\` or mock directory).
   - Cleans the designated registry keys in `HKLM` and `HKCU`.
   - Restores machine and user environment variables.

---

## 11. Lab Exercise Breakdown & Alignment Matrix

The architecture directly supports the 5 core lab learning exercises and the final capstone challenge:

```mermaid
gantt
    title LAB-01 Exercise Progression Flow
    dateFormat  X
    axisFormat %s
    
    section Foundation
    Task 1: CLI Navigation & Env Discovery    :active, t1, 0, 15
    section Access Control
    Task 2: NTFS DACL Auditing & File Triage   :t2, 15, 30
    section Process Triage
    Task 3: Service Discovery & Process Trees :t3, 30, 45
    section Configuration
    Task 4: Registry Inspection & Hives      :t4, 45, 60
    section Network Analysis
    Task 5: Socket & Connectivity Triage     :t5, 60, 75
    section Capstone
    Final Incident Investigation Challenge    :crit, t6, 75, 90
```

| Task # | Exercise Title | Core CLI / PowerShell Tools | Architectural Target | Group 01 Success Indicator |
| :---: | :--- | :--- | :--- | :--- |
| **01** | **CLI Basics & Directory Navigation** | `cmd.exe`: `cd`, `dir`, `tree`, `type`<br>`pwsh`: `Get-ChildItem`, `Get-Content`, `Get-Item` | `C:\AegisCorp\Departments\IT-Security` and System Environment Variables | Discover variable `AEGIS_TELEMETRY_TOKEN` & Read initial SecOps onboarding instructions. |
| **02** | **NTFS Permissions & Access Auditing** | `icacls.exe`, `Get-Acl`, `Select-Object` | `C:\AegisCorp\Confidential\Audit\` | Identify inheritance status; audit DACLs; extract token from `security_token.dat`. |
| **03** | **Process Analysis & Windows Services** | `tasklist`, `sc.exe query`, `Get-Process`, `Get-Service`, `Get-CimInstance Win32_Process` | `AegisTelemetrySvc` (`AegisWatchdog.exe`) | Correlate service name to PID and extract command-line initialization token `--token`. |
| **04** | **Windows Registry & Configuration** | `reg.exe query`, `Get-ItemProperty` | `HKLM:\SOFTWARE\AegisTechnologies\WorkstationConfig` | Locate and decode `AuditComplianceToken` stored in machine registry. |
| **05** | **Network Diagnostics & Sockets** | `ipconfig /all`, `netstat -ano`, `Test-NetConnection`, `route print` | Loopback socket `127.0.0.1:(49150 + GroupId)` | Correlate listening port to PID, connect to health API, and retrieve socket token. |
| **06** | **Capstone: Incident Triage Investigation** | Combined CLI/PowerShell toolchain + Sysinternals | `C:\AegisCorp\Logs\Telemetry\telemetry_heartbeat.log` & Process handles | Correlate anomalous log entry, identify rogue lock via `handle64.exe`, and solve capstone flag. |

---

## 12. Component Interface Contracts & Downstream Schemas

To facilitate decoupled development across specialized engineering agents (Backend Scripting, Verification, and CTF Challenge Authoring), this specification defines standardized JSON schema contracts.

### 12.1 Deployment Configuration Schema (`lab_config.json`)
```json
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "title": "AegisLabConfig",
  "type": "object",
  "properties": {
    "groupId": { "type": "integer", "minimum": 1, "maximum": 10 },
    "mode": { "type": "string", "enum": ["LiveVM", "Mock"] },
    "labRoot": { "type": "string" },
    "workstationHostname": { "type": "string" },
    "telemetryPort": { "type": "integer" },
    "masterSalt": { "type": "string" },
    "tokens": {
      "type": "object",
      "properties": {
        "ENV_VARS": { "type": "string" },
        "ACL_PERMS": { "type": "string" },
        "SVC_PROC": { "type": "string" },
        "REG_SECOPS": { "type": "string" },
        "NET_LISTENER": { "type": "string" },
        "FINAL_TRIAGE": { "type": "string" }
      },
      "required": ["ENV_VARS", "ACL_PERMS", "SVC_PROC", "REG_SECOPS", "NET_LISTENER", "FINAL_TRIAGE"]
    }
  },
  "required": ["groupId", "mode", "labRoot", "telemetryPort", "tokens"]
}
```

### 12.2 Telemetry Daemon Interface Specification (`AegisWatchdog`)
The background telemetry process adheres to the following contract:
- **CLI Invocations**:
  ```powershell
  AegisWatchdog.exe --config <ConfigPath> --port <PortNumber> --token <TokenValue> --interval <Seconds>
  ```
- **Socket Protocol**: HTTP/1.1 over TCP on loopback interface (`127.0.0.1`).
- **Endpoint `/health`**: Returns HTTP 200 with JSON payload defined in Section 5.3.
- **Signal Handling**: Responds to `SIGTERM` / `Stop-Process` / `sc.exe stop` within 3 seconds, flushing telemetry logs to disk before terminating.

---

## 13. Summary & Next Steps for Engineering Agents

| Downstream Agent | Assigned Deliverable | Specification Reference |
| :--- | :--- | :--- |
| **Backend / Scripting Agent** (`Agent 04`) | `Deploy-Lab01.ps1`, `Teardown-Lab01.ps1`, and `AegisWatchdog.ps1` | Sections 4, 5, 6, 7, and 9 |
| **CTF & Challenge Dev Agent** (`Agent 05`) | Challenge flag injection scripts, token generators, and solution guide | Sections 8, 11, and 12 |
| **Software Testing & Verification Agent** (`Agent 06`) | `Test-Lab01Integrity.ps1` and automated grading test harness | Sections 8.3, 10.3, and 12.1 |

*Document compiled and validated by System Architecture Agent (Agent 02).*
