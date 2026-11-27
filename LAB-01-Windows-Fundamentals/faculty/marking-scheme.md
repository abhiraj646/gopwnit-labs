# LAB-01: Windows Fundamentals and Command Line — Faculty Marking Scheme

## Overview

- **Total Possible Marks**: 100 Marks
- **Pass Threshold**: 70 Marks (70%)
- **Target OS**: Windows 11
- **Evaluation Mechanism**: Automated Answer Verification (`validate.ps1`) and Faculty Manual Review Option.

---

## Question Marks Allocation Table

| Question ID | Task Reference | Focus Area | Marks | Validation Rule |
| :--- | :--- | :--- | :--- | :--- |
| **Q01** | Task 02 | Workstation Hostname | 5 | Exact match, case-insensitive (e.g. `AEGIS-WS-01`) |
| **Q02** | Task 02 | Windows OS Version / Build Number | 5 | Numeric build or version string match (e.g. `22631`, `22621`, `23H2`, `22H2`) |
| **Q03** | Task 02 | System Architecture | 5 | Matches `64-bit`, `x64`, `x86_64`, or `AMD64` |
| **Q04** | Task 04 | Hidden File Name | 10 | Exact match for `.emergency_contacts.txt` |
| **Q05** | Task 04 | Emergency Contact Email | 10 | Normalized email format matching group config |
| **Q06** | Task 05 | Synthetic Employee Usernames | 10 | Unordered set match containing all 6 synthetic usernames (`j.martinez`, `s.chen`, `a.patel`, `e.vance`, `m.ross`, `c.vaughn`) |
| **Q07** | Task 05 | Finance Group Member | 10 | Exact match for `a.patel` |
| **Q08** | Task 06 | Aegis Background Service Name | 10 | Exact match for `AegisTelemetrySvc` |
| **Q09** | Task 06 | Service Startup Type | 10 | Matches `Automatic` or `Auto` |
| **Q10** | Task 07 | Custom Environment Variable | 10 | Exact match for `AEGIS_SECOPS_ID` value (e.g. `SEC-2026-G1-8812`) |
| **Q11** | Task 08 | Active IPv4 Address | 5 | Valid IPv4 address assigned to primary adapter |
| **Q12** | Task 09 | Confidential Folder ACLs | 10 | Matches `SecOps-Tier1` or `Auditors` |
| **TOTAL** | — | — | **100** | — |

---

## Grading Criteria & Deduction Rules

### Partial Credit Policy
- **Q06 (Synthetic Usernames)**:
  - 10 Marks if all 6 accounts are identified.
  - 7 Marks if 4-5 accounts are identified.
  - 4 Marks if 2-3 accounts are identified.
  - 0 Marks if built-in system accounts (e.g. `Administrator`, `Guest`) are provided without synthetic accounts.
- **Q01, Q04, Q08, Q10**:
  - Binary scoring (All or Nothing). Case-insensitive and trimmed of leading/trailing whitespace.
- **Q02 (OS Build)**:
  - Full credit awarded for either major release (`23H2`, `22H2`) or kernel build (`22631`, `22621`, `22000`).

---

## Performance Rubric

| Score Range | Performance Band | Assessment Summary |
| :--- | :--- | :--- |
| **90 – 100** | Distinction | Outstanding command of Windows command line and administrative concepts. |
| **75 – 89** | Proficient | Solid understanding of directory structures, services, users, and networking. |
| **70 – 74** | Pass | Meets baseline competency for junior SOC analyst duties. Minor gaps in ACLs or hidden files. |
| **< 70** | Remediation Required | Student failed to query the environment effectively. Practical review recommended. |
