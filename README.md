# 🖥️ CompTIA A+ & Enterprise IT Home Lab Portfolio

Welcome to my hands-on **CompTIA A+ Core 1 (220-1201)** study repository and enterprise IT troubleshooting portfolio.

## 📁 Repository Architecture
* **`Core-1-Notes/`** — Structured, syllabus-aligned study guides with comparison tables and inline hands-on labs.
* **`Runbooks/`** — Standard Operating Procedures (SOPs) for PowerShell automation, Windows CLI administration, and multi-device latency triage.
* **`Tickets/`** — Real-world hardware, OS, and Active Directory home lab incident logs (`Ticket-001` through `Ticket-008`).
* **`Word-Exports/`** — Clean `.docx` exports generated via Pandoc for offline review.
* **`assets/`** — Diagnostic reports, CLI screenshots, and network diagrams.

## 🖥️ Home Lab Topology
* **`HOST-7440` (Dell Latitude 7440 — 32 GB RAM, Windows 11 Pro):** Primary study workstation and Oracle VirtualBox hypervisor host (`DC01-WinServer` Windows Server 2022 AD DS/DNS + Ubuntu 24.04 LTS sandbox).
* **`CLIENT-5420` (Dell Latitude 5420):** Enterprise client testbed for Windows 10 → Windows 11 Pro in-place upgrades and `corp.local` Active Directory domain joins.
* **`Lenovo IdeaPad Flex 3`:** Physical hardware teardown and Electrostatic Discharge (ESD) practice unit.
