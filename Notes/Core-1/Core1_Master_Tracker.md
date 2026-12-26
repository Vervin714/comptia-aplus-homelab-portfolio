# 📋 CompTIA A+ Core 1 (`220-1201`) — Master Tracker & Exam Countdown

> **Portfolio Save Path:** `C:\APlus-Portfolio\Notes\Core-1\Core1_Master_Tracker.md`
>
> **Last Updated:** Saturday, December 26, 2026
>
> **Official Exam Specs:** Max **90 Questions** (MCQs + PBQs) • **90 Minutes** • Passing Score: **675 / 900**
>
> **Current Readiness:** **88%–90% Exam-Ready** • **Target Exam Window:** Mid-January 2027 (Pearson VUE OnVUE)

---

## 🎯 Core 1 (`220-1201`) Exam Blueprint & Complete Study Hub

| Domain | Exam Weight | Study Guide File | Status |
| :--- | :--- | :--- | :--- |
| **Domain 1.0: Mobile Devices** | `13%` | [`Core1_Domain1_Mobile_Devices.md`](./Core1_Domain1_Mobile_Devices.md) | ✅ Complete (Merged) |
| **Domain 2.0: Networking** | `23%` | [`Core1_Domain2_Networking.md`](./Core1_Domain2_Networking.md) | ✅ Complete (Merged) |
| **Domain 3.0: Hardware** | `25%` | [`Core1_Domain3_Hardware.md`](./Core1_Domain3_Hardware.md) | ✅ Complete (Merged) |
| **Domain 4.0: Virtualization & Cloud** | `11%` | [`Core1_Domain4_Virtualization_and_Cloud.md`](./Core1_Domain4_Virtualization_and_Cloud.md) | ✅ Complete (Merged) |
| **Domain 5.0: Hardware & Network Troubleshooting** | `28%` | [`Core1_Domain5_Hardware_and_Network_Troubleshooting.md`](./Core1_Domain5_Hardware_and_Network_Troubleshooting.md) | ✅ Complete (Merged) |

---

## 📊 Core 1 Practice Exam & PBQ Performance Log

| Date | Assessment | Score | Status | Weak-Spot Lock-In Notes |
| :--- | :--- | :--- | :--- | :--- |
| **12/05/2026** | Chapters 18 & 19 Networking/TCP-IP Verification Quiz | **8 / 10 (80%)** | 🟢 Passed | Reinforced `DNS`, `DHCP`, and `IPv4`/`IPv6` addressing. |
| **12/19/2026** | Interactive PBQ Simulator — Set 1 (6 Labs) & Set 2 (6 Labs) | **90%+** | 🟢 Mastered | Nailed `SOHO` Router, `RAID` Sizing, Motherboard SVG, Cloud Models, Printers & Triage. |
| **12/23/2026** | **25-Question Hard Readiness Exam (Part 1 — Cold Run)** | **22 / 25 (88%)** | 🟢 Exam-Ready | Locked in 3 edge cases below! |

---

## 🔴 Personal `#review` & Edge-Case Hotlist (60-Second Pre-Exam Cram!)

1. **Thunderbolt 4 (`USB-C`):** `40 Gbps` + dual `4K` + `PCIe` + `100 W` `PD` + `6` daisy-chain devices *(DisplayPort 1.4 carries video/audio only, not `PCIe` data or power!)*.
2. **`IPv6` Link-Local (`fe80::`) vs. `MAC` Address:** `fe80::4a2b:91ff:fe0c:1d2e` = `128-bit` `IPv6` link-local unicast; `00-1A-2B-3C-4D-5E` = `48-bit` `MAC` hardware address.
3. **Color Laser Layer Misalignment:** Cyan/magenta shifted off black = **Color Registration Calibration** *(Printhead cleaning is strictly **Inkjet**!)*.
4. **`BIOS` (`MBR` `2.2 TB` / `4` partitions) vs. `UEFI` (`GPT` `>2.2 TB` / `128` partitions, Secure Boot, `TPM 2.0`, LoJack/Computrace).**
5. **Motherboard & `PSU` Traps:** Standoffs aligned strictly to holes (no shorts!), rear I/O shield FIRST; `DC` rails `+3.3V`/`+5V`/`+12V`; never force `8-pin PCIe` into `8-pin EPS`; never mix modular cables; **never plug a laser printer into a standard `UPS`!**
6. **Storage & `RAID` Traps:** `iSCSI` (`TCP 3260` Initiator→Target); `RAID 0`/`1`/`5`/`6`/`10` formulas; changing `AHCI`↔`RAID` in `UEFI` post-install causes **`BSOD` (`INACCESSIBLE_BOOT_DEVICE`)**!
7. **`USB` Naming & Speeds:** `USB 3.0` = `3.1 Gen 1` = `3.2 Gen 1` (`5 Gbps`); `Gen 2` (`10 Gbps`); `Gen 2x2` (`20 Gbps`); `USB4`/`TB4` (`40 Gbps`).

---

## 🛠️ Core 1 Hands-On Lab Ticket Queue (`C1-001` – `C1-005`)

| Ticket # | Domain | Target Host | Lab Scope | Status |
| :--- | :--- | :--- | :--- | :--- |
| **`C1-001`** | Domain 1.0 | `HOST-7440` | `powercfg /a`, `/batteryreport` & Wireless Radio Audit | ✅ Covered (`Ticket001`) |
| **`C1-002`** | Domain 2.0 | `HOST-7440` | Dual-Stack `IPv4`/`IPv6` (`fe80::`), Open Ports & `DNS` Audit | ⬜ Optional Quick Run |
| **`C1-003`** | Domain 3.0 | `HOST-7440` | `CPU` Virtualization, `RAM` Slot Population & Printer Audit | ⬜ Optional Quick Run |
| **`C1-004`** | Domain 4.0 | `HOST-7440` / `DC01` | Hardware Virtualization (`VT-x`) & Virtual Switch Audit | ✅ Verified on `DC01` |
| **`C1-005`** | Domain 5.0 | `HOST-7440` | 4-Layer `Test-NetworkPath.ps1`, Disk `S.M.A.R.T.` & Spooler Check | ✅ Live Script Deployed |

---

## 🏆 Mid-January OnVUE Exam-Day Strategy
* [ ] Purchase discounted Core 1 (`220-1201`) voucher (**~$239.75** via Dion Training) right after Week 2 of January.
* [ ] Run **Pearson VUE OnVUE System Test** on `HOST-7440` (hardwired Gigabit Ethernet, single display, cleared desk).
* [ ] **Flag PBQs First:** Skip opening PBQs → breeze through MCQs (**Read the Final Sentence First** to catch *FIRST / MOST LIKELY / BEST*!) → return with 25+ mins left for PBQs → **PASS Core 1!**
