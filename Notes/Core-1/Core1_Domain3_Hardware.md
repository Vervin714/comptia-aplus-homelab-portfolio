# 🔧 CompTIA A+ Core 1 (`220-1201`) — Domain 3: Hardware Complete Study Guide (Objectives 3.1 – 3.7)

> **Portfolio Save Path:** `C:\APlus-Portfolio\Notes\Core-1\Core1_Domain3_Hardware.md`
>
> **Exam Weight:** **25% of the Core 1 (`220-1201`) Examination**
>
> **Coverage:** Network & Display Cables, `RAM`, Storage & `RAID` (`0/1/5/6/10`), Motherboards, `CPUs`, Cooling, Power Supplies, Custom PC Builds & All Printer Technologies

### 4-Color Study Key
* 🔴 **Red** — Safety Warnings & Exam Traps (Plenum cable fire codes, `DDR4` vs. `DDR5` keying, `RAID 0` zero redundancy, hot fuser burns)
* 🟡 **Yellow** — Must-Memorize Numbers, Specifications, Pinouts & Formulas (`Cat 5e/6/6a`, `T568B`, `RAID` math, 7-step laser process)
* 🔵 **Blue** — Classic Troubleshooting Symptoms & Fixes (vertical drum lines, multi-sheet pickup jams, color misalignment)
* 🟢 **Green** — Pro Tips & Best Practices (custom PC sizing, workstation hardware selection)

---

## Objective 3.1 — Network, Peripheral & Display Cables

* 🟡 **Twisted-Pair Copper Ethernet Cables (`RJ-45` / `8P8C` Connector — `100 m` / `328 ft` Standard Limit):**
  * **`Cat 5`:** `100 Mbps` max (legacy).
  * **`Cat 5e`:** **`1 Gbps` up to `100 m`** (lowest-cost compliant Gigabit cable!).
  * **`Cat 6`:** `1 Gbps` up to `100 m`; **`10 Gbps` up to `55 m`**.
  * **`Cat 6a`:** **`10 Gbps` up to full `100 m`** | **`Cat 8`:** `40 Gbps` up to `30 m` (datacenter racks).
  * **Straight-Through Wiring:** **`T568B`** on both ends = U.S. commercial standard (`T568A` on both ends also valid); `T568A` on one end + `T568B` on the other = legacy **Crossover** cable.
  * 🔴 **Fire-Code Jacket Trap:** Always pull **Plenum-Rated (`CMP`)** cable (low-smoke, non-toxic fire-retardant jacket) through open drop-ceiling **Heating, Ventilation, and Air Conditioning (`HVAC`)** return-air spaces—never standard **Polyvinyl Chloride (`PVC`)**! Use **Shielded Twisted Pair (`STP`)** near heavy motors/fluorescent ballasts to block `EMI`.
* 🟡 **Fiber Optic & Coaxial Cables:**
  * **Single-Mode Fiber (`SMF` — Yellow Jacket, Laser):** Ultra-long distances (kilometers/campuses).
  * **Multi-Mode Fiber (`MMF` — Aqua/Orange Jacket, `LED`):** Shorter building/datacenter runs (`~300–550 m`).
  * **Fiber Connectors:** **Lucent Connector (`LC` — compact snap-in)**, **Subscriber Connector (`SC` — square push-pull)**, **Straight Tip (`ST` — round twist-on bayonet)**.
  * **Coaxial (`RG-6`):** Broadband cable modems using threaded **`F-Type`** connectors (or twist-on **`BNC`** for legacy video/radio).
