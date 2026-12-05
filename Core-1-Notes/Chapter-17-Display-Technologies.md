# 📚 Chapter 17: Display Technologies (Lessons 60–66 | Core 1 — 220-1201)

### Color-Code Key
* 🔴 **Red** — Safety Warnings & Exam Traps
* 🟡 **Yellow** — Must-Memorize Numbers, Formulas & Acronyms
* 🔵 **Blue** — Classic Troubleshooting Symptoms & Fixes
* 🟢 **Green** — Pro Tips & Best Practices

## Lesson 60 & Lesson 61: Display Panel Types, Backlights & Components (Objective 3.1)

| Technology | How It Works | Strengths | Weaknesses / Trade-Offs | Primary Use Case |
| :--- | :--- | :--- | :--- | :--- |
| **TN (Twisted Nematic)** | Liquid crystals twist to block/allow backlight through color filters. | 🟡 Fastest response (`1ms`); highest refresh rates; lowest cost. | Poor viewing angles; washed-out blacks/contrast. | Competitive esports gaming; budget office monitors. |
| **IPS (In-Plane Switching)** | Liquid crystals align parallel to the glass substrate. | Best LCD color accuracy; 🟡 wide `178°` viewing angles. | Lower contrast (`~1000:1`); "IPS glow" in dark rooms. | Photo/video editing, graphic design, enterprise laptops. |
| **VA (Vertical Alignment)** | Liquid crystals tilt vertically to block backlight cleanly. | 🟡 Highest LCD contrast (`3000:1–5000:1`); deep blacks. | Slower pixel response (ghosting/smearing in dark scenes). | Home theater monitors, curved ultrawide displays. |
| **Mini-LED** | LCD illuminated by thousands of microscopic LED local dimming zones. | Near-OLED black levels with 🟡 extreme peak brightness (`1000+ nits`); no burn-in. | Expensive; minor "blooming" around bright objects on dark backgrounds. | High-end HDR creative monitors, flagship tablets/laptops. |
| **OLED (Organic LED)** | Organic carbon compounds emit light per individual pixel (no backlight). | Infinite contrast (true zero-nit blacks); 🟡 near-instantaneous response (`<0.1ms`). | Expensive; lower sustained brightness; 🔴 risk of **burn-in**. | Flagship smartphones, premium TVs, high-end HDR monitors. |

* **Backlight & Inverter (Lesson 60):** Modern LCDs use low-voltage DC **LED (Light-Emitting Diode)** backlights; legacy LCDs use **CCFL (Cold Cathode Fluorescent Lamp)** tubes powered by a high-voltage AC **inverter**.
  * 🔴 **Safety & Exam Trap:** Never touch an exposed CCFL inverter board while powered. If an older laptop screen is extremely dim (faint desktop visible with a flashlight) while external video works, the **backlight or inverter** failed.
* **Digitizer & Privacy Filter (Lesson 61):** **Digitizers** translate capacitive/resistive touch into OS input; **privacy filters** use micro-louvers (`~30°` viewing angle) to block shoulder surfing.

### 🛠️ Hands-On Lab (Lesson 60–61): Panel Backlight & Brightness Verification (`HOST-7440`)
* **Objective:** Inspect Windows WMI panel brightness levels and verify native LCD panel properties.
* **Command:**
  `Get-CimInstance -Namespace root\wmi -ClassName WmiMonitorBrightness | Select-Object CurrentBrightness, Levels`

## Lesson 62 & Lesson 63: Aspect Ratios, Resolutions, Refresh Rates & Color Standards (Objective 3.1)
* **🟡 4:3 (and 5:4) Legacy Standards (Lesson 62):** **VGA (Video Graphics Array)** (`640 × 480`), **SVGA (Super VGA)** (`800 × 600` — Windows safe/default fallback resolution when GPU drivers fail), **SXGA** (`1280 × 1024`, 5:4), **UXGA** (`1600 × 1200`).
* **🟡 16:10 ("The Golden Ratio" / Productivity Standard):** **WXGA+** (`1440 × 900`), **WUXGA** (`1920 × 1200`), **WQXGA** (`2560 × 1600`).
* **🟡 16:9 Widescreen & Ultrawide:** **720p HD** (`1280 × 720`; budget laptops `1366 × 768` WXGA), **1080p FHD** (`1920 × 1080`), **QHD / WQHD** (`2560 × 1440`), **4K UHD** (`3840 × 2160`), **5K** (`5120 × 2880`), **21:9 UWQHD** (`3440 × 1440`).
* **Key Metrics & Hardware (Lesson 63):**
  * 🟢 **Native Resolution:** Always run LCDs at their exact physical pixel grid to avoid interpolation blur.
  * 🟡 **PPI (Pixels Per Inch):** Pixel density per linear inch; **Nits (`cd/m²`)** measure flat-panel luminance (`300–400 nits` office; `600–1000+ nits` HDR), while **Lumens** measure projector brightness.
  * **Refresh Rate & VRR (Variable Refresh Rate):** Refresh rate (`Hz`) + **VRR** (AMD FreeSync / NVIDIA G-SYNC) eliminates **screen tearing**; pixel **Response Time (`ms`)** prevents ghosting.
  * **Color Gamuts & Depth:** **sRGB** (web/office), **Adobe RGB** (print), **DCI-P3** (cinema/HDR), **Rec. 2020** (4K/8K UHD mastering); **8-bit** (`16.7M` colors) vs. **10-bit HDR (High Dynamic Range)** (`1.07B` colors).
  * **PCIe (Peripheral Component Interconnect Express) Riser Cards:** Reorient expansion cards `90°` parallel to the motherboard in `1U`/`2U` rack servers and SFF chassis (PCIe 4.0+ requires shielded/impedance-matched risers to prevent EMI link degradation).

