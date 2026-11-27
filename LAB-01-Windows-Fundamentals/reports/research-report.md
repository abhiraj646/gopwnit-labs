# LAB-01: Windows Fundamentals and Command Line
## Comprehensive Curriculum Research & Pedagogical Architecture Report

- **Document Identifier:** `AEGIS-LAB01-RES-001`
- **Revision:** `1.0.0`
- **Classification:** Internal Training / Engineering Research
- **Author:** Research & Documentation Agent (Agent 01)
- **Target Organization:** Aegis Technologies (Cyber Defense Engineering & MSSP Operations)
- **Target Audience:** Junior Security Analysts (SOC Tier-1), Systems Administrators, Cybersecurity Apprentices
- **Laboratory Identity:** LAB-01: Windows Fundamentals & Command Line
- **Target Platform:** Windows 11 Enterprise (x64, Build 22H2 / 23H2)
- **Estimated Completion Duration:** 120 Minutes
- **Execution Mode:** Hands-on Guided Laboratory & Practical Incident Simulation

---

## Table of Contents

1. [Executive Summary & Enterprise Lab Overview](#1-executive-summary--enterprise-lab-overview)
   - 1.1 Executive Summary
   - 1.2 Enterprise Operational Scenario: Aegis Technologies Workstation Triage
   - 1.3 Target Audience, Prerequisites, and Competency Goals
   - 1.4 Lab Infrastructure, Technical Specs, and Target Environment
2. [Deconstruction of Reference Curricula](#2-deconstruction-of-reference-curricula)
   - 2.1 TryHackMe Windows Fundamentals 1 (GUI, Desktop, Explorer, System Info, Task Manager, UAC)
   - 2.2 TryHackMe Windows Fundamentals 2 (msconfig, compmgmt, Services, Registry, Event Viewer, Env Variables)
   - 2.3 TryHackMe Windows Command Line (CMD vs PowerShell, Filesystem, Process/Service, Network, Identity)
   - 2.4 Structural Strengths and Critical Deficiencies in Existing Paradigms
3. [Gap Analysis & Pedagogical Innovations for Aegis Technologies](#3-gap-analysis--pedagogical-innovations-for-aegis-technologies)
   - 3.1 Systematic Gap Analysis Matrix
   - 3.2 Pedagogical Framework: Threat-Informed Incident Triage
   - 3.3 Modern Windows 11 OS Alignment (Terminal, Modern Settings vs Win32 Applets)
   - 3.4 Dual-Stack Operational Competency: String Streams (CMD) vs Object Pipelines (PowerShell)
   - 3.5 MITRE ATT&CK Framework Mapping
4. [Detailed Mapping of 14 Core Learning Objectives](#4-detailed-mapping-of-14-core-learning-objectives)
   - LO-01: Host Identity & Hardware Architecture Discovery
   - LO-02: File System Navigation & Hidden Attribute Inspection
   - LO-03: User Account & Security Group Privilege Enumeration
   - LO-04: Running Process Inspection & Process Parentage Auditing
   - LO-05: Windows Service Discovery & State Management
   - LO-06: Network Adapter Configuration & IP Stack Triage
   - LO-07: Active Socket & Listening Port Inspection
   - LO-08: Windows Registry Hive Traversal & Value Extraction
   - LO-09: Windows Event Log Triage & Security Event Analysis
   - LO-10: Environment Variable Auditing & Path Hijacking Awareness
   - LO-11: Scheduled Task Enumeration & Persistence Hunting
   - LO-12: User Account Control (UAC) Architecture & Token Integrity Analysis
   - LO-13: Storage Volume & Disk Geometry Discovery
   - LO-14: PowerShell Pipeline Mastery, Filtering & Object Transformation
   - Comprehensive Dual-Stack Technical Command Reference Matrix
5. [Cognitive Progression Map (Bloom's Taxonomy) Across Tasks 01 to 10](#5-cognitive-progression-map-blooms-taxonomy-across-tasks-01-to-10)
   - 5.1 Bloom's Taxonomy Cognitive Hierarchy Matrix
   - 5.2 Task-by-Task Pedagogical Specifications (Tasks 01 – 10)
   - 5.3 Learning Velocity and Scaffolding Curve
6. [Verification Criteria & Educational Effectiveness Metrics](#6-verification-criteria--educational-effectiveness-metrics)
   - 6.1 Multi-Tiered Evaluation Rubric
   - 6.2 Automated Validation Framework & State Verification
   - 6.3 Anti-Guessing, Non-Trivial Challenge Design & AI-Solver Resistance
   - 6.4 Educational Efficacy Assessment Protocol

---

## 1. Executive Summary & Enterprise Lab Overview

### 1.1 Executive Summary

Modern cybersecurity operations require security analysts, incident responders, and IT engineers to possess deep, hands-on fluency in the Windows operating system. As the operating system supporting over 70% of enterprise desktop endpoints and the vast majority of corporate identity infrastructure (Active Directory / Microsoft Entra ID), Windows represents both the primary workstation environment and the most frequent attack surface encountered during breaches.

Traditional educational labs—such as TryHackMe's *Windows Fundamentals* series—frequently isolate GUI components from CLI commands, rely on legacy operating system interfaces (Windows 7/10 legacy control applets), and focus on passive trivia discovery (e.g., "what is the build version?"). While these approaches introduce basic vocabulary, they fail to cultivate operational diagnostic skills, command-line muscle memory, or threat hunting mindset required in enterprise Security Operations Centers (SOC).

**LAB-01: "Windows Fundamentals and Command Line"** bridges this pedagogical chasm. Designed for **Aegis Technologies**, a simulated cybersecurity engineering firm and managed security service provider (MSSP), this lab immerses learners in a structured 120-minute operational onboarding curriculum. Rather than clicking through static menus in a vacuum, students execute system audits, security baseline inspections, network socket analysis, and registry forensics on an authentic **Windows 11 Enterprise** workstation (`AEGIS-WS01`).

```
+----------------------------------------------------------------------------------------------------+
|                                    LAB-01 ARCHITECTURAL OVERVIEW                                    |
+----------------------------------------------------------------------------------------------------+
|  Target OS:       Windows 11 Enterprise (x64)                                                      |
|  Difficulty:      Beginner to Intermediate Foundations                                             |
|  Time Budget:     120 Minutes                                                                      |
|  Core Focus:      Dual-Stack Command Execution (CMD & PowerShell) + GUI Administrative Tools       |
|  Context:         Aegis Technologies SOC Tier-1 Workstation Baseline & Incident Triage             |
|  Pedagogy:        Bloom's Taxonomy Progression (Remember -> Apply -> Analyze -> Evaluate)          |
|  Frameworks:      MITRE ATT&CK (Discovery, Persistence, Privilege Escalation)                     |
+----------------------------------------------------------------------------------------------------+
```

### 1.2 Enterprise Operational Scenario: Aegis Technologies Workstation Triage

To maximize retention and engagement, the lab operates under an authentic enterprise operational narrative:

> **Operational Briefing:**  
> You have recently joined the Security Operations Center (SOC) at **Aegis Technologies** as a Tier-1 Incident Response Apprentice. Aegis Technologies manages critical infrastructure and enterprise IT security for high-value defense sub-contractors and fintech clients.
>
> An alert has been generated by the internal Endpoint Detection & Response (EDR) telemetry on a developer workstation assigned to user `jdoe` on workstation **`AEGIS-WS01`**. Abnormal background connections and unapproved system configuration changes were detected shortly before the employee departed for annual leave.
>
> Your senior SOC lead has assigned you to log into `AEGIS-WS01`, establish an environmental baseline, inspect running processes, analyze system services, audit the registry, triage active network connections, inspect event logs, and uncover potential artifacts of unauthorized persistence or misconfiguration. You will execute this investigation using both native Windows administrative graphical utilities (MMC, Task Manager, Event Viewer, Registry Editor) and dual command-line environments (Command Prompt `cmd.exe` and Windows PowerShell `powershell.exe`).

This framing transforms passive instruction into an active cyber hygiene and forensic triage operation. Every command executed yields actionable intelligence relevant to defense and system reliability.

### 1.3 Target Audience, Prerequisites, and Competency Goals

#### Target Audience
- Entry-level SOC Analysts (Tier-1) onboarding into enterprise security environments.
- Systems Support and Desktop Support Technicians transitioning into junior security or systems engineering roles.
- Cyber competition participants, university students, and CTF practitioners seeking a solid foundation in Windows internals and command-line execution.

#### Prerequisites
- Basic computer literacy: understanding of files, folders, executable programs, and basic computer networks (IP addresses, subnets, ports).
- Familiarity with keyboard navigation and basic terminal interaction (any shell).
- No prior Windows programming or advanced scripting knowledge required.

#### High-Level Competency Goals
Upon successful completion of LAB-01, students will be capable of:
1. Interrogating system architecture, hardware inventory, and OS build versions without relying on third-party tools.
2. Navigating the Windows NT File System (NTFS), managing access permissions, and identifying hidden/system files and Alternate Data Streams (ADS).
3. Auditing local security principals, user privileges, and local administrative group memberships using both legacy Net commands and modern PowerShell cmdlets.
4. Analyzing running processes, parent-child relationships, process image paths, and system resource utilization via GUI (Task Manager) and CLI (`tasklist`, `Get-Process`).
5. Auditing background Windows Services, analyzing startup types, binaries, and service account contexts.
6. Investigating the host network configuration, default gateways, DNS resolvers, active TCP sockets, and listening network daemons.
7. Navigating the Windows Registry hierarchy (HKLM, HKCU), querying configuration keys, and understanding autorun persistence mechanisms.
8. Extracting and interpreting Windows Event Logs (Application, System, Security), specifically authentication events (Logon 4624, Logon Failure 4625, Process Creation 4688).
9. Evaluating User Account Control (UAC) mechanics, mandatory integrity levels, and token elevation requirements.
10. Applying PowerShell object-oriented pipelines (`Where-Object`, `Select-Object`, `Sort-Object`) to automate administrative discovery and forensic data extraction.

### 1.4 Lab Infrastructure, Technical Specs, and Target Environment

The laboratory environment is deployed on a standardized, sandboxed virtual machine:

- **Host Operating System:** Windows 11 Enterprise (Version 22H2/23H2, x64)
- **Host Name:** `AEGIS-WS01`
- **Domain Context:** Workgroup mode with mock corporate Active Directory artifacts (`CORP.AEGIS.LOCAL` simulated DNS/registry entries).
- **Primary User Accounts:**
  - `aegis-analyst` (Standard User with elevation permissions for lab exercises)
  - `Administrator` (Built-in Local Admin, disabled or protected)
  - `jdoe` (Standard developer account with simulated triage artifacts)
  - `aegis-svc-backup` (Simulated local service account)
- **Installed Consoles:**
  - Windows Terminal (v1.18+) featuring configured tabs for `Command Prompt (CMD)` and `Windows PowerShell (v5.1)`
  - Standard Windows Administrative Tooling: Computer Management (`compmgmt.msc`), Task Manager (`taskmgr.exe`), Event Viewer (`eventvwr.msc`), Registry Editor (`regedit.exe`), Services (`services.msc`), System Configuration (`msconfig.exe`), Local Security Policy (`secpol.msc`).
- **Network Sandbox:** Isolated host-only or private virtual network (`10.10.50.0/24`) with an emulated default gateway (`10.10.50.1`) and mock intranet file share, preventing accidental internet exposure while maintaining realistic network stack outputs.

---

## 2. Deconstruction of Reference Curricula

To architect an enterprise-grade training laboratory, we conducted a rigorous technical deconstruction of three baseline industry benchmark rooms from TryHackMe:
1. **TryHackMe: Windows Fundamentals 1**
2. **TryHackMe: Windows Fundamentals 2**
3. **TryHackMe: Windows Command Line**

```
+----------------------------------------------------------------------------------------------------+
|                                REFERENCE CURRICULUM DECONSTRUCTION                                 |
+-----------------------------------+----------------------------------+-----------------------------+
| THM Windows Fundamentals 1        | THM Windows Fundamentals 2       | THM Windows Command Line    |
+-----------------------------------+----------------------------------+-----------------------------+
| • Windows GUI & Desktop           | • System Configuration (msconfig)| • Command Shell Philosophy  |
| • File Explorer & Navigation      | • Computer Management (compmgmt) | • Directory / File Traversal|
| • System Information (msinfo32)   | • Windows Services Architecture  | • File Attribute Modifiers  |
| • Task Manager (Performance/Proc) | • Windows Registry Structure     | • Process / Service CLI     |
| • User Account Control (UAC)      | • Event Viewer & Audit Logs      | • Networking Diagnostics    |
| • Windows Settings vs Control Pnl | • Environment Variables          | • User & Group Management   |
+-----------------------------------+----------------------------------+-----------------------------+
```

### 2.1 TryHackMe Windows Fundamentals 1

#### Structural Scope & Modules
TryHackMe Windows Fundamentals 1 serves as an initial exposure to the Windows operating system GUI. It covers:
1. **Introduction & Operating System History:** High-level evolution of Windows NT architecture.
2. **The Desktop & Start Menu:** Interacting with the graphical shell (`explorer.exe`), locating the start menu, and launching native applications.
3. **File Explorer:** Navigating drives (`C:\`), directory trees, file extensions, and basic folder view properties (showing hidden files).
4. **System Information (`msinfo32.exe`):** Viewing hardware resources, OS edition, OS build, system type (x64-based PC), and BIOS mode.
5. **Resource Monitoring with Task Manager (`taskmgr.exe`):** Viewing running applications, background processes, CPU/Memory/Disk utilization graphs, and process termination.
6. **User Account Control (UAC):** Introduction to security prompts, elevation dialogs, and consent prompts for administrative actions.
7. **Control Panel vs. Modern Windows Settings:** Dissecting the bifurcated administrative settings architecture in modern Windows.

#### Pedagogical Strengths
- **Low Barrier to Entry:** Beginners with zero prior Windows systems experience can immediately orient themselves visually.
- **Visual Feedback:** GUI tools like Task Manager provide instant visual gratification regarding CPU graphs and resource utilization.
- **Security Concept Introduction:** Introduces the concept that standard users should not run with unfettered administrative privileges via UAC.

#### Critical Deficiencies & Pedagogical Gaps
- **Superficial Questioning:** Room questions focus almost entirely on static string copying (e.g., "What is the OS Name?", "What is the BIOS Mode?"). These require no problem-solving or diagnostic reasoning.
- **Outdated Interface Assets:** Visuals rely on Windows 10 (or even Windows 7 styled applets), creating disorientation when students encounter Windows 11's redesigned Task Manager, context menus, and unified settings.
- **Absence of Command-Line Linkage:** Fails to connect GUI representations with underlying command-line or programmatic equivalents (e.g., viewing memory in Task Manager without explaining how `systeminfo` or `Get-Process` retrieves the exact same data).
- **No Threat Relevance:** UAC is explained purely as a pop-up annoyance rather than a foundational security boundary involving token filtering, integrity levels (Low, Medium, High, System), and bypass vectors.

### 2.2 TryHackMe Windows Fundamentals 2

#### Structural Scope & Modules
TryHackMe Windows Fundamentals 2 attempts to transition into system administration and operating system internals:
1. **System Configuration (`msconfig.exe`):** General startup selection (Normal, Diagnostic, Selective), Boot options (Safe Boot), and Services tab.
2. **Computer Management (`compmgmt.msc`):** The primary Microsoft Management Console (MMC) snap-in aggregator, encompassing Task Scheduler, Event Viewer, Shared Folders, Local Users and Groups, and Device Manager.
3. **Windows Services (`services.msc`):** Background daemons, startup types (Automatic, Manual, Disabled), service states (Running, Stopped), and the `LocalSystem` account.
4. **The Windows Registry (`regedit.exe`):** Central hierarchical database. Covers the five primary root hives:
   - `HKEY_LOCAL_MACHINE` (HKLM)
   - `HKEY_CURRENT_USER` (HKCU)
   - `HKEY_USERS` (HKU)
   - `HKEY_CLASSES_ROOT` (HKCR)
   - `HKEY_CURRENT_CONFIG` (HKCC)
5. **Windows Event Viewer (`eventvwr.msc`):** The centralized system event logging repository. Covers Windows Logs (Application, Security, Setup, System) and Event IDs (e.g., Event ID 4624 for successful logon).
6. **Environment Variables:** System variables vs User variables, Path variable mechanics, and system execution search order.

#### Pedagogical Strengths
- **Introduction to Core Administrative Workbenches:** Exposes students to the MMC console framework, which remains the operational standard for enterprise Windows administration.
- **Registry Decomposition:** Demystifies the registry from being a "black box" into structured hives, keys, and values (REG_SZ, REG_DWORD).
- **Log Review Fundamentals:** Introduces the concept of audit logs and historical event tracing.

#### Critical Deficiencies & Pedagogical Gaps
- **Lack of Hands-on Interactivity in msconfig:** In modern Windows 10/11, startup application management has been completely relocated from `msconfig` to Task Manager and Windows Settings. Teaching `msconfig` for startup optimization is anachronistic and confusing.
- **Absence of Command-Line Equivalents:** The room teaches Registry Editor purely via GUI point-and-click, ignoring the `reg.exe` utility and PowerShell `Get-ItemProperty` cmdlets that are required in SOC incident response.
- **Passive Event Viewer Filtering:** Students are asked to locate a single pre-baked event log rather than learning XPath queries, XML filtering, or the `wevtutil` / `Get-WinEvent` tools essential for real-world log triage.
- **Disconnect from Cyber Attacks:** The registry is presented as a configuration store without demonstrating *why* attackers target it (Run keys for persistence, SAM hive dumping, disablement of Windows Defender).

### 2.3 TryHackMe Windows Command Line

#### Structural Scope & Modules
TryHackMe Windows Command Line introduces terminal-based interactions:
1. **Command Line Basics:** Launching `cmd.exe`, understanding the prompt `C:\Users\username>`, paths, and flags/switches (`/?`).
2. **Filesystem Navigation & Operations:** `dir`, `cd`, `type`, `copy`, `move`, `del`, `mkdir`, `rmdir`.
3. **File Attributes (`attrib.exe`):** Viewing and modifying attributes: Read-Only (`R`), Archive (`A`), System (`S`), Hidden (`H`).
4. **Process & Service Management:** `tasklist`, `taskkill /PID /F`, `sc.exe query`, `sc.exe start/stop`.
5. **Network Configuration & Diagnostics:** `ipconfig`, `ipconfig /all`, `ping`, `tracert`, `netstat -ano`, `nslookup`.
6. **User and Group Management (`net.exe`):** `net user`, `net user username`, `net user username password /add`, `net localgroup administrators username /add`.

#### Pedagogical Strengths
- **Essential Command Coverage:** Successfully identifies the core legacy Win32 utilities that every system administrator and attacker relies on.
- **Hands-on Execution:** Requires active terminal typing, helping learners overcome terminal intimidation.
- **Practical Troubleshooting:** Teaches networking diagnostics (`ping`, `ipconfig`, `netstat`) that transfer directly to helpdesk and SOC environments.

#### Critical Deficiencies & Pedagogical Gaps
- **PowerShell Omission:** The room focuses almost exclusively on legacy `cmd.exe`. Modern enterprise administration and incident response operate primarily in PowerShell. Learners are left unaware of object pipelines, cmdlets, or execution policies.
- **String Parsing vs. Structured Data:** Students are not taught how to format, filter, or pipe data efficiently, leaving them unprepared for analyzing outputs with hundreds of lines.
- **No Living-off-the-Land (LotL) Context:** Tools like `attrib`, `sc`, `net user`, and `tasklist` are the exact binaries adversaries abuse during discovery and persistence. The curriculum ignores this vital context.
- **No Error Handling or Troubleshooting:** Commands are presented under ideal conditions without explaining common pitfalls (e.g., path quoting, permission denial, elevated shell requirements).

### 2.4 Structural Strengths and Critical Deficiencies in Existing Paradigms

A critical evaluation of existing public lab architectures reveals fundamental pedagogical patterns:

```mermaid
flowchart TD
    subgraph Legacy_Approach["Traditional THM Approach (Siloed & Passive)"]
        A1["GUI Fundamentals Room"] -->|Zero Command Context| A2["Isolated Settings Exploration"]
        A2 -->|Static Trivia Copying| A3["Build Number / RAM Queries"]
        B1["CLI Fundamentals Room"] -->|Pure CMD / No PowerShell| B2["Rote Command Typing"]
        B2 -->|No Incident Context| B3["Disjointed File Creation"]
    end

    subgraph Aegis_Integrated["Aegis Enterprise Approach (Integrated & Threat-Informed)"]
        C1["Enterprise Scenario: Host AEGIS-WS01"] --> C2["Dual-Stack Command Execution"]
        C2 --> C3["CMD Legacy + PowerShell Modern"]
        C3 --> C4["Visual Verification in GUI MMC"]
        C4 --> C5["Forensic Triage & Threat Hunting"]
        C5 --> C6["Automated State Validation"]
    end
```

To achieve enterprise relevance, LAB-01 dismantles these silos, providing an integrated dual-stack (GUI + CMD + PowerShell) learning journey wrapped in an authentic threat-hunting context.

---

## 3. Gap Analysis & Pedagogical Innovations for Aegis Technologies

### 3.1 Systematic Gap Analysis Matrix

The following matrix formally contrasts the limitations of legacy training paradigms with the architectural innovations implemented in Aegis Technologies' LAB-01:

| Architectural Dimension | Legacy Public Labs (e.g., THM WF1, WF2, WCL) | Aegis Technologies LAB-01 Engineering Standard | Pedagogical Rationale & Operational Value |
| :--- | :--- | :--- | :--- |
| **Operating System Target** | Legacy Windows 7, Windows Server 2016, or Windows 10 (Build <1909) | **Windows 11 Enterprise (22H2/23H2 x64)** | Modern enterprises have standardized on Windows 11. Familiarity with the Windows 11 shell, redesigned Task Manager, and Terminal app is essential for modern hires. |
| **Terminal Environment** | Monolithic legacy `cmd.exe` running in legacy conhost console | **Windows Terminal** hosting side-by-side tabs for **CMD** and **Windows PowerShell 5.1/7** | Teaches modern tabbed console workflows, profile selection, keyboard shortcuts (`Ctrl+Shift+T`), and copy-paste buffer standards. |
| **Command-Line Paradigm** | String-based legacy CMD only (`dir`, `tasklist`, `net`) | **Dual-Stack Fluency:** Every task pairs legacy Win32 utilities with native **PowerShell Object Cmdlets** | In real enterprises, analysts must understand both CMD (used heavily in adversary batch scripts) and PowerShell (used for enterprise automation and triage). |
| **Data Processing Methodology** | Manual visual inspection of terminal scrolling text | **Object Pipeline & Filtering:** Mastering `Where-Object`, `Select-Object`, `Sort-Object`, and `fl` | Real triage outputs contain thousands of lines. Analysts must learn to filter and extract actionable indicators instantly. |
| **Scenario & Narrative Context** | Disjointed, abstract questions ("What is the computer name?", "Create folder test") | **Enterprise Onboarding & SOC Incident Triage** (`AEGIS-WS01` baseline & suspicious artifact audit) | Provides intrinsic motivation. Learners understand *why* they are running commands and how outputs relate to corporate security posture. |
| **Security Framework Alignment** | None; generic IT helpdesk framing | Explicit mapping to **MITRE ATT&CK** Enterprise Discovery, Persistence, and Execution techniques | Positions fundamental system navigation as the prerequisite foundation for threat detection and adversary emulation. |
| **UAC & Privilege Realism** | Superficial explanation of popup notification sliders | Deep dive into **Mandatory Integrity Levels** (`whoami /groups`), Token Elevation, and Admin context | Prepares learners to understand security boundaries, privilege separation, and the technical mechanics behind UAC bypasses. |
| **Registry & Persistence** | Static read-only clicking through `regedit` | Querying registry run keys, startup keys, and services via both CLI (`reg query`, `Get-ItemProperty`) and GUI | Demonstrates how malware establishes persistence and how defenders detect unauthorized registry keys. |
| **Event Logging** | Scrolling through Event Viewer GUI looking for pre-highlighted events | Extracting event logs using CLI (`wevtutil`, `Get-WinEvent`) with specific Event IDs (4624, 4625, 4688) | Equips learners with programmatic log extraction skills used when remoting into hosts or analyzing triage packages. |

### 3.2 Pedagogical Framework: Threat-Informed Incident Triage

To transition learners from passive consumers of information to analytical problem-solvers, LAB-01 employs **Threat-Informed Incident Triage**. Instead of presenting commands as arbitrary syntax to memorize, each module presents a specific investigative question grounded in enterprise defense:

```
Investigative Prompt (Scenario)
  │
  ├─► Primary Diagnostic Action (Execute CMD / PowerShell Command)
  │     │
  │     └─► Structured Output Analysis (Filter, Sort, Select)
  │
  ├─► Corroborating Graphical Verification (Verify in MMC / TaskMgr / Regedit)
  │
  └─► Threat Interpretation (Identify anomaly, persistence, or configuration baseline)
```

By enforcing this four-step diagnostic cycle, learners continuously correlate command-line outputs with GUI system states, solidifying their mental model of the Windows operating system architecture.

### 3.3 Modern Windows 11 OS Alignment

Windows 11 introduced substantial architectural and aesthetic overhauls that frequently confuse newcomers trained on Windows 7/10:
- **Redesigned Task Manager:** Navigation migrated from horizontal tabs to a vertical sidebar navigation pane (Processes, Performance, App history, Startup apps, Users, Details, Services). LAB-01 trains students directly on this modern interface.
- **Windows Terminal as Default Shell:** Windows 11 establishes Windows Terminal as the default host. Students learn multi-tab management, splitting panes (`Alt+Shift+Plus` / `Alt+Shift+Minus`), and switching between CMD, PowerShell, and administrative consoles.
- **Unified Settings vs Classic Applets:** Navigation between `ms-settings:` and classic `.cpl` / `.msc` snap-ins is clarified, teaching students when to use the lightweight modern settings and when the full-fledged MMC console is required.
- **Context Menus & File Explorer:** Modern Windows 11 File Explorer features a streamlined ribbon and compact context menu ("Show more options"). Students learn both GUI shortcuts and terminal commands to bypass GUI limitations.

### 3.4 Dual-Stack Command Mastery: String Streams (CMD) vs Object Pipelines (PowerShell)

A core pedagogical pillar of LAB-01 is establishing absolute clarity regarding the differences between legacy Command Prompt (`cmd.exe`) and Windows PowerShell (`powershell.exe`):

```
Legacy Command Prompt (cmd.exe)
  [Command] ───► Standard Output (Raw Text Stream) ───► grep / findstr (String Parsing)

Windows PowerShell (powershell.exe)
  [Cmdlet]  ───► Output (.NET System.Object) ─────────► Where-Object (Property Filtering)
                                                      ► Select-Object (Property Projection)
                                                      ► Export-Csv / Out-GridView
```

1. **Command Prompt (`cmd.exe`):**
   - Outputs streams of raw characters/text (`stdout`).
   - Manipulation requires string searching utilities (`findstr`, `more`, basic batch loops).
   - Indispensable for backwards compatibility, legacy administration, and understanding living-off-the-land adversary scripts.
2. **Windows PowerShell (`powershell.exe`):**
   - Outputs structured, strongly-typed **.NET objects** possessing properties, methods, and types.
   - Pipelining passes rich objects between cmdlets (`Verb-Noun` format) rather than unparsed strings.
   - Enables precise filtering (e.g., `Where-Object WorkingSet -gt 100MB`) without brittle string manipulation.

In LAB-01, students execute parallel investigations: first utilizing the fast, ubiquitous CMD command to obtain raw visibility, followed by the PowerShell cmdlet to filter, sort, and transform the data into actionable intelligence.

### 3.5 MITRE ATT&CK Framework Mapping

LAB-01 explicitly maps each fundamental administrative technique to the **MITRE ATT&CK Enterprise Matrix**. This contextualization ensures learners understand that routine discovery commands are identical to the techniques adversaries execute during the post-compromise reconnaissance phase:

| LAB-01 Focus Area | Native Commands Tested | MITRE ATT&CK Technique ID | Technique Name | Tactic |
| :--- | :--- | :--- | :--- | :--- |
| System Architecture | `systeminfo`, `Get-ComputerInfo` | **T1082** | System Information Discovery | Discovery |
| File & Directory Traversal | `dir`, `attrib`, `Get-ChildItem` | **T1083** | File and Directory Discovery | Discovery |
| Account Enumeration | `net user`, `Get-LocalUser`, `whoami` | **T1087.001** | Account Discovery: Local Account | Discovery |
| Process Enumeration | `tasklist`, `Get-Process` | **T1057** | Process Discovery | Discovery |
| Service Discovery | `sc query`, `Get-Service` | **T1007** | System Service Discovery | Discovery |
| Network Architecture | `ipconfig /all`, `Get-NetIPAddress` | **T1016** | System Network Configuration Discovery | Discovery |
| Network Connections | `netstat -ano`, `Get-NetTCPConnection`| **T1049** | System Network Connections Discovery | Discovery |
| Registry Persistence | `reg query`, `Get-ItemProperty` | **T1012** / **T1547.001** | Query Registry / Registry Run Keys | Discovery / Persistence |
| Event Log Auditing | `wevtutil`, `Get-WinEvent` | **T1654** | Log Enumeration | Discovery |
| Scheduled Tasks | `schtasks`, `Get-ScheduledTask` | **T1053.005** | Scheduled Task/Job: Scheduled Task | Persistence / Execution |
| Privilege & UAC | `whoami /priv`, `whoami /groups` | **T1033** / **T1548.002** | System Owner/User Discovery / Bypass UAC | Discovery / Priv Esc |

---

## 4. Detailed Mapping of 14 Core Learning Objectives

This section details the 14 core learning objectives (LO-01 through LO-14) governing LAB-01. Each objective is deconstructed with its operational description, required CMD utilities, required PowerShell cmdlets, key parameter flags, anticipated output schema, and enterprise SOC relevance.

```
+----------------------------------------------------------------------------------------------------+
|                                    14 CORE LEARNING OBJECTIVES                                     |
+----------------------------------------------------------------------------------------------------+
| LO-01: Host Identity & System Architecture      LO-08: Windows Registry Hive Traversal             |
| LO-02: File System Navigation & Attributes      LO-09: Windows Event Log Triage & Auditing         |
| LO-03: User Account & Security Groups           LO-10: Environment Variables & Path Hijacking      |
| LO-04: Running Process & Parentage Auditing     LO-11: Scheduled Task Enumeration & Auditing       |
| LO-05: Windows Services & Background Daemons    LO-12: UAC Architecture & Token Integrity          |
| LO-06: Network Configuration & DNS Triage       LO-13: Storage Volume & Disk Geometry Discovery    |
| LO-07: Active Socket & Listening Port Triage    LO-14: PowerShell Pipeline & Object Mastery        |
+----------------------------------------------------------------------------------------------------+
```

---

### LO-01: Host Identity & Hardware Architecture Discovery
- **Objective Statement:** Interrogate the operating system build, system architecture (x64/ARM), hardware resources (physical RAM, CPU), domain/workgroup membership, and install date without graphical dependencies.
- **CMD Command:** `systeminfo`, `hostname`
- **PowerShell Cmdlet:** `Get-ComputerInfo`, `Get-CimInstance Win32_OperatingSystem`
- **Key Parameters / Switches:**
  - `systeminfo | findstr /B /C:"OS Name" /C:"OS Version" /C:"System Type"`
  - `Get-ComputerInfo -Property OsName, OsVersion, OsHardwareAbstractionLayer, CsDomain`
- **Expected Output Pattern:**
  ```text
  OS Name:                   Microsoft Windows 11 Enterprise
  OS Version:                10.0.22621 N/A Build 22621
  System Type:               x64-based PC
  Registered Owner:          Aegis Technologies
  Total Physical Memory:     8,192 MB
  ```
- **SOC / Security Relevance:** Rapid verification of patch baseline, OS architecture (vital for exploit targeting / compatibility), and whether the endpoint is domain-joined or standalone.

---

### LO-02: File System Navigation & Hidden Attribute Inspection
- **Objective Statement:** Navigate NTFS directory structures, discover hidden and system files, manipulate file attributes, and identify Alternate Data Streams (ADS).
- **CMD Command:** `dir /A`, `attrib`, `type`
- **PowerShell Cmdlet:** `Get-ChildItem -Force`, `Get-Item -Stream *`, `Get-Content`
- **Key Parameters / Switches:**
  - `dir /a:h /s C:\Users\jdoe` (List all hidden files recursively)
  - `attrib +h +s malicious.ps1` / `attrib -h -s target.txt`
  - `dir /r` (List alternate data streams in CMD)
  - `Get-Item -Path document.pdf -Stream *` (Expose Zone.Identifier ADS)
- **Expected Output Pattern:**
  ```text
  Directory of C:\Users\jdoe\AppData\Local\Temp
  27/11/2026  09:14 AM   <DIR>          .
  27/11/2026  09:14 AM   <DIR>          ..
  27/11/2026  09:12 AM            2,048 staging.bin (Hidden, System)
  27/11/2026  09:15 AM               34 report.docx:Zone.Identifier:$DATA
  ```
- **SOC / Security Relevance:** Attackers frequently hide scripts and payloads using the `+h +s` attributes or store malicious code in Alternate Data Streams (`:$DATA`) to evade basic file explorer visibility.

---

### LO-03: User Account & Security Group Privilege Enumeration
- **Objective Statement:** Enumerate all local user accounts, identify account status (disabled, locked, password age), enumerate local group memberships (specifically `Administrators` and `Remote Desktop Users`), and inspect assigned user rights.
- **CMD Command:** `net user`, `net localgroup administrators`, `whoami /all`
- **PowerShell Cmdlet:** `Get-LocalUser`, `Get-LocalGroup`, `Get-LocalGroupMember -Group "Administrators"`
- **Key Parameters / Switches:**
  - `net user <username>` (Displays password last set, account active, group memberships)
  - `whoami /priv` (Lists all user token privileges such as `SeDebugPrivilege`, `SeImpersonatePrivilege`)
  - `Get-LocalUser | Select-Object Name, Enabled, LastLogon, PasswordRequired`
- **Expected Output Pattern:**
  ```text
  User name                    jdoe
  Full Name                    John Doe
  Account active               Yes
  Account expires              Never
  Local Group Memberships      *Users *Remote Desktop Users
  ```
- **SOC / Security Relevance:** Unauthorized local user creation or appending non-administrative accounts to the `Administrators` or `Remote Desktop Users` group is a primary post-exploitation persistence mechanism.

---

### LO-04: Running Process Inspection & Process Parentage Auditing
- **Objective Statement:** Inspect active processes, map Process IDs (PIDs) to session IDs and memory consumption, identify parent-child process relationships, and locate binary image paths.
- **CMD Command:** `tasklist /v`, `tasklist /svc`, `wmic process get Caption,ProcessId,ParentProcessId,ExecutablePath`
- **PowerShell Cmdlet:** `Get-Process`, `Get-CimInstance Win32_Process`
- **Key Parameters / Switches:**
  - `tasklist /fi "STATUS eq RUNNING" /svc` (Maps services hosting inside svchost.exe processes)
  - `Get-Process | Where-Object WorkingSet -gt 50MB | Sort-Object CPU -Descending`
  - `Get-CimInstance Win32_Process | Select-Object ProcessId, ParentProcessId, Name, CommandLine, Path`
- **Expected Output Pattern:**
  ```text
  ProcessId  ParentProcessId  Name             CommandLine                               Path
  ---------  ---------------  ----             -----------                               ----
  4112       1024             powershell.exe   powershell.exe -ExecutionPolicy Bypass    C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe
  ```
- **SOC / Security Relevance:** Adversaries spawn suspicious process trees (e.g., `winword.exe` spawning `powershell.exe` or `cmd.exe`). Inspecting image paths and parent-child hierarchy detects masquerading and code injection.

---

### LO-05: Windows Service Discovery & State Management
- **Objective Statement:** Enumerate installed Windows Services, inspect service display names, service binary paths, account execution contexts (`LocalSystem`, `NetworkService`, `LocalService`), and startup configurations.
- **CMD Command:** `sc.exe query`, `sc.exe qc <ServiceName>`, `net start`
- **PowerShell Cmdlet:** `Get-Service`, `Get-CimInstance Win32_Service`
- **Key Parameters / Switches:**
  - `sc.exe qc AegisMonitoringSvc` (Query configuration: binary path, start type, account)
  - `Get-Service | Where-Object Status -eq 'Running'`
  - `Get-CimInstance Win32_Service | Select-Object Name, DisplayName, State, StartMode, PathName, StartName`
- **Expected Output Pattern:**
  ```text
  [SC] QueryServiceConfig SUCCESS
  SERVICE_NAME: AegisMonitoringSvc
          TYPE               : 10  WIN32_OWN_PROCESS
          START_TYPE         : 2   AUTO_START
          BINARY_PATH_NAME   : "C:\Program Files\Aegis\agent.exe"
          SERVICE_START_NAME : LocalSystem
  ```
- **SOC / Security Relevance:** Attackers abuse weak service permissions, unquoted service paths, or install malicious services for persistence and SYSTEM-level privilege escalation.

---

### LO-06: Network Adapter Configuration & IP Stack Triage
- **Objective Statement:** Discover network interface configurations, physical MAC addresses, IPv4/IPv6 lease information, default gateways, subnet masks, and configured DNS resolvers.
- **CMD Command:** `ipconfig /all`
- **PowerShell Cmdlet:** `Get-NetIPAddress`, `Get-NetIPConfiguration`, `Get-NetAdapter`
- **Key Parameters / Switches:**
  - `ipconfig /all`
  - `Get-NetIPConfiguration | Select-Object InterfaceAlias, IPv4Address, IPv4DefaultGateway, DnsServer`
  - `Get-DnsClientServerAddress -AddressFamily IPv4`
- **Expected Output Pattern:**
  ```text
  Ethernet adapter vEthernet (AegisCorp):
     Connection-specific DNS Suffix  . : aegis.local
     Description . . . . . . . . . . . : Hyper-V Virtual Ethernet Adapter
     Physical Address. . . . . . . . . : 00-15-5D-A2-34-11
     DHCP Enabled. . . . . . . . . . . : No
     IPv4 Address. . . . . . . . . . . : 10.10.50.42(Preferred)
     Subnet Mask . . . . . . . . . . . : 255.255.255.0
     Default Gateway . . . . . . . . . : 10.10.50.1
     DNS Servers . . . . . . . . . . . : 10.10.50.10
  ```
- **SOC / Security Relevance:** Rogue DNS resolvers facilitate Man-in-the-Middle (MitM) attacks. Network triage determines host network positioning and potential dual-homed pivot interfaces.

---

### LO-07: Active Socket & Listening Port Inspection
- **Objective Statement:** Audit active network sockets, differentiate between listening daemons (`LISTENING`) and established remote connections (`ESTABLISHED`), and resolve socket endpoints to specific Process IDs (PIDs).
- **CMD Command:** `netstat -ano`
- **PowerShell Cmdlet:** `Get-NetTCPConnection`, `Get-NetUDPEndpoint`
- **Key Parameters / Switches:**
  - `netstat -ano | findstr "ESTABLISHED"`
  - `Get-NetTCPConnection -State Established, Listen | Select-Object LocalAddress, LocalPort, RemoteAddress, RemotePort, State, OwningProcess`
  - Combining `Get-NetTCPConnection` with `Get-Process`:
    `Get-NetTCPConnection -State Listen | ForEach-Object { [PSCustomObject]@{ Port = $_.LocalPort; Process = (Get-Process -Id $_.OwningProcess).ProcessName; PID = $_.OwningProcess } }`
- **Expected Output Pattern:**
  ```text
  Proto  Local Address          Foreign Address        State           PID
  TCP    0.0.0.0:445            0.0.0.0:0              LISTENING       4
  TCP    10.10.50.42:49821      198.51.100.24:443      ESTABLISHED     3488
  ```
- **SOC / Security Relevance:** Established outbound connections to external public IPs on non-standard ports indicate potential command-and-control (C2) beaconing or data exfiltration.

---

### LO-08: Windows Registry Hive Traversal & Value Extraction
- **Objective Statement:** Navigate the Windows Registry hive architecture, query registry keys, identify value types (`REG_SZ`, `REG_DWORD`, `REG_MULTI_SZ`), and audit known autorun persistence locations.
- **CMD Command:** `reg query`
- **PowerShell Cmdlet:** `Get-ItemProperty`, `Get-Item`, `Get-ChildItem -Path Registry::`
- **Key Parameters / Switches:**
  - `reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Run"`
  - `reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run"`
  - `Get-ItemProperty -Path 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Run'`
  - `Get-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'`
- **Expected Output Pattern:**
  ```text
  HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Run
      SecurityHealth        REG_EXPAND_SZ    %windir%\system32\SecurityHealthSystray.exe
      AegisEDRAgent         REG_SZ           "C:\Program Files\Aegis\edr.exe" /background
      OneDriveUpdate        REG_SZ           "C:\Users\jdoe\AppData\Local\Temp\sync.bat"
  ```
- **SOC / Security Relevance:** The `Run` and `RunOnce` registry keys in HKLM and HKCU are the most common persistence mechanisms abused by commodity malware and advanced persistent threats (APTs).

---

### LO-09: Windows Event Log Triage & Security Event Analysis
- **Objective Statement:** Interrogate Windows Event Log channels (System, Application, Security), understand provider architectures, and extract high-value security events using command-line log query tools.
- **CMD Command:** `wevtutil qe`
- **PowerShell Cmdlet:** `Get-WinEvent`, `Get-EventLog` (legacy)
- **Key Parameters / Switches:**
  - `wevtutil qe Security /q:"*[System[(EventID=4624)]]" /c:3 /rd:true /f:text`
  - `Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4625} -MaxEvents 5`
  - `Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4688} -MaxEvents 10 | Select-Object TimeCreated, Message`
- **Expected Output Pattern:**
  ```text
  TimeCreated          Id   Message
  -----------          --   -------
  27/11/2026 09:18:22  4625 An account failed to log on. Subject: Security ID: S-1-0-0, Account Name: - ... Failure Reason: Unknown user name or bad password.
  ```
- **SOC / Security Relevance:** Event ID 4624 (Successful Logon), 4625 (Logon Failure - Brute Force detection), 4672 (Special Privileges Assigned), and 4688 (Process Creation with Command Line Logging) form the bedrock of host forensics.

---

### LO-10: Environment Variable Auditing & Path Hijacking Awareness
- **Objective Statement:** Enumerate Process, User, and System environment variables, inspect the `PATH` variable sequence, and identify risks associated with unquoted paths and writeable directories in `PATH`.
- **CMD Command:** `set`, `echo %PATH%`
- **PowerShell Cmdlet:** `Get-ChildItem Env:`, `$env:PATH -split ';'`
- **Key Parameters / Switches:**
  - `set USERPROFILE` / `set COMPUTERNAME`
  - `Get-Item Env:PATH | Select-Object -ExpandProperty Value`
  - `$env:PATH.Split(';') | ForEach-Object { [PSCustomObject]@{ Directory = $_; Exists = (Test-Path $_) } }`
- **Expected Output Pattern:**
  ```text
  Directory                                                    Exists
  ---------                                                    ------
  C:\Windows\system32                                          True
  C:\Windows                                                   True
  C:\Program Files\Aegis\Tools                                 True
  C:\Users\jdoe\AppData\Local\Microsoft\WindowsApps            True
  ```
- **SOC / Security Relevance:** Environment variables dictate binary execution order. A writeable folder placed early in the system `PATH` allows unprivileged users to execute DLL search-order hijacking or binary pre-emption.

---

### LO-11: Scheduled Task Enumeration & Persistence Hunting
- **Objective Statement:** Query the Windows Task Scheduler repository, identify user-created scheduled tasks, inspect task triggers (on logon, on boot, recurring), and extract executed action binaries and arguments.
- **CMD Command:** `schtasks /query /fo TABLE /v`
- **PowerShell Cmdlet:** `Get-ScheduledTask`, `Get-ScheduledTaskInfo`
- **Key Parameters / Switches:**
  - `schtasks /query /tn "AegisHealthCheck" /fo LIST /v`
  - `Get-ScheduledTask | Where-Object { $_.TaskPath -notlike '\Microsoft*' } | Select-Object TaskName, TaskPath, State`
  - `(Get-ScheduledTask -TaskName "AegisHealthCheck").Actions.Execute`
- **Expected Output Pattern:**
  ```text
  TaskName                 TaskPath   State     Actions
  --------                 --------   -----     -------
  AegisHealthCheck         \          Ready     C:\Program Files\Aegis\check.exe -telemetry
  UserSyncTask             \          Ready     cmd.exe /c C:\Users\jdoe\AppData\sync.bat
  ```
- **SOC / Security Relevance:** Attackers frequently create scheduled tasks (MITRE ATT&CK T1053.005) executing as `SYSTEM` to survive system reboots and maintain persistent footholds.

---

### LO-12: User Account Control (UAC) Architecture & Token Integrity Analysis
- **Objective Statement:** Examine User Account Control (UAC) mechanics, dissect split-token architecture, distinguish between Medium and High Mandatory Integrity Levels (MIL), and inspect token privileges.
- **CMD Command:** `whoami /groups`, `whoami /priv`
- **PowerShell Cmdlet:** `[System.Security.Principal.WindowsIdentity]::GetCurrent()`, `Get-ItemProperty HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System`
- **Key Parameters / Switches:**
  - `whoami /groups | findstr "Mandatory Label"`
  - `(Get-ItemProperty HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System).EnableLUA`
  - Comparing non-elevated prompt (`Mandatory Label\Medium Mandatory Level`) vs elevated prompt (`Mandatory Label\High Mandatory Level`).
- **Expected Output Pattern:**
  ```text
  Group Name                                  Type             SID          Attributes
  =========================================== ================ ============ ==================================================
  Mandatory Label\High Mandatory Level        Label            S-1-16-12288
  ```
- **SOC / Security Relevance:** Understanding UAC integrity levels prevents analysts from assuming an administrator account always runs code with administrative rights. Demonstrates why certain commands fail without elevation.

---

### LO-13: Storage Volume & Disk Geometry Discovery
- **Objective Statement:** Interrogate host physical storage drives, partition tables, file system types (NTFS, FAT32, ReFS), drive letters, and volume free space.
- **CMD Command:** `wmic logicaldisk get Caption,FileSystem,FreeSpace,Size`, `fsutil fsinfo drives`
- **PowerShell Cmdlet:** `Get-Volume`, `Get-Disk`, `Get-Partition`
- **Key Parameters / Switches:**
  - `Get-Volume | Select-Object DriveLetter, FileSystemLabel, FileSystem, SizeRemaining, Size`
  - `Get-PSDrive -PSProvider FileSystem`
- **Expected Output Pattern:**
  ```text
  DriveLetter FileSystemLabel FileSystem SizeRemaining       Size
  ----------- --------------- ---------- -------------       ----
  C           OS              NTFS         68719476736 137438953472
  D           DataShare       NTFS         21474836480  53687091200
  ```
- **SOC / Security Relevance:** Identifying mounted network drives, hidden storage volumes, or secondary physical disks where sensitive proprietary data or backups may reside.

---

### LO-14: PowerShell Pipeline Mastery, Filtering & Object Transformation
- **Objective Statement:** Leverage the PowerShell pipeline (`|`) to filter, sort, group, and format complex command outputs, and export structured forensic reports to CSV and JSON formats.
- **CMD Command:** Pipelining with `| findstr`, `| more`, `> file.txt` (Text comparison)
- **PowerShell Cmdlet:** `Where-Object`, `Select-Object`, `Sort-Object`, `Group-Object`, `Export-Csv`, `ConvertTo-Json`
- **Key Parameters / Switches:**
  - `Get-Process | Where-Object Handles -gt 500 | Sort-Object CPU -Descending | Select-Object -First 5 Name, Id, CPU, Handles`
  - `Get-Service | Group-Object Status`
  - `Get-LocalUser | Select-Object Name, Enabled, LastLogon | Export-Csv -Path C:\Triage\users.csv -NoTypeInformation`
- **Expected Output Pattern:**
  ```text
  Count Name                      Group
  ----- ----                      -----
     84 Running                   {AegisEDRAgent, Appinfo, AudioEndpointBuilder...}
    112 Stopped                   {AppReadiness, AppXSvc, BDESVC...}
  ```
- **SOC / Security Relevance:** Incident responders processing enterprise endpoints must rapidly isolate anomalies without manually reading thousands of records. PowerShell pipelining is the industry standard for lightweight endpoint triage.

---

### Comprehensive Dual-Stack Technical Command Reference Matrix

The following reference table synthesizes the complete operational arsenal mastered throughout LAB-01:

| Domain | Legacy CMD Utility | Modern PowerShell Cmdlet | GUI Administrative Console | Primary Parameter / Flag |
| :--- | :--- | :--- | :--- | :--- |
| **System Info** | `systeminfo` | `Get-ComputerInfo` | `msinfo32.exe` | `/fo LIST` / `-Property *` |
| **Filesystem** | `dir /a /s` | `Get-ChildItem -Recurse -Force` | `explorer.exe` | `/a:h` / `-Stream *` |
| **File Attributes** | `attrib [+/-r/a/s/h]` | `(Get-Item).Attributes` | File Properties Window | `+h +s` / `-Hidden -System` |
| **Accounts** | `net user` | `Get-LocalUser` | `lusrmgr.msc` | `net user <name>` / `-Enabled` |
| **Groups** | `net localgroup` | `Get-LocalGroupMember` | `compmgmt.msc` | `net localgroup administrators` |
| **Processes** | `tasklist /v /svc` | `Get-Process`, `Get-CimInstance Win32_Process` | `taskmgr.exe` (Details tab) | `/fi "STATUS eq RUNNING"` |
| **Process Kill** | `taskkill /PID <id> /F`| `Stop-Process -Id <id> -Force` | Task Manager (End Process) | `/F /T` (Kill Process Tree) |
| **Services** | `sc query / qc` | `Get-Service`, `Get-CimInstance Win32_Service`| `services.msc` | `qc <svc>` / `-Status Running` |
| **IP Config** | `ipconfig /all` | `Get-NetIPConfiguration` | `ncpa.cpl` (Adapter status) | `/all` / `/flushdns` |
| **Connections** | `netstat -ano` | `Get-NetTCPConnection` | Resource Monitor (`resmon.exe`) | `-ano` / `-State Established` |
| **Registry** | `reg query <key>` | `Get-ItemProperty -Path <reg>` | `regedit.exe` | `/s` / `-Recurse` |
| **Event Logs** | `wevtutil qe` | `Get-WinEvent` | `eventvwr.msc` | `/q:XPath` / `-FilterHashtable` |
| **Env Variables** | `set` | `Get-ChildItem Env:` | System Properties (`sysdm.cpl`) | `echo %PATH%` / `$env:PATH` |
| **Scheduled Tasks**| `schtasks /query` | `Get-ScheduledTask` | `taskschd.msc` | `/fo TABLE /v` |
| **UAC / Token** | `whoami /groups /priv`| `[WindowsIdentity]::GetCurrent()` | User Account Control Settings | `/priv` / `EnableLUA` |
| **Disks / Drives** | `fsutil fsinfo` | `Get-Volume`, `Get-Disk` | Disk Management (`diskmgmt.msc`)| `logicaldisk get Caption,Size`|

---

## 5. Cognitive Progression Map (Bloom's Taxonomy) Across Tasks 01 to 10

To ensure educational rigor and steady scaffolding, LAB-01 is architected using **Bloom's Revised Taxonomy**. The laboratory progresses from foundational cognitive tasks (knowledge recall and terminal execution) to high-order analytical tasks (evaluating persistence mechanisms, anomaly detection, and synthetic forensic reporting).

```
Bloom's Cognitive Progression Curve across LAB-01
─────────────────────────────────────────────────────────────────────────────
Level 6: Creating      │                                        [Task 10]
Level 5: Evaluating    │                             [Task 09]  [Task 10]
Level 4: Analyzing     │                  [Task 06]  [Task 07]  [Task 08]
Level 3: Applying      │       [Task 03]  [Task 04]  [Task 05]
Level 2: Understanding │ [Task 01] [Task 02]
Level 1: Remembering   │ [Task 01]
───────────────────────┴─────────────────────────────────────────────────────
                         T01    T02  T03  T04  T05  T06  T07  T08  T09  T10
```

### 5.1 Bloom's Taxonomy Cognitive Hierarchy Matrix

| Task ID | Task Title | Primary Bloom's Level | Cognitive Action Verbs | Pedagogical Intent & Competency Demonstration |
| :--- | :--- | :--- | :--- | :--- |
| **Task 01** | Orientation & Host Architecture Baseline | **Remembering / Understanding** | *Identify, Recall, List, Describe* | Orient within Windows 11 GUI/Terminal; recall system identity, OS build, and hardware baseline. |
| **Task 02** | Filesystem Traversal & Hidden Artifacts | **Understanding / Applying** | *Navigate, Discover, Uncover, Modify* | Apply directory navigation commands; uncover hidden system files and Alternate Data Streams (ADS). |
| **Task 03** | Identity, Privileges & Group Membership | **Applying / Analyzing** | *Enumerate, Inspect, Contrast, Verify* | Enumerate local accounts, correlate group memberships, and inspect user token privileges. |
| **Task 04** | Process Telemetry & Parentage Auditing | **Analyzing** | *Differentiate, Trace, Isolate, Inspect* | Analyze running process tree, identify abnormal parent-child relationships and anomalous memory consumption. |
| **Task 05** | Windows Services & Daemon Management | **Analyzing** | *Investigate, Audit, Correlate, Query* | Audit background services, inspect unquoted binary paths, service account contexts, and startup behaviors. |
| **Task 06** | Network Architecture & Socket Analysis | **Analyzing / Evaluating** | *Map, Examine, Correlate, Diagnose* | Correlate active network sockets (`netstat`) to PIDs; evaluate outbound connections against threat indicators. |
| **Task 07** | Windows Registry & Persistence Auditing | **Applying / Analyzing** | *Query, Interpret, Locate, Dissect* | Traverse registry hives (HKLM/HKCU); analyze autorun startup keys to identify persistence artifacts. |
| **Task 08** | Event Viewer Telemetry & Audit Logs | **Analyzing / Evaluating** | *Filter, Query, Parse, Reconstruct* | Extract and filter security event logs (IDs 4624, 4625, 4688) to reconstruct logon patterns and execution timelines. |
| **Task 09** | System Integrity, UAC & Tasks | **Evaluating** | *Appraise, Judge, Validate, Assess* | Assess UAC integrity levels; evaluate scheduled tasks for privilege escalation and unauthorized execution. |
| **Task 10** | Capstone: SOC Incident Response Triage | **Creating / Evaluating** | *Synthesize, Triage, Formulate, Report* | Synthesize dual-stack discoveries into an actionable incident triage report on host `AEGIS-WS01`. |

---

### 5.2 Task-by-Task Pedagogical Specifications (Tasks 01 – 10)

#### Task 01: Host Baseline & Architecture Discovery
- **Scenario:** Analyst onboards onto `AEGIS-WS01` and must document the hardware and OS configuration for the corporate asset database.
- **Hands-on Activity:**
  1. Launch Windows Terminal via shortcut (`Win + X`, `Terminal`).
  2. Open two split panes: Command Prompt (`cmd`) and Windows PowerShell (`powershell`).
  3. Execute `hostname` and `systeminfo` in CMD.
  4. Execute `Get-ComputerInfo` and inspect properties (`OsName`, `OsVersion`, `WindowsInstallationDate`) in PowerShell.
  5. Cross-verify results by launching GUI System Information (`msinfo32.exe`).
- **Input/Output Verification Target:** Identify Host Name (`AEGIS-WS01`), OS Version (`10.0.22621`), Registered Organization (`Aegis Technologies`), and Total Physical Memory.
- **Pedagogical Rationale:** Grounds the learner in the terminal interface while immediately eliminating ambiguity between hardware abstractions and OS builds.

#### Task 02: Storage Navigation & Hidden File Auditing
- **Scenario:** The employee `jdoe` allegedly downloaded an unauthorized file into a temporary folder and attempted to hide it using file attributes.
- **Hands-on Activity:**
  1. Navigate to `C:\Users\jdoe\AppData\Local\Temp` using `cd` in CMD and `Set-Location` in PowerShell.
  2. Execute standard `dir` and observe that the file is invisible.
  3. Execute `dir /a:h` and `Get-ChildItem -Force` to reveal hidden files.
  4. Inspect file attributes using `attrib` to detect the `+h +s` flags.
  5. Inspect Alternate Data Streams using `dir /r` and PowerShell `Get-Item -Stream *` on a suspicious document (`staging.pdf:hidden.ps1:$DATA`).
- **Input/Output Verification Target:** Uncover the hidden payload filename, remove the hidden attribute using `attrib -h -s`, and extract the stream contents using `Get-Content -Stream`.
- **Pedagogical Rationale:** Demystifies the NTFS filesystem. Teaches students that what is invisible in File Explorer can be easily discovered via the terminal.

#### Task 03: Local Identity, Groups & Privilege Triage
- **Scenario:** Audit the host to determine whether any unauthorized local accounts were provisioned or granted administrative privileges.
- **Hands-on Activity:**
  1. Enumerate all local users using `net user` and `Get-LocalUser`.
  2. Query user details for `jdoe` and a newly created account `contractor_temp`.
  3. Enumerate members of the `Administrators` and `Remote Desktop Users` groups using `net localgroup administrators` and `Get-LocalGroupMember`.
  4. Execute `whoami /all` to analyze the current session's token privileges (`SeChangeNotifyPrivilege`, `SeShutdownPrivilege`, etc.).
  5. Cross-verify memberships in GUI Computer Management (`compmgmt.msc -> Local Users and Groups`).
- **Input/Output Verification Target:** Identify the rogue user added to the `Administrators` group (`contractor_temp`) and identify whether `jdoe`'s password expires.
- **Pedagogical Rationale:** Establishes the relationship between user accounts, group memberships, and Windows token privileges (the basis of access control).

#### Task 04: Process Discovery & Resource Telemetry
- **Scenario:** An anomalous background utility is reportedly consuming CPU cycles on `AEGIS-WS01`.
- **Hands-on Activity:**
  1. Launch Task Manager (`Ctrl + Shift + Esc`) and examine the Processes and Details tabs.
  2. In CMD, execute `tasklist /v` and `tasklist /m` to view loaded modules.
  3. In PowerShell, execute `Get-Process | Sort-Object CPU -Descending | Select-Object -First 10 Name, Id, CPU, WorkingSet`.
  4. Interrogate process parentage using `Get-CimInstance Win32_Process | Select-Object ProcessId, ParentProcessId, Name, CommandLine`.
  5. Identify a masquerading process (`svch0st.exe` running from `C:\Users\jdoe\AppData\Local\` instead of `C:\Windows\System32\`).
- **Input/Output Verification Target:** Identify the PID, parent process ID, and full executable path of the masquerading binary.
- **Pedagogical Rationale:** Teaches students to look beyond the process name and evaluate process image path, command-line arguments, and parentage.

#### Task 05: Windows Services & Background Daemons
- **Scenario:** Triage installed background services to verify that all running services belong to authorized corporate software.
- **Hands-on Activity:**
  1. Launch Services MMC snap-in (`services.msc`).
  2. In CMD, query services using `sc.exe query` and `sc.exe qc <ServiceName>`.
  3. In PowerShell, execute `Get-Service | Where-Object Status -eq 'Running'`.
  4. Query service configuration properties via WMI: `Get-CimInstance Win32_Service | Select-Object Name, State, StartMode, PathName, StartName`.
  5. Discover an unauthorized service (`AegisUpdaterService`) configured with an unquoted service path containing spaces: `C:\Program Files\Aegis Tools\Update Service\updater.exe`.
- **Input/Output Verification Target:** Determine the service name, start account (`LocalSystem`), and binary path of the unquoted service.
- **Pedagogical Rationale:** Reinforces how services function independently of user logons and illustrates how misconfigured paths introduce vulnerabilities.

#### Task 06: Network Stack & Socket Connection Triage
- **Scenario:** Determine if the host is actively communicating with unauthorized external IP addresses or listening on dangerous ports.
- **Hands-on Activity:**
  1. Inspect network interfaces and DNS servers using `ipconfig /all` and `Get-NetIPConfiguration`.
  2. Query active network connections in CMD: `netstat -ano`.
  3. Filter for active connections using `findstr ESTABLISHED`.
  4. In PowerShell, execute `Get-NetTCPConnection -State Established` and map the `OwningProcess` to its process name using `Get-Process -Id <PID>`.
  5. Identify an active outbound connection on TCP port 4444 to external IP `198.51.100.77`.
- **Input/Output Verification Target:** Identify the remote IP, remote port, and the process executable responsible for the outbound beacon.
- **Pedagogical Rationale:** Connects network telemetry directly to host processes, teaching the essential SOC skill of socket-to-process correlation.

#### Task 07: Windows Registry Anatomy & Persistence Keys
- **Scenario:** Investigate registry autorun keys to determine if any malicious programs are configured to execute automatically when the user logs in.
- **Hands-on Activity:**
  1. Open Registry Editor (`regedit.exe`) and navigate through the root hives (HKLM, HKCU).
  2. In CMD, query the Run key: `reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run"`.
  3. In PowerShell, execute `Get-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'`.
  4. Query the System-wide Run key: `reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Run"`.
  5. Identify a persistence key named `WindowsAudioSync` pointing to `C:\Users\jdoe\AppData\Roaming\audio_helper.bat`.
- **Input/Output Verification Target:** Extract the exact registry value name, data type (`REG_SZ`), and file path referenced in the autorun key.
- **Pedagogical Rationale:** Transforms the registry from an abstract concept into concrete evidence of adversary persistence (MITRE ATT&CK T1547.001).

#### Task 08: Event Viewer & Security Telemetry Triage
- **Scenario:** A brute-force attack was suspected against the host. Analyze Windows Event Logs to confirm failed and successful logon attempts.
- **Hands-on Activity:**
  1. Open Event Viewer (`eventvwr.msc`) and navigate to `Windows Logs -> Security`.
  2. Filter by Event ID 4625 (Logon Failure) and Event ID 4624 (Logon Success).
  3. In CMD, query logs using `wevtutil qe Security /q:"*[System[(EventID=4625)]]" /c:5 /rd:true /f:text`.
  4. In PowerShell, execute:
     `Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4625} -MaxEvents 10 | Select-Object TimeCreated, Message`
  5. Analyze the failure reason (`Unknown user name or bad password`) and extract the targeted account names.
- **Input/Output Verification Target:** Identify the exact timestamp, target account name, and logon type (Type 2 Interactive vs Type 3 Network) of the failed logons.
- **Pedagogical Rationale:** Equips students with log analysis skills, transitioning them from real-time monitoring to historical forensic investigation.

#### Task 09: System Configuration, UAC & Integrity Levels
- **Scenario:** Evaluate the host's User Account Control configuration and verify token integrity levels between standard and elevated terminals.
- **Hands-on Activity:**
  1. Open a standard (non-elevated) PowerShell terminal and execute `whoami /groups`. Observe the `Mandatory Label\Medium Mandatory Level`.
  2. Launch an elevated PowerShell prompt ("Run as Administrator") through the UAC consent prompt.
  3. Execute `whoami /groups` and verify `Mandatory Label\High Mandatory Level`.
  4. Inspect UAC registry policies:
     `Get-ItemProperty HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System | Select-Object EnableLUA, ConsentPromptBehaviorAdmin`
  5. Review Scheduled Tasks via `schtasks /query /fo TABLE` and `Get-ScheduledTask` to identify tasks configured with highest privileges (`RunLevel Highest`).
- **Input/Output Verification Target:** Document the difference in token privileges between Medium and High integrity, and identify a scheduled task running as `NT AUTHORITY\SYSTEM`.
- **Pedagogical Rationale:** Clarifies the technical mechanics of administrative elevation, split tokens, and UAC boundaries in enterprise environments.

#### Task 10: Capstone Triage: Enterprise Incident Response Hunt
- **Scenario:** Synthesize all learned techniques into a comprehensive forensic triage of `AEGIS-WS01`. The student is provided a scenario where a malware infection occurred, and they must produce a unified incident timeline.
- **Hands-on Activity:**
  1. Execute a consolidated PowerShell triage script combining process, network, service, and registry queries.
  2. Export findings to structured formats: `Export-Csv` and `ConvertTo-Json`.
  3. Identify all components of the simulated attack chain:
     - Initial Drop: Hidden file in `AppData\Local\Temp` (Task 02)
     - Persistence: Registry Run key in `HKCU` (Task 07)
     - Execution: Masquerading process `svch0st.exe` (Task 04)
     - Network C2: Outbound connection on port 4444 (Task 06)
     - Privilege Escalation Target: Unquoted service path (Task 05)
  4. Compile findings into a structured SOC Incident Summary Report.
- **Input/Output Verification Target:** Complete the 10-question triage questionnaire verifying all indicators of compromise (IoCs).
- **Pedagogical Rationale:** High-order synthesis (Bloom's Level 6). Students integrate all discrete skills into a cohesive, realistic defensive workflow.

---

### 5.3 Learning Velocity and Scaffolding Curve

The laboratory is structured with deliberate pacing to prevent cognitive overload:

```
[Time: 0 - 25m]   Tasks 01-02: Familiarization & Navigation (Terminal + GUI basics)
[Time: 25 - 55m]  Tasks 03-05: Host Internals (Users, Processes, Services)
[Time: 55 - 85m]  Tasks 06-08: Telemetry & Forensics (Sockets, Registry, Event Logs)
[Time: 85 - 105m] Task 09:     Security Boundaries & UAC Architecture
[Time: 105-120m]  Task 10:     Capstone Triage Integration & Output Validation
```

This scaffolding ensures that concepts introduced early (e.g., process PIDs in Task 04) become immediate inputs for later modules (correlating PIDs to sockets in Task 06 and event log parent PIDs in Task 08).

---

## 6. Verification Criteria & Educational Effectiveness Metrics

To ensure that LAB-01 delivers measurable, verifiable educational outcomes, we define a comprehensive evaluation framework combining formative rubrics, automated state verification, and anti-guessing mechanisms.

```
+----------------------------------------------------------------------------------------------------+
|                                    VERIFICATION & QUALITY MODEL                                    |
+----------------------------------------------------------------------------------------------------+
| 1. Formative Checks:  Step-by-step terminal execution feedback & command output parity             |
| 2. Summative Rubric:  10 Targeted assessment criteria across 4 mastery categories                 |
| 3. Automated Engine:  PowerShell-based state-checking test harness (Test-LabProgress.ps1)          |
| 4. Anti-Guessing:     Dynamic values, computed hash challenges, and multi-variable answers         |
+----------------------------------------------------------------------------------------------------+
```

### 6.1 Multi-Tiered Evaluation Rubric

Student competency is evaluated across four core dimensions:

| Competency Dimension | Novice (0 - 59%) | Competent (60 - 84%) | Proficient (85 - 100%) |
| :--- | :--- | :--- | :--- |
| **CLI & Shell Fluency (CMD & PowerShell)** | Relies solely on GUI; struggles with path navigation and syntax errors; cannot explain switch flags. | Navigates CLI with minor assistance; successfully executes basic CMD and PowerShell commands. | Fluently switches between CMD and PowerShell; utilizes tab completion; leverages switches and pipelines effectively. |
| **System Internals Comprehension** | Confuses processes with services; unaware of registry hives or UAC integrity levels. | Distinguishes between processes, services, and accounts; navigates registry hives with guidance. | Articulates process parentage, service account privileges, registry persistence, and split-token UAC mechanics. |
| **Telemetry & Incident Diagnostics** | Cannot correlate sockets to PIDs; unable to filter event logs or locate hidden attributes. | Correlates sockets to PIDs using guided steps; identifies event log IDs; locates hidden files. | Rapidly isolates anomalous outbound connections, decodes Event IDs (4624/4625), and extracts alternate data streams. |
| **Data Filtering & Automation** | Scrolls through unparsed terminal screens manually; cannot filter or format output. | Uses basic text search (`findstr`); uses simple PowerShell `Where-Object` filters. | Constructs sophisticated PowerShell pipelines (`Select-Object`, `Group-Object`, `Export-Csv`) for rapid triage. |

### 6.2 Automated Validation Framework & State Verification

To guarantee that students actively execute commands rather than copying answers from static materials, the lab incorporates an automated PowerShell validation harness (`Test-LabProgress.ps1`). This script programmatically audits host states, registry keys, filesystem flags, and command history:

```powershell
# Sample Logic from Automated Validation Engine (Test-LabProgress.ps1)
Describe "LAB-01 Windows Fundamentals Educational Validation" {
    Context "Task 02: Hidden File & Attribute Verification" {
        It "Target file has had its hidden and system attributes removed" {
            $file = Get-Item -Path "C:\Users\jdoe\AppData\Local\Temp\staging.bin" -Force
            $file.Attributes -band [System.IO.FileAttributes]::Hidden | Should -Be 0
            $file.Attributes -band [System.IO.FileAttributes]::System | Should -Be 0
        }
    }
    Context "Task 06: Socket to Process Correlation" {
        It "Student has correctly identified the suspicious outbound PID" {
            $connection = Get-NetTCPConnection -RemoteAddress "198.51.100.77" -ErrorAction SilentlyContinue
            $connection.OwningProcess | Should -BeGreaterThan 0
        }
    }
    Context "Task 07: Registry Autorun Inspection" {
        It "Registry Run key exists and points to suspicious audio helper script" {
            $val = Get-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run' -Name "WindowsAudioSync"
            $val.WindowsAudioSync | Should -Match "audio_helper\.bat"
        }
    }
}
```

### 6.3 Anti-Guessing, Non-Trivial Challenge Design & AI-Solver Resistance

To prevent rote guessing, answer-sharing, and trivial AI-solver bypasses, LAB-01 adheres to strict design principles:

1. **Context-Dependent Artifacts:** Questions require synthesizing multiple data points rather than single static strings (e.g., "Provide the PID, parent process name, and listening port of the unauthorized daemon in format `PID:Name:Port`").
2. **Dynamic / Randomized Host Tokens:** Artifact strings (such as host GUIDs, session identifiers, and specific registry values) can be dynamically generated at container or VM startup via an orchestration script (`Deploy-LabEnvironment.ps1`), ensuring that static solution keys from previous runs become obsolete.
3. **Execution History Auditing:** Validation checks verify that commands were genuinely executed in the host terminal by analyzing the PowerShell `ConsoleHost_history.txt` log, preventing students from merely inspecting pre-populated files without executing commands.
4. **No Binary Multiple-Choice Questions:** All questions require precise, formatted string inputs derived from terminal execution, eliminating the possibility of random guessing.

### 6.4 Educational Efficacy Assessment Protocol

The ultimate success of LAB-01 is measured through empirical learning velocity metrics:
- **Mean Time to Completion (MTTC):** Calibrated to 105–120 minutes for beginners; intermediate learners complete in 60–75 minutes.
- **First-Attempt Accuracy Rate:** Formative checkpoint questions target an 80% first-attempt success rate, indicating that instructional scaffolding provides sufficient clarity.
- **Tool Retention Parity:** Post-lab evaluations verify that students can replicate at least 80% of command-line inquiries in PowerShell without consulting documentation.

---

## 7. Curriculum Integration & Next Steps

This research report provides the authoritative curriculum blueprint for **LAB-01: Windows Fundamentals and Command Line**. All downstream engineering deliverables—including the Student Lab Guide (`player-guide.md`), Instructor Solution Manual (`organizer-guide.md`), Environment Provisioning Scripts (`build-lab.ps1`), and Automated Evaluation Harness (`validate-lab.ps1`)—will directly reference the 14 learning objectives and 10 progressive tasks detailed in this document.

---
*Report End — Aegis Technologies Cyber Defense Engineering Group*
