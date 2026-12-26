# 🔧 CompTIA A+ Core 1 (`220-1201`) — Domain 3: Hardware Complete Study Guide (Objectives 3.1 – 3.7)

> **Portfolio Save Path:** `C:\APlus-Portfolio\Notes\Core-1\Core1_Domain3_Hardware.md`
>
> **Exam Weight:** **25% of the Core 1 (`220-1201`) Examination**
>
> **Coverage:** `ESD`/Safety, `IPOS`, Copper/Fiber/Video/`USB`/Thunderbolt Cables, `DDR` Speed Math, `HDD`/`SSD`/`NAND`/`SCSI`/`SAS`/`iSCSI`/`RAID`, Motherboards, `BIOS`/`UEFI`, `CPUs`, `PSUs`, Peripherals, Custom Builds & Printers (Laser/Inkjet/Impact/Thermal/3D)

### 4-Color Study Key
* 🔴 **Red** — Safety Warnings & Exam Traps (`ESD` `100V`, `CMP` Plenum fire code, `AHCI`→`RAID` `BSOD`, `8-pin PCIe` ≠ `EPS`, hot fuser, toner vacuum explosion)
* 🟡 **Yellow** — Must-Memorize Numbers, Formulas, Pinouts & Specs (`DDR` math, `T568A`/`B`, `RAID` capacity, `NAND` `P/E` cycles, 7-step laser voltages)
* 🔵 **Blue** — Classic Troubleshooting Symptoms & Fixes (`SD` write-protect switch, scanner streaks, multi-sheet pickup, color registration)
* 🟢 **Green** — Pro Tips & Best Practices ("3 Fs" `RAM` rule, `PSU` 20%–30% headroom, custom PC sizing)

---

## Foundation: Safety, `ESD` & System Architecture

* 🔴 **Electrostatic Discharge (`ESD`) Safety:** Humans feel static at **`~3,000 V`**, yet sensitive microchips die silently at **`~100 V`**! Always wear an anti-static wrist strap clipped to bare, unpainted chassis metal, drain capacitors (unplug + hold power 5 sec), and store parts **inside** anti-static bags (**NEVER set parts ON TOP of the bag**—the exterior can be conductive!).
* 🔴 **High-Voltage Hazards:** **NEVER open a `PSU`** or a **laser printer fuser**—capacitors hold lethal charge even after unplugging!
* 🟡 **`IPOS` Cycle:** **Input** → **Processing** (`CPU`) → **Output** → **Storage**.

---

## Objective 3.1 — Network, Fiber, Video, `USB` & Thunderbolt Cables

* 🟡 **Twisted-Pair Copper Ethernet (`RJ-45` / `8P8C` — `100 m` / `328 ft` Standard Limit):**
  * **`Cat 5`** (`100 Mbps`) | **`Cat 5e`** (**`1 Gbps` @ `100 m`** — lowest-cost Gigabit!) | **`Cat 6`** (`1 Gbps` @ `100 m`; **`10 Gbps` @ `55 m`**) | **`Cat 6a`** (**`10 Gbps` @ `100 m`**) | **`Cat 8`** (`40 Gbps` @ `30 m`).
  * **Exact Pinouts (`1 → 8`):**
    * **`T568A`:** White/Green, Green, White/Orange, Blue, White/Blue, Orange, White/Brown, Brown.
    * **`T568B` (U.S. Commercial Standard):** White/Orange, Orange, White/Green, Blue, White/Blue, Green, White/Brown, Brown.
    * 🟢 **Memory Trick:** Only **Green (`1, 2`)** and **Orange (`3, 6`)** swap—Blue (`4, 5`) and Brown (`7, 8`) never move! Straight-through (`A-A` or `B-B`) connects unlike devices; Crossover (`A-B`) connects like devices on legacy gear without `Auto-MDIX`.
  * 🔴 **Fire-Code Jacket Trap (`#review`):** Pull **Plenum-Rated (`CMP`)** low-smoke fluoropolymer cable in drop-ceiling **`HVAC`** return-air spaces—never toxic **`PVC`**! (**Riser `CMR`** = vertical shafts between floors; **`STP`** = foil/braid shield against `EMI`.)