* 🟡 **Video & Peripheral Cables:**
  * **High-Definition Multimedia Interface (`HDMI`):** Digital video + multi-channel audio (standard on TVs/monitors).
  * **DisplayPort (`DP`):** High-refresh digital video + audio; supports **Multi-Stream Transport (`MST`)** monitor daisy-chaining; locking latch.
  * **Digital Visual Interface (`DVI`):** Legacy (`DVI-D` digital only, `DVI-A` analog only, `DVI-I` integrated both; Dual-Link doubles bandwidth).
  * **Video Graphics Array (`VGA` — 15-pin blue `DE-15`):** Legacy analog video only.
  * **Universal Serial Bus (`USB`):** `USB 2.0` (`480 Mbps`), `USB 3.2 Gen 1` (`5 Gbps`), `Gen 2` (`10 Gbps`), `Gen 2x2` (`20 Gbps`), `USB4` / **Thunderbolt 4** (`40 Gbps`).

---

## Objective 3.2 — System Memory (`RAM`)

* 🟡 **Key `RAM` Technologies:**
  * **Double Data Rate 4 (`DDR4`) & Double Data Rate 5 (`DDR5`):** Both desktop sticks have **288 pins**, 🔴 **yet are NOT interchangeable because the physical keying notch sits in a different offset position!** (`DDR5` moves voltage regulation onto the stick, doubles bandwidth, and adds on-die error correction.)
  * **Multi-Channel Memory (Dual / Triple / Quad Channel):** Install matching capacity/speed modules in paired color-coded motherboard slots (e.g., Slots `A2` & `B2`) to double memory bandwidth.
  * **Error-Correcting Code (`ECC`) `RAM`:** Detects and corrects single-bit memory corruption on the fly—essential for mission-critical **servers and enterprise workstations** (requires `ECC`-capable `CPU` and motherboard).
  * **Virtual Memory (Windows `pagefile.sys` / Linux Swap):** Uses fast `SSD` space as overflow when physical `RAM` fills up.

---

## Objective 3.3 — Storage Drives & `RAID` Levels (🔥 Major PBQ Section!)

* 🟡 **Storage Interfaces & Media:**
  * **`SATA` III (`6 Gbps`):** L-keyed data + power connectors for `2.5"` `SSDs` and `3.5"` mechanical `HDDs` (`5400`/`7200`/`10,000` Revolutions Per Minute (`RPM`)).
  * **`M.2` Non-Volatile Memory Express (`NVMe` over `PCIe`):** Plugs directly into the motherboard `M.2` Key-M slot—dramatically faster (`3,500–14,000+ MB/s`) than `SATA`!
  * **Flash & Optical Media:** `USB` flash drives, Secure Digital (`SD`) / `microSD` cards, Compact Disc (`CD` — `700 MB`), Digital Versatile Disc (`DVD` — `4.7 GB`/`8.5 GB`), Blu-ray Disc (`BD` — `25 GB`/`50 GB`).

| `RAID` Level | Name | Min Drives | Usable Capacity (`N` Drives × Size `S`) | Max Drive Failures Survived | Best Use Case & Exam Anchors |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **`RAID 0`** | Striping | `2` | `100%` (`N × S`) | 🔴 **`0` Drives!** | Maximum read/write speed & full space for temporary **video scratch disks**; losing 1 drive destroys the entire array! |
| **`RAID 1`** | Mirroring | `2` | `50%` (`1 × S`) | `1` Drive | Simple 2-drive OS boot mirror with instant redundancy. |
| **`RAID 5`** | Striping + Single Parity | `3` | `(N - 1) × S` | `1` Drive | Best capacity-to-redundancy balance for **department file servers** (write penalty due to parity math). |
| **`RAID 6`** | Striping + Dual Parity | `4` | `(N - 2) × S` | 🟡 **`2` Simultaneous Drives!** | High-capacity **archival storage** that must survive a second failure during long rebuilds. |
| **`RAID 10` (`1+0`)** | Striped Mirrors | `4` | `50%` (`(N / 2) × S`) | `1` per mirrored pair | 🟡 **High-`IOPS` Database Servers!** Fast writes (zero parity penalty!) + high redundancy. |

---

