# 🩺 CompTIA A+ Core 1 (`220-1201`) — Domain 5: Hardware & Network Troubleshooting Complete Study Guide (Objectives 5.1 – 5.7)

> **Portfolio Save Path:** `C:\APlus-Portfolio\Notes\Core-1\Core1_Domain5_Hardware_and_Network_Troubleshooting.md`
>
> **Exam Weight:** **28% of the Core 1 (`220-1201`) Examination** (Single Highest-Weighted Core 1 Domain!)
>
> **Coverage:** CompTIA 6-Step Methodology + Symptom-to-Fix Triage for Power/Motherboards, Storage/`RAID`, Boot/Apps/Kernel Panics, Displays/Projectors, Mobile/Webcams, Printers, Wired/Wireless Networks & Operational Procedures (`3-2-1`, `ITSM`)

### 4-Color Study Key
* 🔴 **Red** — Safety Warnings & Exam Traps (back up first, step-order tricks, swollen batteries, burning smell, `RAID` ≠ backup)
* 🟡 **Yellow** — Exact CompTIA Step Order, Boot Commands & Metrics (`bootrec`, `DISM`, `sfc`, `perfmon /rel`, `RPO`/`RTO`)
* 🔵 **Blue** — Symptom → Root Cause → Best First Action (high-speed exam triage tables)
* 🟢 **Green** — Pro Tips & Best Practices (web browser diagnostic trick, Help Desk `RCA` habits)

---

## Objective 5.1 — CompTIA 6-Step Troubleshooting Methodology (🔥 Memorize Verbatim!)

> 🟡 **Exam Rule:** Always map *"What should the technician do NEXT?"* to the exact step order below!