* 🟡 **Fiber Optic & Coaxial Cables:**
  * **Single-Mode Fiber (`SMF`):** Narrow `8.3–10 µm` core, **Laser**, yellow jacket, spans kilometers/miles.
  * **Multi-Mode Fiber (`MMF`):** Wider `50 µm` / `62.5 µm` core, **`LED`/`VCSEL`**, orange (`OM1/2`) or aqua (`OM3/4`) jacket, `300–550 m` inside buildings.
  * **Fiber Connectors:** **`LC`** (small duplex clip), **`SC`** (square push-pull), **`ST`** (round bayonet twist), **`MPO`** (high-density multi-strand). 🔴 **Eye Safety:** Never look directly into a live fiber end—invisible infrared lasers permanently damage retinas!
  * **Coaxial:** **`RG-6`** (modern cable modems, threaded **`F-Type`**) vs. **`RG-59`** (legacy analog `CCTV`, twist-lock **`BNC`**).
* 🟡 **Video, `USB` & Thunderbolt Standards (`#review`):**
  * **Video:** **`HDMI`** (digital video + audio), **DisplayPort (`DP`)** (high refresh + **`MST`** daisy-chain + locking latch), **`DVI`** (`DVI-D` digital, `DVI-A` analog, `DVI-I` both), **`VGA`** (`15-pin` blue `DE-15`, analog video only).
  * **`USB` Speeds & Rules:** `USB 2.0` (`480 Mbps`), `USB 3.0` / `3.1 Gen 1` / `3.2 Gen 1` (**all identical `5 Gbps`**!), `3.2 Gen 2` (`10 Gbps`), `3.2 Gen 2x2` (`20 Gbps`), `USB4` (`40 Gbps`). **Max `127` devices per host controller** via hubs (**Bus-Powered** = mice/flash drives vs. **Self-Powered `AC`** = external drives). Always drops to slowest link in chain!
  * **Thunderbolt (`TB3`/`TB4` over `USB-C`):** **`40 Gbps`**, `PCIe` + dual `4K` + `100 W` `PD` + `6` daisy-chain devices (passive copper = `0.8 m` max at `40 Gbps`; `1–2 m` needs **active** cable).

---

## Objective 3.2 — System Memory (`RAM`) & `DDR` Formulas

* 🟡 **`DDR` Speed & Bandwidth Formulas (Must Memorize!):**
  * **Clock Speed (`MHz`) × `2` = `DDR` Rating** *(transfers on rising + falling clock edges)*.
  * **`DDR` Rating × `8` = `PC` Bandwidth Rating (`MB/s`)** *(64-bit bus = `8 bytes`/cycle)*.
  * **Shortcut:** **`Clock Speed × 16 = PC Rating`** *(e.g., `200 MHz × 16 = PC-3200`)*.
* 🔴 **No Backward Compatibility:** `DDR3`, `DDR4` (`288-pin`), and `DDR5` (`288-pin`) place their physical **keying notch** in different offset positions so they never interchange!
* 🟢 **The "3 Fs" & Multi-Channel Rules:** Check **Form, Fit, and Function**. Matched sticks in color-coded slots enable **Dual-Channel** (doubles bandwidth); mixed speeds downclock to the **slowest** stick. **Serial Presence Detect (`SPD`)** chip reports timings/slots to tools like `CPU-Z`. **Error-Correcting Code (`ECC`)** corrects single-bit errors on enterprise servers. **Virtual Memory (`pagefile.sys`)** overflows `RAM` onto `SSD`.

---

## Objective 3.3 — Mass Storage, `NAND`, `SCSI`/`SAS`/`iSCSI` & `RAID` (`#review`)

