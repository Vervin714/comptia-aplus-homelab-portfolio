# 📋 CompTIA A+ Core 2 (`220-1202`) — Master Tracker & Lab Queue

> **Portfolio Save Path:** `C:\APlus-Portfolio\Notes\Core-2\Core2_Master_Tracker.md`
>
> **Last Updated:** Saturday, December 26, 2026

## 🎯 Certification & Career Roadmap

* **Target Track:** Tier 1/2 Help Desk → Systems Administrator / Infrastructure Engineer / Cybersecurity
* **Certification Path:** CompTIA A+ Core 1 (`220-1201` — 88%–90% readiness) → CompTIA A+ Core 2 (`220-1202` — in progress) → CompTIA Network+ → CompTIA Security+

## 📊 Core 2 Quiz Performance & Weak-Spot Log

| Date | Quiz / Scope | Score | Status | Weak-Spot Notes |
| :--- | :--- | :--- | :--- | :--- |
| **12/18/2026** | Objective 1.1 Quiz (OS & File Systems — 10 Qs) | **8 / 10 (80%)** | 🟢 Remediated | Locked in FAT32 `4 GB` cap vs. exFAT. |
| **12/19/2026** | Mastery Quiz #1 (Obj. 1.1–1.4 — 15 Qs) | **12 / 15 (80%)** | 🟢 Passed | 64-bit Windows runs 32-bit *apps*, never 32-bit *drivers*. |
| **12/20/2026** | Objective 1.4 Drill Quiz Set 2 (Task Mgr & MMC — 10 Qs) | **8 / 10 (80%)** | 🟢 Passed | Remember `services.msc` **Recovery** tab & **Automatic (Delayed Start)**. |

## 📚 Core 2 (`220-1202`) Study Note Files

* [`Core2_Domain1_Operating_Systems.md`](./Core2_Domain1_Operating_Systems.md) — **Complete (Objectives 1.1 – 1.11 | Videos 1–25)**
* [`Core2_Domain2_Security.md`](./Core2_Domain2_Security.md) — **Part 1 Complete (Objectives 2.1 – 2.3 | Videos 26–35)** *(Up Next: Video 36 — Malware & Obj. 2.4+)*

## 🛠️ Active Core 2 & Server Lab Ticket Queue

| Ticket # | Objective | Target Host | Lab Scope | Status |
| :--- | :--- | :--- | :--- | :--- |
| **`C2-001`** | Objective 1.1 | `HOST-7440` | OS Architecture, GPT/MBR Partition Styles & File Systems | ✅ Complete |
| **`C2-002`** | Objective 1.2 | `HOST-7440` | Windows 11 Upgrade Readiness (UEFI Secure Boot, TPM 2.0, RAM) | ✅ Complete |
| **`C2-003`** | Objective 1.3 | `HOST-7440` | Workgroup/Domain Status, BitLocker & RDP (`3389`) Check | ✅ Complete |
| **`C2-004`** | Objective 1.4 | `HOST-7440` | Top RAM Processes, Core Services & Event Viewer Diagnostics | ✅ Complete |
| **`Lab 05`** | Objective 2.2 | `DC01` (`192.168.0.233`) | Promote Bare-Metal `homelab.local` DC & Run AD Tickets `AD-01`–`AD-05` | ✅ Complete |
| **`C2-005`** | Objective 1.5 | `HOST-7440` | Windows CLI, `gpresult`, `netstat -ano` & `nslookup` against `DC01` | ⬜ Queued |
| **`C2-006`** | Objective 1.6 | `HOST-7440` | Power Plan, `cmdkey /list` (Credential Manager) & Optional Features | ⬜ Queued |
| **`C2-007`** | Objective 1.7 | `HOST-7440` | Network Profile, Defender Firewall Profiles & `SMB` Shares | ⬜ Queued |
| **`C2-008`** | Objective 1.8 | `HOST-7440` | Windows ↔ macOS Diagnostic Tool Mapping | ⬜ Queued |
| **`C2-009`** | Objective 1.9 | `Ubuntu 24.04` / `WSL` | Linux Navigation, `chmod 640`, `ip a`, `df -h` & Top Processes | ⬜ Queued |
| **`C2-010`** | Objective 1.10 | `HOST-7440` | `winget list` & Digital Code Signature Verification | ⬜ Queued |
| **`C2-011`** | Objective 1.11 | `HOST-7440` | Cloud Sync Client Audit & GitHub Remote Verification | ⬜ Queued |
| **`C2-012`** | Objective 2.1 | `HOST-7440` | Local Administrators (Least Privilege) & UAC Registry Audit | ⬜ Queued |
| **`C2-013`** | Objective 2.2 | `HOST-7440` | Defender Real-Time/Tamper Protection & `icacls` NTFS Audit | ⬜ Queued |
| **`C2-014`** | Objective 2.3 | `HOST-7440` | Active Wi-Fi Cipher/Auth (`WPA2`/`WPA3`) & Saved Profile Audit | ⬜ Queued |
