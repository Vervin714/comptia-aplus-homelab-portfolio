# 🩺 CompTIA A+ Core 1 (`220-1201`) — Domain 5: Hardware & Network Troubleshooting Complete Study Guide (Objectives 5.1 – 5.7)

> **Portfolio Save Path:** `C:\APlus-Portfolio\Notes\Core-1\Core1_Domain5_Hardware_and_Network_Troubleshooting.md`
>
> **Exam Weight:** **28% of the Core 1 (`220-1201`) Examination** (Single Highest-Weighted Core 1 Domain!)
>
> **Coverage:** CompTIA 7-Step Methodology + Systematic Triage for Motherboards/Power, Storage/`RAID`, Displays/Projectors, Mobile Devices, Printers & Wired/Wireless Networks

### 4-Color Study Key
* 🔴 **Red** — Safety Warnings & Exam Traps (step-order tricks, swollen batteries, burning smell = unplug immediately)
* 🟡 **Yellow** — Exact CompTIA Step Order & Diagnostic Anchors (memorize the 7 steps verbatim!)
* 🔵 **Blue** — Symptom → Root Cause → Best First Action (high-speed exam triage tables)
* 🟢 **Green** — Pro Tips & Best Practices (Help Desk Root Cause Analysis (`RCA`) habits)

---

## Objective 5.1 — The CompTIA 7-Step Troubleshooting Methodology (🔥 Memorize Verbatim!)

> 🟡 **Exam Rule:** CompTIA LOVES asking *"What should the technician do NEXT?"* Always map the scenario to the exact step below!

1. **Identify the Problem:** Gather information from the user, question recent changes, check symptoms, duplicate the problem if possible, **perform backups BEFORE making changes** (🔴 critical trap!), and approach multiple problems individually.
2. **Establish a Theory of Probable Cause (Question the Obvious):** Start with the simplest/most likely causes (power cable, monitor input, airplane mode) before assuming a dead motherboard—consider top-to-bottom or bottom-to-top Open Systems Interconnection (`OSI`) model checks.
3. **Test the Theory to Determine the Cause:** Confirm your theory with a test (e.g., swap in a known-good `RAM` stick or cable). *If NOT confirmed → establish a new theory or escalate!*
4. **Establish a Plan of Action to Resolve the Problem and Implement the Solution:** Decide how to fix it safely with minimal business disruption (check maintenance windows/change control!), then execute the repair. *(🔴 Common Exam Miss: Right AFTER confirming a theory in Step 3, you **Establish a Plan of Action** before diving into permanent fixes or documenting!)*
5. **Verify Full System Functionality and, If Applicable, Implement Preventive Measures:** Confirm the user's original issue is 100% fixed AND nothing else broke; add surge protection, updates, or user training so it doesn't recur.
6. **Document Findings, Actions, Outcomes, and Lessons Learned:** Update the ticketing system and Knowledge Base (`KB`) so the next technician solves it in 2 minutes!

---

## Objective 5.2 — Motherboards, `RAM`, `CPUs` & Power Troubleshooting

| Symptom | Most Likely Root Cause | Best Diagnostic / Fix |
| :--- | :--- | :--- |
| **PC fans spin + `LEDs` light up after new `GPU` install, zero display, zero `POST` beeps** | 🔵 **Insufficient `PSU` wattage** or unplugged auxiliary `PCIe` `GPU` power cables | Check `6/8-pin` `PCIe` power cables; upgrade to higher-wattage `PSU` (verify rails with a **`PSU` Tester** or **Multimeter**). |
| **PC powers completely off 8–10 mins into heavy `3D`/CAD render with roaring fans (no `BSOD`)** | 🔵 **`CPU` Overheating / Thermal Shutdown** | Verify `CPU` fan spins, blow dust out of heatsink fins, and reapply fresh **thermal paste**. |
| **System clock resets to 2000 & `UEFI` settings wipe on every cold boot** | 🔵 Dead **`3V` `CR2032` `CMOS` battery** | Replace `CR2032` coin cell battery and reconfigure `UEFI` time/boot order. |
| **Continuous / repeating `POST` beep codes & no video** | 🔵 Unseated or faulty **`RAM`** module (or bad `GPU`) | Power off, reseat `RAM` sticks firmly until latches click, test 1 stick at a time, check motherboard beep-code manual. |
| **Random **Blue Screen of Death (`BSOD`)** / kernel panics / distended swollen capacitors** | 🔵 Failing `RAM`, bad drivers, or damaged motherboard capacitors | Run Windows Memory Diagnostic / `MemTest86`, visually inspect motherboard for bulging/leaking capacitors (replace board if damaged). |
| **Burning electronics smell / smoke / sparks** | 🔴 Shorted `PSU` or catastrophic component failure | **Unplug `AC` power immediately**, evacuate/safety-check, NEVER power back on to "test"—replace failed `PSU`/board! |