* 🟡 **`HDDs`, `SSDs` & `NAND` Endurance:**
  * **`HDDs`:** `5,400`/`7,200`/`10,000 RPM`, `3.5"` desktop / `2.5"` laptop, `SATA III` (`6 Gbps` / `~600 MB/s`), **Logical Block Addressing (`LBA`)**.
  * **`SSDs` & `NAND` Program/Erase (`P/E`) Endurance:** **`SLC`** (`1 bit/cell`, `~100k P/E` cycles — highest endurance) > **`MLC`** (`2 bits/cell`, `~10k P/E`) > **`TLC`** (`3 bits/cell`, `~3k P/E` — standard consumer `SSDs`). Interfaces: `2.5"` `SATA`, legacy `mSATA`, **`M.2` `NVMe` (`PCIe`)** (check `M-key` vs. `B+M` key!).
  * **Optical Media:** `CD` (`700 MB`), `DVD` (`4.7`/`8.5 GB`), Blu-ray (`25`/`50 GB`); suffixes `ROM`/`R`/`RW`/`RE`; clean **center-outward** (never in circles!); use straightened paperclip in manual eject pinhole for stuck trays.
* 🟡 **Enterprise Storage Buses (`SCSI` / `SAS` / `iSCSI` — `#review`):**
  * **Legacy Parallel `SCSI`:** Daisy-chained ribbon requiring unique `SCSI` IDs (`0–7` narrow / `0–15` wide; host = `7`, boot = `0`) and **physical terminators** on both cable ends.
  * **Serial Attached `SCSI` (`SAS` — `12–24 Gbps`):** Point-to-point server standard. 🟢 **Compatibility:** A `SAS` controller runs both `SAS` and `SATA` drives—a `SATA` controller **cannot** run `SAS` drives!
  * **`iSCSI` (`TCP 3260`):** Block-level storage over Ethernet (`iSCSI Initiator` = client PC; `iSCSI Target` = remote `SAN`; formattable as local `NTFS`!).

| `RAID` Level | Name | Min Drives | Usable Capacity (`N × S`) | Max Failures Survived | Best Use Case & Exam Anchors |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **`RAID 0`** | Striping | `2` | `100%` (`N × S`) | 🔴 **`0` Drives!** | Max speed/space for temporary **video scratch disks**; 1 failure wipes all data. |
| **`RAID 1`** | Mirroring | `2` | `50%` (`1 × S`) | `1` Drive | Simple 2-drive OS boot mirror. |
| **`RAID 5`** | Striping + Single Parity | `3` | `(N - 1) × S` | `1` Drive | Best capacity/redundancy balance for **department file servers** (write parity penalty). |
| **`RAID 6`** | Striping + Dual Parity | `4` | `(N - 2) × S` | 🟡 **`2` Simultaneous Drives!** | High-capacity **archival storage** surviving a 2nd failure during long rebuilds. |
| **`RAID 10` (`1+0`)** | Striped Mirrors | `4` | `50%` (`(N / 2) × S`) | `1` per mirrored pair | 🟡 **High-`IOPS` Database Servers!** Fast writes (zero parity penalty!) + high redundancy. |

* 🔴 **Storage Controller `BSOD` Trap (`#review`):** Changing `BIOS`/`UEFI` storage mode (**`AHCI`** [standard `NCQ`/hot-swap/`TRIM`] vs. **`IDE`** [legacy] vs. **`RAID`**) *after* installing Windows triggers an immediate **`BSOD` (`INACCESSIBLE_BOOT_DEVICE`)**!

---

## Objective 3.4 & 3.5 — Motherboards, `BIOS`/`UEFI`, `CPUs`, Cooling & `PSUs` (`#review`)