### 🛠️ Hands-On Lab (Lesson 62–63): GPU Resolution, Refresh Rate & EDID Audit (`HOST-7440`)
* **Objective:** Query active resolution, refresh rate, bit depth, and physical monitor **EDID (Extended Display Identification Data)** via PowerShell.
* **Commands:**
  1. `Get-CimInstance -ClassName Win32_VideoController | Select-Object Name, CurrentHorizontalResolution, CurrentVerticalResolution, CurrentRefreshRate, CurrentBitsPerPixel, DriverVersion`
  2. `Get-CimInstance -Namespace root\wmi -ClassName WmiMonitorID | ForEach-Object { [PSCustomObject]@{ Manufacturer = ($_.ManufacturerName | Where-Object {$_ -ne 0} | ForEach-Object {[char]$_}) -join ''; Model = ($_.UserFriendlyName | Where-Object {$_ -ne 0} | ForEach-Object {[char]$_}) -join ''; Year = $_.YearOfManufacture } }`

## Lesson 64 & Lesson 65: Video Cables, Connectors & Interfaces (Objective 3.2)

| Interface | Signal | Audio | Key Specs & Bandwidth Ceilings | Notes / Exam Traps |
| :--- | :--- | :--- | :--- | :--- |
| **VGA (DE-15)** | Analog RGB | ❌ No | 15-pin blue connector; degrades over long runs or EMI. | Missing Pin 1 (Red) = Cyan; Pin 2 (Green) = Magenta; Pin 3 (Blue) = Yellow. |
| **DVI (Digital Visual Interface)** | Digital / Analog | ❌ No (native) | **DVI-D** (Digital), **DVI-A** (Analog), **DVI-I** (Both). Single-Link (`~3.96 Gbps`); 🟡 **Dual-Link (`~9.9 Gbps`, `2560×1600 @ 60Hz` / `1080p @ 144Hz`)**. | Passive DVI-D ↔ HDMI adapters work via shared TMDS signaling. |
| **HDMI (High-Definition Multimedia Interface)** | Digital | ✅ Yes | 🟡 **1.4:** `10.2 Gbps` (`4K@30Hz`); **2.0:** `18 Gbps` (`4K@60Hz`); **2.1:** `48 Gbps` (`4K@120Hz` / `8K@60Hz`, eARC, VRR). | Enforces **HDCP (High-bandwidth Digital Content Protection)** DRM across all cables/splitters. |
| **DisplayPort (DP)** | Digital | ✅ Yes | 🟡 **1.2:** `21.6 Gbps` (`4K@60Hz`); **1.4:** `32.4 Gbps` HBR3 (`4K@144Hz`); **2.1:** up to `80 Gbps` (UHBR20). | Supports **MST (Multi-Stream Transport)** monitor daisy-chaining. |
| **USB-C / TB3 & 4 (Thunderbolt)** | Digital | ✅ Yes | 🟡 Thunderbolt 3/4 delivers `40 Gbps`, dual `4K@60Hz`, and up to `100W+` PD. | 🔴 Port must support **DisplayPort Alt Mode** or **Thunderbolt** for video. |

## Lesson 66: Projector Geometry & Display Troubleshooting Matrix (Objectives 3.1 & 5.3)
* **Projector Geometry:** **Keystone** fixes trapezoidal slant from angled placement; **Skew** fixes diagonal/rotational corner tilt; **Pincushion** (inward bow) and **Barrel** (outward bulge) fix wide-angle lens curvature.
* 🔵 **Quick Troubleshooting Reference:**
  * **No Signal:** Check OSD (On-Screen Display) **Input Source**, reseat/swap cables, press `Win + Ctrl + Shift + B` to reset Windows display driver, or reboot source device.
  * **Display Sizing / Cut-Off Edges:** Disable **Overscan** (set to 1:1 / "Just Scan" / "Fit to Screen") in TV OSD or GPU control panel.
  * **Burn-In vs. Image Retention:** Permanent pixel wear on **OLED** (**burn-in**) vs. temporary ghosting on LCD (**image retention**); mitigate with dark mode, auto-hide taskbar, and **Pixel Refresh/Shift**.
  * **Dead vs. Stuck Pixels:** **Dead** = permanently black; **Stuck** = locked on R, G, or B (can sometimes be fixed with RGB pixel-cycling tools).
  * **Cold / Hot Environments:** Extreme cold increases liquid crystal viscosity (sluggish response/ghosting until warmed); extreme heat causes backlight/OLED degradation or thermal shutdown.
  * **Projector Shutdown / Audio / Lamp:** Sudden shutdown = **overheating** from clogged air filter or failed fan; VGA/DVI projector audio requires a separate `3.5mm` cable (or switching Windows Sound Output to HDMI); 🔴 never touch a replacement projector bulb glass with bare fingers (skin oils cause hot spots and shatter the bulb).

### 🛠️ Hands-On Lab (Lesson 66): Live WDDM GPU Driver Reset & Scaling Verification
* **Objective:** Practice live display driver recovery without rebooting and confirm native panel scaling.
* **Steps:**
  1. Press **`Win + Ctrl + Shift + B`** on `HOST-7440` to trigger an instant WDDM (Windows Display Driver Model) graphics driver reset.
  2. Open **Settings > System > Display** and confirm both **Display resolution** and **Scale** match the panel's `(Recommended)` native settings.