---

## Objective 5.3 — Storage Drives & `RAID` Troubleshooting

| Symptom | Most Likely Root Cause | Best Diagnostic / Fix |
| :--- | :--- | :--- |
| **Black screen: *"Operating System Not Found"* after leaving a `USB` thumb drive plugged in** | 🔵 **`UEFI`/`BIOS` boot order** trying to boot removable `USB` first | Unplug non-bootable `USB` drive and move internal `OS` `SSD` to #1 in `UEFI` boot priority. |
| **No bootable `OS` immediately after enabling **`UEFI` Secure Boot** on an older PC** | 🔵 Drive uses legacy **`MBR`** partitioning (Secure Boot strictly requires **`GPT`**!) | Convert disk safely to `GPT` (e.g., `mbr2gpt`) or disable Secure Boot temporarily until migrated. |
| **Loud rhythmic clicking / grinding noise from a spinning `HDD`** | 🔴 **Imminent mechanical read/write head failure ("Click of Death")!** | **Back up critical data immediately**, check **Self-Monitoring, Analysis, and Reporting Technology (`S.M.A.R.T.`)** alerts, and replace drive! |
| **`RAID 5` or `RAID 1` array shows *"Degraded"* status + amber drive `LED`** | 🔵 One member disk failed (data is still online, but zero redundancy remains!) | Verify backups, hot-swap/replace the failed disk with an equal-or-larger drive, and allow the `RAID` controller to **rebuild** the array. |
| **Sluggish disk `I/O` & high active time on an older `HDD` / full `SSD`** | 🔵 Fragmented `HDD`, low free space, or failing sectors | Run `chkdsk /f /r`, check `S.M.A.R.T.`, free up `>15%` disk space, optimize/TRIM `SSD`. |

---

## Objective 5.4 — Video, Projector & Display Troubleshooting

| Symptom | Most Likely Root Cause | Best Diagnostic / Fix |
| :--- | :--- | :--- |
| **External `HDMI` works; laptop screen looks black but flashlight shows faint desktop** | 🔵 **Failed display backlight** (or legacy inverter) | Replace backlight / `LCD` display panel assembly. |
| **Ceiling projector shows dim image + discolored artifacts across 2 different laptops & cables** | 🔵 **Failing / end-of-life projector lamp bulb** | Allow projector to cool completely, replace bulb assembly, and reset lamp-hour timer. |
| **Image stays permanently ghosted onto an `OLED` or older kiosk screen** | 🔵 **Screen Burn-In** (static image displayed too long) | Use screen savers/sleep timers; replace permanently burned panel. |
| **Single tiny bright red/green/blue dot vs. black dot on `LCD`** | 🔵 **Stuck Pixel** (constantly lit) vs. **Dead Pixel** (unlit) | Gently test pixel-unstuck utility for stuck pixels; dead pixels require panel replacement under warranty thresholds. |
| **Blurry text, stretched aspect ratio, or *"Input Signal Out of Range"*** | 🔵 Wrong **Native Resolution** or unsupported **Refresh Rate (`Hz`)** | Boot Safe Mode / Low-Res Video if blank; set display to its exact **Recommended Native Resolution**. |

---

## Objective 5.5 — Mobile Device Troubleshooting