* 🟡 **Motherboard Form Factors & Architecture:**
  * **`ATX`** (`12" × 9.6"`, up to `7` slots), **Micro-`ATX` (`mATX` — `9.6" × 9.6"`, `4` slots)**, **Mini-`ITX`** (`6.7" × 6.7"`, `1` `PCIe` slot — `SFF`/`HTPC`).
  * **Modern Chipset:** High-speed memory controller & primary `PCIe x16` lanes sit inside the **`CPU` die**; **Platform Controller Hub (`PCH`)** manages `USB`, `SATA`, audio, and secondary `PCIe`. **Riser Cards** reorient `PCIe` cards parallel to the board in `1U`/`2U` rack servers & `SFF` cases.
  * **Front Panel Headers:** `PWR_SW` & `RESET_SW` (polarity does NOT matter); `HDD_LED` & `PWR_LED` (`+`/`-` polarity DOES matter!).
  * 🔴 **Standoff & I/O Shield Trap (`#review`):** Snap the **rear I/O shield** into the case *before* mounting the board, and align brass **standoffs** strictly with mounting holes—an extra standoff under the board causes a **short circuit** and no-boot!
* 🟡 **`BIOS` vs. `UEFI` & Firmware Security (`#review`):**
  * **Legacy `BIOS`:** `16-bit`, text-only, `MBR` (`2.2 TB` cap, `4` primary partitions).
  * **`UEFI`:** `32/64-bit`, GUI/mouse, **`GPT`** (`>2.2 TB`, `128` partitions), **Secure Boot** (blocks unsigned bootkits), **`TPM 2.0`**, **Hardware Security Module (`HSM`)**, **LoJack / Computrace** (persistent anti-theft tracking surviving OS wipes), Supervisor/User passwords, and **Hardware Virtualization (`Intel VT-x` / `AMD-V`)**.
  * 🔴 **Flashing Trap:** Never lose power during a firmware flash (risks permanently bricking the board!). Dead **`3V` `CR2032` `CMOS` battery** resets clock/`UEFI` settings on unplug; clear forgotten `BIOS` passwords via Clear `CMOS` jumper or removing `CR2032` for `1–5` mins.
* 🟡 **`CPUs` & Cooling:** **`LGA`** (pins on motherboard — Intel & AMD `AM5`) vs. **`PGA`** (pins on `CPU` — legacy AMD `AM4`); **Hyper-Threading / `SMT`** (`2` threads per core); clean & reapply **thermal paste** whenever reseating coolers.
* 🟡 **Power Supply Units (`PSUs` — `#review`):**
  * Converts wall `AC` (`110–120V` NA / `220–240V` EU) to **`+3.3V`**, **`+5V`**, and **`+12V`** `DC` rails.
  * **Active `PFC`** auto-switches `115V`/`230V`; 🔴 older red toggle switch set to `115V` on a `230V` outlet **instantly destroys the `PSU`**!
  * **Connectors:** `24-pin ATX`, `4/8-pin EPS` (`CPU`), `6/8-pin`/`12VHPWR` `PCIe` (`GPU`), `15-pin SATA`, `4-pin Molex`. 🔴 **NEVER force an `8-pin PCIe` cable into an `8-pin EPS` `CPU` socket (reversed pinouts!), and NEVER mix modular cables between different `PSU` brands!**
  * **`80 PLUS` Ratings** (White → Titanium) measure conversion efficiency; size wattage with **`20%–30%` headroom**. **Redundant `PSUs`** = dual hot-swap server failover.
  * 🔴 **Power Protection Trap (`#review`):** Surge Protectors absorb Joules (degrade over time); **`UPS`** provides battery runtime for clean shutdown—**NEVER plug a laser printer into a standard `UPS`** (its fuser current spikes trip/damage the `UPS`—plug directly into the wall!).

---

## Objective 3.6 & 3.7 — Peripherals, Custom Builds & Printer Technologies

* 🟡 **Common Peripherals & Expansion Cards:**
  * **Card Readers:** `SD`/`microSD`/`CF` (🔵 check physical **write-protect sliding switch** on `SD` cards!), **Smart Card / `CAC`** readers (hardware `MFA`), **Optical Character Recognition (`OCR`)** scanners, **`KVM`** switches (1 console controlling multiple servers), **Barcode/QR "Keyboard Wedge"** scanners.
  * **Expansion Card Install Order:** Shutdown + unplug + hold power 5 sec → `ESD` strap + remove slot cover → align `PCIe` (shorter card fits longer slot, never vice versa!) → press until latch clicks + screw bracket + attach `6/8-pin` `PCIe` power.
