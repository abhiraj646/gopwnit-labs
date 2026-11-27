# LAB-01: Windows Fundamentals and Command Line

## Executive Summary

- **Lab ID**: LAB-01
- **Target OS**: Windows 11
- **Difficulty**: Beginner
- **Duration**: 120 Minutes
- **Fictional Enterprise**: Aegis Technologies Inc.
- **Scenario Role**: Junior Cybersecurity Analyst (SOC Tier 1)
- **Pedagogical Model**: TryHackMe-inspired hands-on modular progression
- **Evaluation**: 12 Practical Interactive Assessment Questions (100 Marks Total, Pass: 70%)

---

## Repository Structure

```text
LAB-01-Windows-Fundamentals/
├── README.md                          # Master Lab Overview & Navigation
├── LAB_STATUS.md                      # Lifecycle Status & Verification Gate
├── config/
│   └── lab-config.json                # Parameterized lab schema (10 Student Groups)
├── student/
│   ├── introduction.md                # Platform welcome & operating rules
│   ├── scenario.md                    # Aegis Technologies corporate backstory
│   ├── learning-objectives.md         # 14 mapped learning objectives
│   ├── tasks.md                       # Tasks 01 through 10 with commands & questions
│   ├── questions.json                 # Question definitions, marks & validation schemas
│   ├── hints.json                     # Progressive hints (Conceptual & Syntactic)
│   └── command-reference.md           # Dual-stack CMD vs PowerShell cheatsheet
├── faculty/
│   ├── solutions.md                   # Complete walkthrough & defense rationale
│   ├── answers.json                   # Ground-truth answer keys for Groups 1-10
│   ├── marking-scheme.md              # Rubric & partial credit allocation
│   ├── deployment-guide.md            # Faculty deployment & verification runbook
│   └── troubleshooting.md             # Common student pitfalls & triage steps
├── scripts/
│   ├── preflight.ps1                  # Prerequisites & environment diagnostics
│   ├── setup.ps1                      # Master deployment orchestrator
│   ├── seed-environment.ps1           # Corporate filesystem, tokens & service builder
│   ├── generate-answers.ps1           # Dynamic ground-truth answer generator
│   ├── health-check.ps1               # Post-deployment validation audit
│   ├── validate.ps1                   # Automated student answer grader
│   ├── reset.ps1                      # Clean baseline state restore
│   └── cleanup.ps1                    # Full teardown & resource removal
├── tests/
│   ├── functional-tests/              # Task-by-task command output validation
│   ├── permission-tests/              # Security boundaries & faculty isolation audits
│   ├── answer-validation/             # Normalization & grading accuracy tests
│   └── recovery-tests/                # 2-cycle reset & idempotency test suite
└── reports/
    ├── research-report.md             # Curriculum analysis & Bloom's taxonomy mapping
    ├── architecture-report.md         # Enterprise topology & multi-tenant architecture
    ├── independent-solve-report.md    # Blind solver agent trial report
    ├── security-audit.md              # Least privilege & leak prevention audit
    └── test-report.md                 # Complete testing pipeline execution report
```

---

## Quick Start Instructions

### For Instructors (Deployment):
```powershell
# 1. Run Preflight Diagnostics
.\scripts\preflight.ps1 -GroupId 1 -LocalTestMode

# 2. Deploy Lab Environment
.\scripts\setup.ps1 -GroupId 1 -LocalTestMode

# 3. Verify Lab Health
.\scripts\health-check.ps1 -GroupId 1 -LocalTestMode
```

### For Students (Assessment):
1. Review the scenario: `student/scenario.md`.
2. Follow practical tasks: `student/tasks.md`.
3. Self-grade answers:
   ```powershell
   .\scripts\validate.ps1 -GroupId 1
   ```
