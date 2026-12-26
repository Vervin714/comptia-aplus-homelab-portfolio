# 🖥️ CompTIA A+ & Enterprise IT Home Lab Portfolio

Welcome to my hands-on **CompTIA A+ (`220-1201` Core 1 & `220-1202` Core 2)** study repository, **PowerShell automation library**, and **Windows Server / Active Directory** home lab portfolio. Every script, runbook, ticket, and audit transcript in this repository was built, executed, and verified on real hardware.

## 📁 Repository Architecture

| Folder | Description |
| :--- | :--- |
| [**`Notes/`**](./Notes/) | Structured, syllabus-aligned Markdown study guides split into [`Notes/Core-1/`](./Notes/Core-1/) (`220-1201`) and [`Notes/Core-2/`](./Notes/Core-2/) (`220-1202`), featuring 4-color exam anchors, spelled-out acronyms, and inline hands-on labs. |
| [**`Scripts/`**](./Scripts/) | Production-style Windows PowerShell (`5.1+`) diagnostic and remediation scripts built for Tier 1/2 Help Desk triage (`Test-NetworkPath.ps1`, `Get-WorkstationHealth.ps1`, `Reset-PrintSpooler.ps1`). |
| [**`Labs/`**](./Labs/) | Verifiable PowerShell & Windows Server audit transcripts documenting live Active Directory administration (`DC01`), DNS verification, BitLocker/TPM checks, and workstation health audits. |
| [**`Tickets/`**](./Tickets/) | Real-world hardware, OS, and endpoint Root Cause Analysis (RCA) incident tickets (`Ticket001` through `Ticket-006`)—including MDM registry remediation, battery diagnostics, and multi-device latency triage. |
| [**`Runbooks/`**](./Runbooks/) | Standard Operating Procedures (SOPs) for PowerShell CLI administration, Git/Pandoc recovery, and web/network latency troubleshooting. |
| [**`assets/`**](./assets/) | Diagnostic HTML/text reports and terminal output screenshots (`assets/screenshots/`) validating script and ticket execution. |

## 🏗️ Home Lab Topology

* **`DC01` (Dell OptiPlex 3080 — Bare-Metal Windows Server 2022 Datacenter | `192.168.0.233`):** Promoted Active Directory Domain Controller & DNS Server hosting the **`homelab.local`** forest (`AD DS`, `DNS`, `Hyper-V`, `File and Storage Services`), managed remotely over **RDP (`TCP 3389`)** with Network Level Authentication.
* **`HOST-7440` (Dell Latitude 7440 — 32 GB RAM, Windows 11 Pro):** Primary engineering workstation, PowerShell scripting bench, RDP management client, and virtualization host (`Ubuntu 24.04 LTS` Linux sandbox).
* **`CLIENT-5420` (Dell Latitude 5420 — Windows 10 Pro):** Enterprise client testbed for Windows 10 → Windows 11 Pro upgrade readiness audits (UEFI, Secure Boot, TPM 2.0) and Active Directory domain joins.
* **`Lenovo IdeaPad Flex 3`:** Physical hardware teardown and Electrostatic Discharge (ESD) safety practice unit.

## 🛠️ Featured PowerShell Tools & Live Lab Proof

* [**`Scripts/Test-NetworkPath.ps1`**](./Scripts/Test-NetworkPath.ps1) — 4-layer Tier 1/2 network diagnostic script verifying Default Gateway reachability, external WAN ICMP (`8.8.8.8`), DNS resolution, and parameterized TCP port checks (validated live against `DC01` ports `53, 88, 389, 445, 3389`).
* [**`Scripts/Get-WorkstationHealth.ps1`**](./Scripts/Get-WorkstationHealth.ps1) — Automated workstation telemetry capture covering OS build, CPU/RAM/disk utilization, uptime, and service health.
* [**`Scripts/Reset-PrintSpooler.ps1`**](./Scripts/Reset-PrintSpooler.ps1) — Safe Tier 1 print-queue recovery script clearing stuck spool jobs and restarting the Windows `Spooler` service.
* [**`Labs/Lab05_DC01_ActiveDirectory_Audit.txt`**](./Labs/Lab05_DC01_ActiveDirectory_Audit.txt) — Complete bare-metal `DC01` (`homelab.local`) audit log proving OU/Security Group/User onboarding (`AD-01`), password resets with forced logon change (`AD-02`), account lockout & Event ID `4740` triage (`AD-03`), proper account-disable offboarding (`AD-04`), and DNS `A`-record verification (`AD-05`).
* [**`Labs/C2-001_to_004_Host7440_Audit.txt`**](./Labs/C2-001_to_004_Host7440_Audit.txt) — Core 2 Domain 1 workstation audit covering OS architecture/GPT/NTFS (`C2-001`), UEFI Secure Boot/TPM 2.0 (`C2-002`), BitLocker/RDP (`C2-003`), and Process/Service/Event Log diagnostics (`C2-004`).

## 📈 Recent Milestones

* **2026-12-26:** Reorganized repository into `Notes/Core-1` & `Notes/Core-2`, added complete Core 2 Domain 1 (`Obj. 1.1–1.11`) and Domain 2 Part 1 (`Obj. 2.1–2.3`) study guides, consolidated lab transcripts under `Labs/`, moved script screenshots to `assets/screenshots/`, and excluded local `.docx` exports via `.gitignore`.
* **2026-12-24:** Enabled RDP (`3389`) on bare-metal `DC01`, locked in Static IPv4 (`192.168.0.233`), installed AD DS + DNS, promoted `homelab.local`, executed Active Directory Tier 1 tickets `AD-01`–`AD-05`, and completed Core 2 Domain 1 tickets `C2-001`–`C2-004` on `HOST-7440`.
* **2026-12-17:** Built and pushed `Test-NetworkPath.ps1` (parameterized TCP port & 4-layer network path diagnostic script).
* **2026-12-05:** Completed Core 1 hardware, networking, and TCP/IP study notes and initial RCA incident tickets (`Ticket001`–`Ticket-006`).