## Objective 3.4 & 3.5 — Motherboards, `CPUs`, Cooling & Power Supplies (`PSUs`)

* 🟡 **Motherboard Form Factors:** **Advanced Technology Extended (`ATX`)** (standard full-size desktop, ~7 expansion slots), **Micro-`ATX` (`mATX`)** (compact square, ~4 slots), **Mini-`ITX`** (ultra-compact `170 × 170 mm`, 1 `PCIe` slot—standard for Home Theater PCs (`HTPCs`)!).
* 🟡 **Key Motherboard Connectors (Visual Diagram Anchors):**
  * **24-Pin `ATX` Main Power** (right edge) | **4/8-Pin `EPS` `12V` `CPU` Power** (top-left beside `CPU` socket) | **`PCIe x16` Slot** (longest slot with latch for discrete `GPUs`) | **`M.2` Key-M Slot** | **Dual-Channel `DIMM` Slots** | **`SATA` III Ports** | **`3V` `CR2032` Complementary Metal-Oxide-Semiconductor (`CMOS`) Battery** (keeps clock/`UEFI` settings) | **Front Panel Header** (`PWR_SW`, `RST_SW`, `HDD_LED`).
* 🟡 **`BIOS` / `UEFI` Security & Hardware Features:**
  * **Unified Extensible Firmware Interface (`UEFI`)** supports `GPT` drives `>2 TB`, mouse-driven GUI, **Secure Boot** (blocks unsigned rootkits/bootkits), **Trusted Platform Module (`TPM`) 2.0**, **Hardware Security Module (`HSM`)**, and **Hardware Virtualization (`Intel VT-x` / `AMD-V`)** (must be enabled in `UEFI` to run Hyper-V or VirtualBox!).
* 🟡 **Central Processing Units (`CPUs`) & Cooling:**
  * **Socket Types:** **Land Grid Array (`LGA`)** (pins on the motherboard—Intel & modern AMD `AM5`) vs. **Pin Grid Array (`PGA`)** (pins on the `CPU`—legacy AMD `AM4`).
  * **Multi-Core / Simultaneous Multithreading (`SMT` / Hyper-Threading)** | **Thermal Paste & Thermal Pads** (fills microscopic air gaps between `CPU` heat spreader and heatsink—always clean & reapply when reseating coolers!) | **Air Cooling (Fans + Heatsink)** vs. **All-in-One (`AIO`) Liquid Cooling**.
* 🟡 **Power Supply Units (`PSUs`):**
  * Converts wall `AC` (`115V`/`230V`) into regulated **`+3.3V`**, **`+5V`**, and **`+12V`** `DC` rails.
  * **Connectors:** `24-pin ATX`, `4/8-pin EPS CPU`, `6/8-pin` (or `12VHPWR`) **`PCIe` Auxiliary `GPU` Power**, `15-pin SATA` Power, legacy `4-pin Molex`.
  * **Modular vs. Non-Modular:** Modular `PSUs` let you attach only needed cables for cleaner airflow. Always size wattage with headroom for high-draw discrete `GPUs`!
  * **Redundant `PSUs`:** Dual hot-swappable power supplies in enterprise servers.

---

## Objective 3.6 & 3.7 — Custom PC Builds & Printer Technologies

* 🟡 **Custom Workstation Specifications (Match Build to Workload!):**
  * **Virtualization Workstation:** Maximum **`RAM`** capacity + high core-count **`CPU`** (`VT-x`/`AMD-V`) + fast `NVMe` storage.
  * **Audio/Video Editing & `CAD`/`CAM` Workstation:** High core-count `CPU`, large `RAM`, **high-`VRAM` discrete `GPU`**, fast `M.2 NVMe` + high-capacity storage, high-wattage `PSU`, color-accurate dual `IPS` displays.
  * **Gaming PC:** Top-tier discrete `GPU`, high-clock `CPU`, high-airflow cooling, high-refresh monitor, robust `PSU`.
  * **Home Theater PC (`HTPC`):** Compact **`Mini-ITX`** chassis, **quiet/passive cooling**, `HDMI` + surround sound/optical audio, modern integrated `GPU` for `4K` hardware decode.
  * **Thin Client vs. Thick Client:** Thin Client = minimal local hardware connecting to central Virtual Desktop Infrastructure (`VDI`) servers; Thick Client = full standalone workstation running apps locally.