* 🟡 **Custom PC Builds:** **Virtualization** (max `RAM` + multi-core `VT-x`/`AMD-V` + `NVMe`) | **`4K` Video / `CAD`** (multi-core `CPU`, high `RAM`, high-`VRAM` discrete `GPU`, `NVMe`, high-watt `PSU`, dual `IPS`) | **Gaming** (top `GPU`, high-clock `CPU`, high-refresh monitor) | **`HTPC`** (**`Mini-ITX`**, **quiet/passive cooling**, `HDMI` + surround/optical audio, modern integrated `GPU` for `4K` decode) | **Thin Client** (`VDI`) vs. **Thick Client**.

### 🖨️ Printer Technologies & The 7-Step Laser Process

* 🟡 **7-Step Laser Printing Process (`Please Charlie, Every Dog Takes Five Cookies`):**
  1. **Processing:** Formatter converts `PCL`/`PostScript` into a full-page bitmap.
  2. **Charging:** Primary charge roller coats the **Organic Photoconductor (`OPC`)** drum with uniform **`~ -600V`** negative charge.
  3. **Exposing:** Laser/`LED` selectively neutralizes areas to **`~ -100V`** to write the latent electrostatic image.
  4. **Developing:** Developer roller coats neutralized laser-exposed areas with negatively charged **toner powder**.
  5. **Transferring:** Transfer roller applies a **positive charge** beneath the paper, pulling toner off the drum onto the sheet.
  6. **Fusing:** Heated rollers (**`~200°C / 400°F`**) + pressure melt plastic toner permanently into paper fibers.
  7. **Cleaning:** Rubber wiper blade scrapes residual toner to waste bin & erase lamps neutralize the drum.
* 🟡 **Other Printers, Enterprise Print Security & 3D Printing:**
  * **Inkjet:** Thermal bubble or piezoelectric nozzles (`CMYK`); maintenance = **Printhead Cleaning & Alignment**.
  * **Direct Thermal:** Heats coated paper with zero ink/toner (shipping labels/`POS` receipts; 🔵 blank receipts = paper roll loaded upside down!).
  * **Impact (Dot-Matrix):** Pins strike ink ribbon—**ONLY printer for multi-part carbon-copy forms!**
  * **Network Print Ports & `MFP`:** **`IPP` (`TCP 631`)**, **`SMB` (`445`)**, **`LPD/LPR` (`515`)**, **`RAW`/JetDirect (`9100`)**. Scan to Email (`SMTP`), Network (`SMB`/`FTP`), or Cloud (`OAuth`). **Badge Release / Pull Printing** holds confidential jobs until the user taps an `NFC` badge/`PIN` at the `MFP`! Assign static `IP` / `DHCP` reservation to network printers.
  * **3D Printing:** **`FDM`** (melts `PLA`/`ABS` thermoplastic filament) vs. **`SLA`** (cures liquid photopolymer resin with `UV` laser). 🔴 **Safety:** Ventilate toxic `ABS`/resin fumes and wear nitrile gloves with uncured `SLA` resin!
* 🔴 **Laser Printer Safety Traps:** Cool fuser `15–30` mins before servicing; **NEVER vacuum spilled toner with a normal vacuum** (static spark explosion risk—use an **`ESD`-safe `HEPA` toner vacuum**!).

### 🛠️ Ticket `C1-003` — Lab (Domain 3): `CPU`, `RAM` Slots, `NVMe` Storage & Printer Audit (`HOST-7440`)
```powershell
Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors, VirtualizationFirmwareEnabled | Format-Table -AutoSize
Get-CimInstance Win32_PhysicalMemory | Select-Object DeviceLocator, Manufacturer, Speed, @{Name='CapacityGB';Expression={$_.Capacity/1GB}} | Format-Table -AutoSize
Get-Printer | Select-Object Name, DriverName, PortName, PrinterStatus | Format-Table -AutoSize
```
