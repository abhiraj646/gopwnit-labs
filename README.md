# GoPwnIt Labs

**GoPwnIt Labs** is an enterprise-grade hands-on cybersecurity and CTF cyber range platform delivering realistic corporate training scenarios inspired by modern offensive and defensive operations.

---

## Laboratory Catalog

| Lab ID | Lab Name | Difficulty | Target OS | Scenario | Duration | Status |
| :--- | :--- | :---: | :---: | :--- | :---: | :---: |
| **LAB-01** | [Windows Fundamentals and Command Line](./LAB-01-Windows-Fundamentals) | Beginner | Windows 11 | Aegis Technologies SOC Tier-1 Investigation | 120 min | **Complete & Verified** |

---

## Repository Structure

```
gopwnit-labs/
├── README.md                              # Master lab catalog & navigation
└── LAB-01-Windows-Fundamentals/           # Windows fundamentals & command-line lab
    ├── README.md                          # Lab navigation & quick-start
    ├── LAB_STATUS.md                      # Verification gate scorecard (PASS)
    ├── config/                            # Parameterized configurations (Groups 1..10)
    ├── student/                           # Student briefings, tasks, questions & dual-stack reference
    ├── faculty/                           # Marking rubrics, answer keys & instructor runbooks
    ├── scripts/                           # 8 PowerShell deployment & lifecycle automation scripts
    ├── assets/                            # SOC baseline templates & screenshot guides
    ├── tests/                             # Multi-phase automated verification test suites
    └── reports/                           # Architectural, research, solve, and security audit reports
```

---

## Quick Start

To deploy **LAB-01** in local simulation mode:
```powershell
cd LAB-01-Windows-Fundamentals
.\scripts\setup.ps1 -GroupId 1 -LocalTestMode
.\scripts\health-check.ps1 -GroupId 1 -LocalTestMode
```

For full faculty deployment and student instructions, see [`LAB-01-Windows-Fundamentals/README.md`](./LAB-01-Windows-Fundamentals/README.md).