### 🖨️ Printer Technologies & The 7-Step Laser Imaging Process (🔥 High-Yield Exam Section!)

* 🟡 **Memorize the 7-Step Laser Printing Process (`Please Come Early Drink Tea For Clarity`):**
  1. **Processing:** Printer converts the print job (`PCL` or `PostScript`) into a full-page bitmap image in printer `RAM`.
  2. **Charging:** **Primary Charge Roller** (or Primary Corona Wire) coats the photosensitive imaging drum in a uniform **negative electrostatic charge** (`~ -600V`).
  3. **Exposing:** **Laser / `LED` array** selectively neutralizes areas on the drum to write the invisible latent electrostatic image.
  4. **Developing:** **Developing Roller** coats the neutralized laser-exposed areas with fine negatively charged **toner powder**.
  5. **Transferring:** **Transfer Roller** applies a **positive charge** behind the paper, pulling toner off the drum onto the sheet.
  6. **Fusing:** **Fuser Assembly** uses intense **heat and pressure rollers** to permanently melt toner into the paper fibers.
  7. **Cleaning:** **Rubber Cleaning Blade** scrapes residual toner off the drum and an erase lamp neutralizes leftover charge for the next page.
* 🟡 **Other Printer Types & Maintenance Kits:**
  * **Inkjet:** Sprays liquid ink droplets through tiny **printhead nozzles** (`CMYK` cartridges); maintenance = **Printhead Cleaning**, **Alignment**, and calibration.
  * **Direct Thermal:** Heats chemically treated thermal paper with zero ink/toner (shipping labels & Point of Sale (`POS`) receipts); maintenance = clean heating element with isopropyl alcohol & feed rollers.
  * **Impact (Dot-Matrix):** Pins physically strike an ink ribbon against tractor-fed paper—**ONLY printer capable of multi-part carbon-copy forms!**
  * **3D Printers (`FDM` Filament vs. `SLA` Resin):** Builds physical 3D objects layer-by-layer (bed leveling, filament moisture control, nozzle unclogging).
* 🔴 **Laser Printer Safety & Classic Faults:**
  * **Fuser Burn Hazard:** Always turn off and unplug a laser printer and let the fuser cool before servicing—and NEVER plug a high-draw laser printer into a standard **Uninterruptible Power Supply (`UPS`)** battery outlet!
  * **Color Laser Misalignment:** Sharp black text, but cyan/magenta shifted off-center → run **Color Registration Calibration** *(🔴 NOT printhead cleaning—that's Inkjet!)*.
  * **Smudging toner / repeating ghost images:** Failing **Fuser Assembly**.
  * **Identical vertical black streak on every page:** Scratched **Imaging Drum** or worn **Cleaning Blade**.
  * **Pulling 3–4 sheets at once (multi-feed jams):** Worn **Separation Pad** (or pickup rollers).

### 🛠️ Ticket `C1-003` — Lab (Domain 3): `CPU`, `RAM` Slots, `NVMe` Storage & Printer Spooler Audit (`HOST-7440`)
```powershell
Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors, VirtualizationFirmwareEnabled | Format-Table -AutoSize
Get-CimInstance Win32_PhysicalMemory | Select-Object DeviceLocator, Manufacturer, Speed, @{Name='CapacityGB';Expression={$_.Capacity/1GB}} | Format-Table -AutoSize
Get-Printer | Select-Object Name, DriverName, PortName, PrinterStatus | Format-Table -AutoSize
```
