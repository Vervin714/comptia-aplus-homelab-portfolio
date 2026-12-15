# 🖥️ Enterprise IT Helpdesk & Homelab Portfolio

**Vaughn Ervin** | Savannah, GA | [LinkedIn](https://www.linkedin.com/in/vaughn-ervin-860ab5252)

Hands-on **IT Support, Systems Administration, and CompTIA A+ (220-1201 / 220-1202)** portfolio documenting real-world Windows Server, Active Directory, workstation deployment, networking, and hardware troubleshooting in a structured enterprise ticket and runbook format.

## 📁 Repository Architecture

| Folder | Purpose |
| :--- | :--- |
| **`Tickets/`** | Structured Tier 1 / Tier 2 incident logs with symptoms, diagnostic commands, Root Cause Analysis (RCA), and verified resolutions. |
| **`Runbooks/`** | Repeatable Standard Operating Procedures (SOPs) for PowerShell diagnostics, Windows CLI administration, and network latency triage. |
| **`Scripts/`** | *(In Progress)* Reusable PowerShell (`.ps1`) and Bash (`.sh`) scripts for workstation health checks, service recovery, and Active Directory triage. |
| **`assets/`** | Diagnostic reports, CLI screenshots, and lab evidence (including `powercfg /batteryreport` exports). |
| **`Core-1-Notes/`** | Syllabus-aligned CompTIA A+ Core 1 (220-1201) technical reference guides covering hardware, storage, display technologies, and TCP/IP networking. |
| **`Word-Exports/`** | Offline `.docx` portfolio compilation generated via Pandoc. |

## 🌐 Home Lab Topology & Infrastructure

My lab mirrors a small-office production environment—combining physical Layer 2 switching, Active Directory domain services, virtualization, and enterprise endpoint management.

| Host / Device | Hardware / Platform | Role & Configuration |
| :--- | :--- | :--- |
| **Network Core** | TP-Link `TL-SG108E` Managed Switch + Archer AX3000 + UPS | Wall-mounted physical network stack with Cat6 structured patching, VLAN-capable Gigabit switching, and UPS battery isolation. |
| **`DC01-WinServer`** | Windows Server 2022 (VM) | Primary Domain Controller (`corp.local`) running Active Directory Domain Services (AD DS) and internal DNS. |
| **`SRV-HV01`** | Dell OptiPlex 3080 Micro (Hyper-V) | Dedicated bare-metal virtualization host for Windows Server and client lab workloads. |
| **`Server_PVE02`** | Dell OptiPlex 3080 Micro *(Provisioning)* | Secondary compute node slated for Proxmox VE and Linux server administration labs. |
| **`HOST-7440`** | Dell Latitude 7440 (32 GB RAM, Windows 11 Pro) | Primary admin workstation and Oracle VirtualBox host (Windows Server 2022 + Ubuntu 24.04 LTS sandbox). |
| **`CLIENT-5420`** | Dell Latitude 5420 (Windows 11 Pro) | Domain-joined (`corp.local`) endpoint testbed for Ventoy OS imaging, Windows 10 → 11 upgrades, and GPO/AD testing. |
| **Peripherals & Teardown** | DYMO LabelWriter 450 Twin Turbo + Lenovo IdeaPad Flex 3 | Thermal label printer driver/DPI calibration testbed and physical ESD hardware teardown unit. |

## 🛠️ Core Technical Competencies Demonstrated

* **Identity & Directory Services:** Active Directory Domain Services (AD DS), user provisioning, password resets, account lockouts, DNS, and domain joins (`corp.local`).
* **Endpoint Deployment & Troubleshooting:** Windows 10/11 Pro imaging and upgrades via Ventoy, BIOS/UEFI storage remediation, thermal printer spooler/DPI fixes, MDM policy cleanup, and hardware ESD safety.
* **Networking & CLI Diagnostics:** TCP/IP, DHCP/DNS, VLANs, managed Gigabit switching, ICMP/port testing (`Test-NetConnection`, `ipconfig`, `ping`), and PowerShell troubleshooting.
* **Documentation Discipline:** Enterprise Tier 1/Tier 2 ticketing, Root Cause Analysis (RCA), and repeatable operational runbooks.

## 🎫 Featured Incident Tickets & Runbooks

* [**Full Ticket Index (`Tickets/README.md`)**](./Tickets/README.md) — Complete log of closed and in-progress hardware, OS, Active Directory, and networking incidents.
* [**Ticket #001 — Battery Health & Wear Level Audit (`CLIENT-5420`)**](./Tickets/Ticket001_Battery_Diagnostic.md) — Generated and analyzed Windows `powercfg /batteryreport` diagnostics (39.4% capacity remaining) with attached report artifacts in [`assets/`](./assets/).
* [**Ticket #002 — USB, Thunderbolt 4, PCIe & UEFI Secure Boot Baseline Audit**](./Tickets/Ticket002_USB_PCIe_Hardware_Audit.md) — Endpoint hardware interface and firmware baseline verification on `CLIENT-5420`.
* [**Ticket #003 — Intune PolicyManager USB Write-Block Remediation & WAM Cleanup**](./Tickets/Ticket003_MDM_Policy_USB_Remediation.md) — Tier 2 orphaned MDM registry/policy remediation on `HOST-7440`.
* [**Ticket #006 — Multi-Device Web & AI Latency Triage**](./Tickets/) — Isolating Wi-Fi bandwidth saturation and iOS Low Data Mode throttling across Windows 11 and mobile endpoints.
* [**PowerShell & CLI Quick Reference (`Runbooks/`)**](./Runbooks/) — Command-line SOPs for rapid Windows and network diagnostics.