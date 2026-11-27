# Operational Scenario: The First Day at Aegis Technologies

## Background

You have just joined **Aegis Technologies**, a premier defense and cybersecurity contracting firm specializing in threat intelligence, incident response, and national infrastructure defense.

It is 08:30 AM on your first day. You report to the Tier 1 Security Operations Center. Your team lead, Sarah Chen (Senior Systems Administrator & SecOps Lead), points you to an unfamiliar workstation in the analyst bay:

> *"Welcome aboard, Javier. This workstation was previously allocated to a rotating contractor and has just been reassigned to our SOC tier. Before we give you access to the live SIEM feeds and ticketing queues, your onboarding task is to perform a baseline audit of this machine.*
>
> *We need you to identify its hardware and operating system parameters, verify what corporate directories and documents are stored on the disk, discover any hidden files or configuration artifacts, map out the local accounts and security groups, investigate what background services are running, and check its network configuration.*
>
> *Document your findings thoroughly in the SOC Incident Baseline Intake Form. Treat this workstation audit as your first practical intelligence assignment."*

---

## Workstation Profile

- **Device Name**: `AEGIS-WS-01` (or your assigned team workstation)
- **Primary Drive**: `C:\`
- **Corporate Root**: `C:\AegisCorp\`
- **Assigned User Account**: `j.martinez`
- **Initial Privilege Tier**: Standard Local User / SecOps-Tier1 Group Member

---

## Investigation Directives

As you navigate through the tasks, you will answer questions about:
1. Workstation identification and OS build.
2. Corporate filesystem hierarchy and confidential files.
3. Hidden administrative contacts and recovery flags.
4. Local users and department security group memberships.
5. Critical background telemetry services.
6. Custom Aegis corporate environment variables.
7. Active IP addresses and network adapter bindings.
8. File system ACLs and permission boundaries.