1. **Identify the Problem:** Question the user, check system logs, note recent changes, duplicate if possible, **back up critical data FIRST before making changes** (🔴 #1 exam trap!), and isolate multiple issues individually.
2. **Establish a Theory of Probable Cause (Question the Obvious):** Start simple (power cord, monitor input, airplane mode) before assuming dead hardware.
3. **Test the Theory to Determine the Cause:** Confirm with a test (swap known-good stick/cable). *If NOT confirmed → establish a new theory or escalate!*
4. **Establish a Plan of Action to Resolve the Problem and Implement the Solution:** Check change control/maintenance windows, then execute the fix. *(🔴 Right AFTER confirming a theory in Step 3, always **Establish a Plan of Action**!)*
5. **Verify Full System Functionality and, If Applicable, Implement Preventive Measures:** Confirm the original issue is fixed AND nothing else broke; add surge protection, updates, or training.
6. **Document Findings, Actions, Outcomes, and Lessons Learned:** Update the ticketing system and Knowledge Base (`KB`).

---

## Objective 5.2 — Motherboards, `RAM`, `CPUs` & Power Troubleshooting

| Symptom | Most Likely Root Cause | Best Diagnostic / Fix |
| :--- | :--- | :--- |
| **Fans spin + `LEDs` light up after new `GPU`, zero display, zero `POST` beeps** | 🔵 **Insufficient `PSU` wattage** or unplugged `6/8-pin` `PCIe` power | Check `PCIe` power cables; upgrade `PSU` (verify rails with **`PSU` Tester** or **Multimeter**). |
| **PC powers completely off 8–10 mins into heavy `3D`/CAD render with roaring fans (no `BSOD`)** | 🔵 **`CPU` Overheating / Thermal Shutdown** | Verify `CPU` fan spins, clear dust from heatsink fins, reapply fresh **thermal paste**. |
| **Clock resets & `UEFI` wipes on every cold boot** | 🔵 Dead **`3V` `CR2032` `CMOS` battery** | Replace `CR2032` battery and reconfigure `UEFI` time/boot order. |
| **Continuous/repeating `POST` beep codes & no video** | 🔵 Unseated or faulty **`RAM`** (or bad `GPU`) | Power off, reseat `RAM` firmly, test 1 stick at a time, check motherboard beep-code manual. |
| **Random `BSOD` / kernel panics / swollen leaking capacitors** | 🔵 Failing `RAM`, bad drivers, or damaged motherboard | Run **`mdsched.exe`** (Windows Memory Diagnostic) / `MemTest86`; inspect board for bulging capacitors. |
| **Burning electronics smell / smoke / sparks** | 🔴 Shorted `PSU` or catastrophic failure | **Unplug `AC` immediately**, NEVER power back on to "test"—replace failed `PSU`/board! |

---

## Objective 5.3 — Storage, `RAID`, Boot Failures, App Crashes & Kernel Panics

| Symptom / Exact Error | Most Likely Root Cause | Best Diagnostic / Fix |
| :--- | :--- | :--- |
| ***"Operating System Not Found" / "Bootmgr is missing"*** after leaving a `USB` plugged in | 🔵 `UEFI`/`BIOS` boot order trying removable `USB` first (or corrupt `BCD`) | Unplug `USB`, set internal `SSD` #1 in `UEFI`; if still broken, run `WinRE` `bootrec /fixmbr`, `/fixboot`, `/scanos`, `/rebuildbcd`. |
| **No bootable `OS` after enabling `UEFI` Secure Boot** | 🔵 Disk uses legacy **`MBR`** (Secure Boot requires **`GPT`**!) | Convert disk safely to `GPT` (`mbr2gpt`) or revert Secure Boot temporarily. |
| **Clicking / grinding `HDD` (`Read fault` / `CRC` / `S.M.A.R.T. Status Bad`)** | 🔴 **Imminent mechanical failure ("Click of Death")!** | **Back up immediately**, check `S.M.A.R.T.`, and replace drive! |
| **New `4 TB` drive shows only `2.2 TB` usable (`2048 GB`)** | 🔵 Initialized as **`MBR`** instead of **`GPT`** | Back up, convert to `GPT` in `diskmgmt.msc`, extend/recreate volume. |
| **New 2nd drive missing from File Explorer (seen in `BIOS`)** | 🔵 **Not Initialized / Unallocated** (no drive letter) | Initialize, create volume, format `NTFS`/`exFAT`, and assign letter in `diskmgmt.msc`. |
| **`RAID 1`/`5`/`6`/`10` *"Degraded"* + amber `LED`** | 🔵 1 member disk failed (zero redundancy left!) | Verify backups, hot-swap failed disk, let controller **rebuild**. *(1 drive dead in `RAID 0` = total loss!)* |
| **100% Disk Usage / sluggish transfers** | 🔵 `SSD` `<10%–15%` free space (`TRIM`/wear leveling), fragmented `HDD`, or bad sectors | Free `>15%` space, run `dfrgui` (defrag `HDD` / `TRIM` `SSD` — 🔴 never defrag `SSD`!), run `chkdsk C: /f /r`. |

* 🟡 **Windows Boot, App & Kernel Panic Repair Toolkit:**
  * **3 Categories of Windows Problems:** `1.` Boot Problems → `2.` Never Loads to Desktop → `3.` Desktop-Level Bizarre Behavior (`BSOD`/freezes).
  * **Command Ladder:** `DISM /Online /Cleanup-Image /RestoreHealth` → `sfc /scannow` → `chkdsk C: /f /r`.
  * **Application & Service Triage:** Check **Reliability Monitor (`perfmon /rel`)** (30-day visual crash timeline!), **Event Viewer (`eventvwr.msc`)** (`Event ID 41` Kernel-Power, `1000`/`1002` App Error/Hang, `7000`/`7001`/`7024` Service Control Manager), `services.msc` (**Dependencies** + **Log On** tabs), and `taskkill /F /IM <app.exe>`.
  * 🟢 **Web Browser as a Diagnostic Tool:** Load `google.com` to separate network vs. app faults; test **Incognito (`Ctrl + Shift + N`)** to isolate bad extensions/cookies; press **`F12` DevTools** (Network/Console) to spot `HTTP 404`/`500`/`403` or expired `SSL`/`TLS` certs (`NET::ERR_CERT_DATE_INVALID` — check PC clock!).
  * 🟡 **Kernel Panics Across OSes:** **macOS** = dark multilingual overlay + Panic Report in `Console.app` (hold `Shift` for Safe Mode; check `.kext` extensions) | **Linux** = raw `CPU` register dump + blinking Caps/Scroll Lock `LEDs` | **Windows (`BSOD`)** = Stop Code + `C:\Windows\Minidump`. **Progression:** Unplug external `USB` gear → Safe Mode → inspect logs → Roll Back Driver → test `RAM` (`mdsched.exe` / Apple Diagnostics hold `D`).

---

## Objective 5.4 & 5.5 — Displays, Projectors, Mobile Devices & Webcams

| Symptom | Most Likely Root Cause | Best Diagnostic / Fix |
| :--- | :--- | :--- |
| **External `HDMI` works; laptop screen black but flashlight shows faint desktop** | 🔵 **Failed backlight / legacy `CCFL` inverter** | Replace backlight / `LCD` display assembly. |
| **Ceiling projector dim + discolored artifacts across 2 laptops/cables** | 🔵 **Failing projector lamp bulb** | Cool completely, replace bulb assembly, reset lamp timer. |
| **Permanent ghost image on `OLED` / kiosk screen** | 🔵 **Screen Burn-In** | Use sleep timers/screen savers; replace panel. |
| **Bright RGB dot vs. black dot / blurry text** | 🔵 **Stuck Pixel** vs. **Dead Pixel** / non-native resolution | Set exact **Recommended Native Resolution** & refresh rate. |
| **Cursor jumps & highlights text while typing** | 🔵 **Touchpad tap sensitivity** too high (palm brush) | Lower **Touchpad Sensitivity** (not cursor speed). |
| **Bulging phone screen / hot rapid battery drain** | 🔴 **Swollen `Li-Ion` Battery** / rogue background app | Power off bulging phone immediately (never puncture!); audit Battery Usage per app. |
| **Webcam or mic fails in Teams/Zoom** | 🔵 Physical privacy shutter, `Fn` kill-switch, or Windows privacy permissions | Check physical shutter → Settings > Privacy & Security > Camera/Mic → verify device in Teams & `devmgmt.msc`. |

---

## Objective 5.6 — Printer & Scanner Troubleshooting

| Symptom | Most Likely Root Cause | Best Diagnostic / Fix |
| :--- | :--- | :--- |
| **Laser smudging toner + repeating ghost images** | 🔵 Failing **Fuser Assembly** | Replace Fuser Assembly / maintenance kit. |
| **Identical vertical black line down every laser page** | 🔵 Scratched **`OPC` Imaging Drum** or worn **Cleaning Blade** | Replace Toner/Drum Cartridge. |
| **Color laser cyan/magenta shifted off black outlines** | 🔵 Misaligned color drums/transfer belt | Run **Color Registration Calibration** *(🔴 NOT printhead cleaning!)*. |
| **Laser pulls 3–4 sheets simultaneously (tray jams)** | 🔵 Worn **Separation Pad** / pickup rollers | Replace **Separation Pad** & pickup rollers. |
| **Inkjet faded colors / missing horizontal white lines** | 🔵 Clogged **Inkjet Printhead Nozzles** | Run **Printhead Cleaning & Alignment** utility. |
| **Blank thermal receipt / vertical lines on scanned pages** | 🔵 Thermal paper loaded upside down / dirty scanner glass or optical strip | Flip thermal roll; clean scanner platen with lint-free cloth. |
| **Frozen print queue or garbled symbols (`@^&%*`)** | 🔵 Hung **Print Spooler** or wrong driver (`PCL` vs. `PS`) | Run **`Reset-PrintSpooler.ps1`** (stop `Spooler`, clear `spool\PRINTERS`, start `Spooler`) or install exact vendor driver. |

---

## Objective 5.7 — Wired & Wireless Network Troubleshooting + Operational Procedures

| Symptom | Most Likely Root Cause | Best Diagnostic / Fix |
| :--- | :--- | :--- |
| **Single PC gets `169.254.x.x` (`255.255.0.0`), blank Gateway** | 🔵 **`APIPA`** — cannot reach **`DHCP`** server | Check cable/switch port `LED` → `ipconfig /release` & `/renew` (check `DHCP` scope exhaustion / rogue `DHCP`). |
| **Pings local `LAN`, fails `ping 8.8.8.8` (neighbors fine)** | 🔵 Misconfigured **Default Gateway** (or Subnet Mask) | Verify Default Gateway in `ipconfig /all`. |
| **Pings `8.8.8.8`, CANNOT `ping google.com`** | 🔵 **`DNS` Failure** | Check `DNS` server `IP`, run `ipconfig /flushdns` & `nslookup`. |
| **Workstations resolve `DNS`, but `DNS` Zone Transfers fail** | 🔵 Firewall blocking **`TCP 53`** | Permit **`TCP 53`** between Primary & Secondary `DNS`. |
| **New Cat 6 negotiates `100 Mbps` instead of `1 Gbps`** | 🔵 Broken/split wire pair (Gigabit requires all 4 pairs!) | Verify with **Cable Tester** and re-terminate/replace cable. |
| **Two PCs on same switch/subnet, green lights, can't ping** | 🔵 **Different `VLAN` port assignments** | Verify `VLAN` IDs on the Managed Switch ports! |
| **Choppy/robotic `VoIP` calls** | 🔵 High **Jitter** (variation in packet delay) or latency | Measure **Throughput / Latency / Jitter**; enable **`QoS`** for `VoIP`. |

* 🟡 **Operational Procedures Bridge (Backups & Ticketing):**
  * **3-2-1 Backup Rule:** **3** copies, **2** different media types, **1** offsite/air-gapped. **Recovery Point Objective (`RPO`)** = max tolerable data loss (time); **Recovery Time Objective (`RTO`)** = max tolerable downtime. **Grandfather-Father-Son (`GFS`)** rotation; **Volume Shadow Copy Service (`VSS`)**. 🔴 **`RAID` is NOT a backup!**
  * **Ticketing (`ITSM`):** **`SLA`** (response/resolution target), **`KB`** (Knowledge Base), **`SOP`** (Standard Operating Procedure), **`RCA`** (Root Cause Analysis), **`CMDB`** (asset inventory), 🔴 never store plaintext passwords or **`PII`** in public ticket notes!

### 🛠️ Ticket `C1-005` — Lab (Domain 5): Live 4-Layer Network Triage, Disk `S.M.A.R.T.` & Spooler Check (`HOST-7440`)
```powershell
Set-Location "C:\APlus-Portfolio"
.\Scripts\Test-NetworkPath.ps1 -TargetHost 8.8.8.8 -Ports 53, 443
Get-PhysicalDisk | Select-Object FriendlyName, MediaType, OperationalStatus, HealthStatus | Format-Table -AutoSize
Get-Service Spooler | Select-Object Name, Status, StartType | Format-Table -AutoSize
```