| Symptom | Most Likely Root Cause | Best Diagnostic / Fix |
| :--- | :--- | :--- |
| **Laptop cursor jumps & highlights random text while typing (pointer speed didn't fix it)** | 🔵 **Touchpad tap sensitivity** set too high (palm brush clicks) | Lower **Touchpad Sensitivity** in Windows Settings (or enable palm rejection). |
| **Smartphone screen bulging upward away from the frame** | 🔴 **Swollen `Li-Ion` Battery (Fire/Thermal Runaway Hazard!)** | Power off immediately, NEVER press down or puncture, isolate safely, and recycle properly! |
| **Phone drops calls/data only when traveling out of state** | 🔵 Outdated carrier roaming tower list | Update carrier **`PRL` and `PRI`**. |
| **Battery drains rapidly & device feels hot in pocket** | 🔵 Rogue background app, weak cell signal boosting radio power, or degraded battery | Inspect Battery Usage per app, close/update rogue apps, enable Airplane Mode in dead zones, or replace aged battery. |
| **Touchscreen registers taps 1 inch off target / completely unresponsive** | 🔵 Failing **Digitizer** or frozen mobile `OS` | Perform a hard force-restart first; inspect for cracked glass/screen protector interference; replace digitizer/screen assembly. |

---

## Objective 5.6 — Printer Troubleshooting

| Symptom | Most Likely Root Cause | Best Diagnostic / Fix |
| :--- | :--- | :--- |
| **Laser prints smudging toner + faint repeating ghost images** | 🔵 Failing **Fuser Assembly** (not heating/bonding toner) | Replace Fuser Assembly / install laser maintenance kit. |
| **Laser prints identical vertical black line down every single page** | 🔵 Scratched **Imaging Drum** or worn **Cleaning Blade** | Replace Toner/Drum Cartridge (or standalone Imaging Drum). |
| **Color laser cyan/magenta shifted slightly off-center from black outlines** | 🔵 Misaligned color drums/transfer belt | Run **Color Registration Calibration** *(NOT printhead cleaning!)*. |
| **Laser pulls 3–4 sheets simultaneously causing tray jams** | 🔵 Worn **Separation Pad** (or slick pickup rollers) | Replace **Separation Pad** and pickup rollers (check paper isn't damp/curled). |
| **Inkjet prints faded colors with missing horizontal lines** | 🔵 Clogged **Inkjet Printhead Nozzles** or low ink | Run built-in **Printhead Cleaning** & Alignment utility; replace empty cartridges. |
| **Print queue frozen with *"Deleting..."* or garbled random symbols (`@^&%*`)** | 🔵 Hung **Print Spooler** service or wrong **Printer Driver (`PCL` vs. `PS`)** | Clear `C:\Windows\System32\spool\PRINTERS` + restart `Spooler` (your **`Reset-PrintSpooler.ps1`**!) or install exact vendor driver. |

---

## Objective 5.7 — Wired & Wireless Network Troubleshooting

| Symptom | Most Likely Root Cause | Best Diagnostic / Fix |
| :--- | :--- | :--- |
| **Single PC has `169.254.x.x` (`255.255.0.0`), blank Gateway; neighbors work fine** | 🔵 **`APIPA`** — PC cannot reach the **`DHCP`** server | Check patch cable/wall jack/switch port `LED`, then run `ipconfig /release` → `ipconfig /renew`. |
| **Static PC pings local LAN (`192.168.20.10`), fails `ping 8.8.8.8` while others have internet** | 🔵 Misconfigured **Default Gateway** (or wrong Subnet Mask) | Verify Default Gateway `IP` matches the router's `LAN` interface (`ipconfig /all`). |
| **Can `ping 8.8.8.8`, CANNOT `ping google.com` or load websites** | 🔵 **`DNS` Resolution Failure** | Check `DNS` server `IP` in `ipconfig /all`, run `ipconfig /flushdns`, test with `nslookup`. |
| **Workstations resolve `DNS` normally, but `DNS` server **Zone Transfers** fail** | 🔵 Firewall blocking **`TCP` Port `53`** (only `UDP 53` allowed!) | Permit **`TCP 53`** between Primary and Secondary `DNS` servers. |
| **New Cat 6 patch cable negotiates only `100 Mbps` instead of `1 Gbps`** | 🔵 Broken wire / **split pair** on pins `4, 5, 7, 8` (Gigabit needs all 4 pairs!) | Verify with a **Cable Tester** and re-terminate/replace patch cable. |
| **Wi-Fi drops intermittently near breakroom microwave or busy neighboring offices** | 🔵 **`2.4 GHz` Radio Interference** / overlapping channels | Move clients to `5 GHz`/`6 GHz` or switch `2.4 GHz` `WAP` to non-overlapping Channel `1`, `6`, or `11` using a **Wi-Fi Analyzer**. |

### 🛠️ Ticket `C1-005` — Lab (Domain 5): Live 4-Layer Network Triage & Print Spooler Health (`HOST-7440`)
```powershell
# Run your custom Portfolio Diagnostic Script + inspect disk S.M.A.R.T. health & Print Spooler status
Set-Location "C:\APlus-Portfolio"
.\Scripts\Test-NetworkPath.ps1 -TargetHost 8.8.8.8 -Ports 53, 443
Get-PhysicalDisk | Select-Object FriendlyName, MediaType, OperationalStatus, HealthStatus | Format-Table -AutoSize
Get-Service Spooler | Select-Object Name, Status, StartType | Format-Table -AutoSize
```
