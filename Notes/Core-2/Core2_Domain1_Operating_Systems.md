# 📚 CompTIA A+ Core 2 (`220-1202`) — Domain 1: Operating Systems Complete Study Guide (Objectives 1.1 – 1.11 | Videos 1–25)

> **Portfolio Save Path:** `C:\APlus-Portfolio\Notes\Core-2\Core2_Domain1_Operating_Systems.md`
>
> **Exam Weight:** **31% of the Core 2 (`220-1202`) Examination** (Single Highest-Weighted Domain)
>
> **Videos Covered:** Professor Messer `220-1202` Playlist — Videos **1 through 25** (Entire Domain 1.0)

### 4-Color Study Key

* 🔴 **Red** — Safety Warnings & Exam Traps (data-loss hazards, upgrade blockers, classic CompTIA trick questions)
* 🟡 **Yellow** — Must-Memorize Numbers, Specifications, Commands & Acronyms (ceilings, ports, `.msc` / `.cpl` / Command-Line Interface (CLI) syntax)
* 🔵 **Blue** — Classic Troubleshooting Symptoms & Fixes (helpdesk root-cause workflows)
* 🟢 **Green** — Pro Tips & Best Practices (real-world Systems Administrator habits & interview talking points)

---

## Objective 1.1 — Operating Systems Overview & File Systems (Videos 1–2)

### Video 1: Operating Systems Overview (`12:59`)

* 🟡 **Operating System (OS) Categories:**
  * **Workstation Operating System (OS):** Desktop and laptop productivity environments (Microsoft Windows, Apple macOS, Linux, Google ChromeOS).
  * **Server Operating System (OS):** Centralized enterprise network services such as Active Directory (AD), Domain Name System (DNS), Dynamic Host Configuration Protocol (DHCP), and file or print sharing (Windows Server, Red Hat Enterprise Linux (RHEL), Ubuntu Server).
  * **Mobile Operating System (OS):** Touch-first, battery-optimized, application-store-driven systems (Apple iOS, Apple iPadOS, Google Android).
  * **Embedded / Internet of Things (IoT) Operating System (OS):** Purpose-built, low-footprint software running Automated Teller Machines (ATMs), Point of Sale (POS) terminals, smart thermostats, and network appliances with a minimal User Interface (UI).
* 🟡 **Linux Distributions ("Distros") & ChromeOS:**
  * Linux itself is strictly the **kernel** (the core bridging hardware and software). Distributions pair the Linux kernel with desktop environments (GNU Network Object Model Environment (GNOME), K Desktop Environment (KDE)), system tools, and package managers:
    * **Debian / Ubuntu / Linux Mint:** Use `.deb` packages managed by the Advanced Package Tool (`apt`).
    * **Red Hat Enterprise Linux (RHEL) / Fedora / Rocky Linux:** Use Red Hat Package Manager (`.rpm`) packages managed by Dandified YUM (`dnf`, replacing Yellowdog Updater, Modified (`yum`)).
    * **Kali Linux:** Debian-based cybersecurity and penetration-testing distribution.
    * **Google ChromeOS:** Lightweight Linux-kernel Operating System (OS) centered on the Chrome web browser and cloud-based web applications.
* 🟡 **Apple Operating System (OS) Ecosystem (Shared Unix/Darwin Core + iCloud, AirDrop, Handoff, Continuity):**
  * **macOS:** Full desktop Operating System (OS) (Finder, Unix Terminal, full local file-system access, signed Disk Image (`.dmg`) and Package (`.pkg`) installers).
  * **iOS (iPhone):** Touch-first smartphone Operating System (OS) with strictly sandboxed apps and Apple App Store enforcement ("walled garden").
  * **iPadOS (iPad):** Branched from iOS for tablets—adds Stage Manager, Split View, Slide Over, Apple Pencil support, and external monitor/mouse capabilities.
  * **watchOS / tvOS / visionOS:** Specialized single-purpose Operating Systems (OSes) for wearables, media streamers, and spatial computing.
* 🟡 **Software Development Kits (SDKs) & App Stores:**
  * **Apple iOS Software Development Kit (SDK) (`Xcode`):** Uses the Swift (and legacy Objective-C) language inside the Xcode Integrated Development Environment (IDE). 🔴 **Exam Trap:** **Xcode runs exclusively on macOS**—developers must use Apple hardware to compile and publish iOS apps.
  * **Google Android Software Development Kit (SDK) (`Android Studio`):** Uses Kotlin or Java (plus C/C++ via Native Development Kit (NDK)). Runs cross-platform on **Windows, macOS, and Linux**.
  * **App Distribution:** Apple App Store enforces strict review and blocks standard sideloading; Google Play Store uses **Google Play Protect**, yet Android allows third-party app stores and manual Android Package (`.apk`) sideloading (higher malware risk if unmanaged).
* 🟡 **Central Processing Unit (CPU) Architecture Ceilings:**
  * **32-bit (`x86`):** Hard memory ceiling of **4 Gigabytes (GB)** of Random Access Memory (RAM).
  * **64-bit (`x64`):** Massive Random Access Memory (RAM) ceiling; Windows stores 64-bit apps in `C:\Program Files` and runs 32-bit user apps via Windows 32-bit on Windows 64-bit (WoW64) in `C:\Program Files (x86)`.
  * **Advanced Reduced Instruction Set Computer Machines (`ARM` / `ARM64`):** Power-efficient Reduced Instruction Set Computer (RISC) architecture powering smartphones, Apple Silicon Macs, and ultrathin Windows laptops.
* 🔴 **Driver Architecture & End-of-Life (EOL) Traps:**
  * 64-bit Windows can run 32-bit *user applications*, **never 32-bit kernel device drivers** (and 64-bit Windows requires digitally signed drivers).
  * Running an Operating System (OS) past vendor **End of Life (EOL)** / **End of Support (EOS)** leaves newly discovered security vulnerabilities permanently unpatched.
* 🔵 **Linux Driver Challenges:** Vendors prioritize Windows/macOS first; proprietary closed-source drivers (e.g., Graphics Processing Unit (GPU) drivers) often require manually enabling vendor repositories, and kernel updates can break external drivers unless rebuilt automatically via Dynamic Kernel Module Support (DKMS).
* 🟢 **Pro Tip:** Always verify hardware against the vendor's **Hardware Compatibility List (HCL)** before purchasing or migrating an Operating System (OS).

### Video 2: File Systems (`5:51`)

| File System (Full Name & Acronym) | Primary OS | Key Exam Anchors & Limits |
| :--- | :--- | :--- |
| **New Technology File System (`NTFS`)** | Windows | Default Windows system format; supports **Access Control Lists (`ACLs`)**, **Encrypting File System (`EFS`)**, file compression, disk quotas, and journaling. |
| **Resilient File System (`ReFS`)** | Windows Server / Pro for Workstations | Built for massive storage pools and automatic detection/repair of silent data corruption. *(No `EFS` encryption; cannot boot standard desktop Windows.)* |
| **File Allocation Table 32-bit (`FAT32`)** | Cross-Platform | Legacy Universal Serial Bus (USB) compatibility; 🟡 **4 Gigabyte (`GB`) max single-file size**; zero native security/permissions. |
| **Extended File Allocation Table (`exFAT`)** | Cross-Platform | Built for flash drives and Secure Digital (`SD`) cards; removes the `4 GB` file cap with native Windows, macOS, and Linux read/write access. |
| **Third / Fourth Extended File System (`ext3` / `ext4`)** | Linux / Android | Standard Linux journaling file systems (`ext4` is the default on Ubuntu and Android). |
| **Extended File System (`XFS`)** | Linux (Enterprise) | High-performance 64-bit journaling file system (default on Red Hat Enterprise Linux (`RHEL`)); excels at **massive files and parallel Input/Output (`I/O`)**. |
| **Apple File System (`APFS`)** | macOS / iOS / iPadOS | Solid-State Drive (`SSD`) optimized; native encryption, rapid snapshots, and space sharing (replaced Hierarchical File System Plus (`HFS+`)). |

* 🟡 **Partition Styles — Master Boot Record (`MBR`) vs. Globally Unique Identifier (`GUID`) Partition Table (`GPT`):**
  * **Master Boot Record (`MBR`):** Legacy Basic Input/Output System (`BIOS`), **2 Terabytes (`TB`) maximum disk size**, **4 primary partitions** maximum (or 3 primary + 1 extended containing logical drives), no redundant backup table.
  * **Globally Unique Identifier (`GUID`) Partition Table (`GPT`):** Modern Unified Extensible Firmware Interface (`UEFI`, mandatory for Windows 11), supports drives **larger than 2 Terabytes (`TB`)**, **128 partitions** in Windows, plus a redundant backup partition table with Cyclic Redundancy Check 32-bit (`CRC32`) checksums.
* 🔴 **Quick Format Security Trap:** **Quick Format** only clears the file-system index (table of contents) in seconds without overwriting actual data blocks or scanning for bad sectors—deleted files remain recoverable with forensic tools! Use **Full Format** (which zero-fills sectors and checks for bad blocks on modern Windows) when repurposing drives.
* 🔵 **Troubleshooting:** *"File is too large for destination file system"* on a `32 GB` Universal Serial Bus (`USB`) drive = **`FAT32` `4 GB` cap** → reformat to **`exFAT`**. A `4 TB` drive only allowing `2 TB` usable = initialized as **`MBR`** → back up and convert to **`GPT`**.

### 🛠️ Ticket `C2-001` — Lab (Objective 1.1): OS Architecture, Partition Styles & File Systems (`HOST-7440`) *(✅ Completed)*

```powershell
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, OSArchitecture, BuildNumber | Format-Table -AutoSize
Get-Disk | Select-Object Number, FriendlyName, PartitionStyle, @{Name='SizeGB';Expression={[math]::Round($_.Size/1GB,2)}} | Format-Table -AutoSize
Get-Volume | Select-Object DriveLetter, FileSystemLabel, FileSystem, DriveType, @{Name='SizeGB';Expression={[math]::Round($_.Size/1GB,2)}} | Format-Table -AutoSize
```

---

## Objective 1.2 — Installing Operating Systems & Upgrading Windows (Videos 3–4)

### Video 3: Installing Operating Systems (`16:50`)

* 🟡 **Boot & Installation Methods:** Universal Serial Bus (`USB`) flash drive (`ISO` disk image), Optical Digital Versatile Disc (`DVD`), **Preboot Execution Environment (`PXE`)** network boot over Ethernet pulling images from **Windows Deployment Services (`WDS`)** or **Microsoft Deployment Toolkit (`MDT`)**, **Original Equipment Manufacturer (`OEM`)** recovery partition, and Internet / Cloud Download (Windows Cloud Reset / macOS Internet Recovery).
* 🟡 **Installation Types:**
  * **Clean (Full) Install:** Formats target partition fresh (best for malware cleanup, severe OS corruption, or `32-bit` → `64-bit` moves).
  * **In-Place Upgrade:** Preserves existing apps, files, and settings.
  * **Repair Install / Reset:** Rebuilds damaged system files while preserving user data.
  * **Image Deployment / Cloning:** Captures one configured "golden image" for mass rollout.
  * **Unattended Installation:** Uses an Extensible Markup Language (`XML`) answer file (`unattend.xml`) for zero-touch deployment.
  * **Multiboot (Dual Boot):** Two or more Operating Systems (`OSes`) on separate partitions/drives chosen at startup.
* 🔴 **Image Cloning Trap:** Always generalize a Windows golden image with the **System Preparation Tool (`Sysprep`)** before cloning—skipping `Sysprep` deploys duplicate **Security Identifiers (`SIDs`)** that break Active Directory (`AD`) trust and domain authentication!
* 🟢 **Pre-Installation Checklist:** Verify backups first, save BitLocker recovery keys, export user data/profiles (use Microsoft's **User State Migration Tool (`USMT`)** or OneDrive Known Folder Move in enterprises), stage storage/network drivers, verify 25-character product keys or Volume Licensing (**Key Management Service (`KMS`)** / **Multiple Activation Key (`MAK`)**), and confirm application compatibility.

### Video 4: Upgrading Windows (`8:34`)

* 🟡 **Windows 11 Minimum Hardware Requirements:**
  * **Central Processing Unit (`CPU`):** **64-bit only**, **1 Gigahertz (`GHz`)** or faster, **2+ cores** on Microsoft's supported processor list.
  * **Memory & Storage:** **4 Gigabytes (`GB`)** Random Access Memory (`RAM`) | **64 Gigabytes (`GB`)** storage.
  * **Firmware & Security:** **Unified Extensible Firmware Interface (`UEFI`)** with **Secure Boot** capability + **Trusted Platform Module (`TPM`) 2.0**.
  * **Graphics & Display:** DirectX 12 with **Windows Display Driver Model (`WDDM`) 2.0**; `> 9"` display at `720p`+.
* 🟡 **Microsoft Update Cadence & Support Lifecycle:**
  * **Quality Updates:** Monthly security patches & bug fixes ("Patch Tuesday" — 2nd Tuesday of every month).
  * **Feature Updates:** Annual releases adding new features.
  * **Support Windows:** Windows 10 Home/Pro = **18 months**; Windows 11 Home/Pro = **24 months**; Windows 11 Enterprise/Education = **36 months**.
  * **Key Milestones:** Windows 10 reached **End of Support (`EOS`) on October 14, 2025** (paid **Extended Security Updates (`ESU`)** required afterward); Windows 11 launched **October 5, 2021**.
* 🔴 **In-Place Upgrade Blockers (Require Clean Install):** Switching `32-bit` → `64-bit`, downgrading editions (`Pro` → `Home`), or changing base Operating System (`OS`) language.
* 🔵 **Rollback Window:** Windows saves the prior OS in `C:\Windows.old` for a **10-day rollback** (**Settings > System > Recovery > Go back**). Never run Disk Cleanup on *"Previous Windows installations"* until stability is confirmed!

### 🛠️ Ticket `C2-002` — Lab (Objective 1.2): Windows 11 Upgrade Readiness Audit (`HOST-7440`) *(✅ Completed)*

```powershell
Confirm-SecureBootUEFI
Get-Tpm | Select-Object TpmPresent, TpmReady, TpmEnabled, TpmActivated | Format-Table -AutoSize
Get-CimInstance Win32_ComputerSystem | Select-Object Name, Manufacturer, Model, @{Name='RAM_GB';Expression={[math]::Round($_.TotalPhysicalMemory/1GB,2)}} | Format-Table -AutoSize
```

---

## Objective 1.3 — Windows Editions & Core Features (Videos 5–6)

### Video 5: An Overview of Windows (`9:09`) & Video 6: Windows Features (`8:54`)

| Feature / Capability | Home | Professional (`Pro`) | Pro for Workstations | Enterprise / Education |
| :--- | :--- | :--- | :--- | :--- |
| **Active Directory (`AD`) Domain Join & Group Policy (`gpedit.msc`)** | No | **Yes** | **Yes** | **Yes** |
| **BitLocker Full-Disk Encryption & Encrypting File System (`EFS`)** | No\* | **Yes** | **Yes** | **Yes** |
| **Remote Desktop Protocol (`RDP` — Port `3389`) Host** | No *(Client only)* | **Yes** | **Yes** | **Yes** |
| **Hyper-V & Windows Sandbox** | No | **Yes** | **Yes** | **Yes** |
| **Resilient File System (`ReFS`) & Server Message Block (`SMB`) Direct (`RDMA`)** | No | No | **Yes** | **Yes** |
| **Max Physical Central Processing Units (`CPUs`) / Max `RAM` (64-bit)** | 1 / `128 GB` | 2 / `2 TB` | **4 / `6 TB`** | 4 / `6 TB` |
| **AppLocker / BranchCache / Credential Guard / Long-Term Servicing Channel (`LTSC`)** | No | No | No | **Yes** |

*\*Windows Home includes only basic Device Encryption on qualifying hardware, not full configurable BitLocker.*

* 🟡 **Key Features to Know:**
  * **Workgroup vs. Domain:** Peer-to-peer local accounts (Workgroup) vs. centralized authentication, Single Sign-On (`SSO`), and Group Policy Objects (`GPOs`) managed by a Domain Controller (`DC`).
  * **BitLocker & BitLocker To Go:** Full-volume encryption backed by Trusted Platform Module (`TPM`) (`BitLocker To Go` encrypts removable `USB` drives).
  * **Encrypting File System (`EFS`):** File/folder encryption tied to the user's Windows certificate on `NTFS` volumes.
  * **Remote Desktop Protocol (`RDP`):** Full remote Graphical User Interface (`GUI`) session on **Transmission Control Protocol (`TCP`) / User Datagram Protocol (`UDP`) port `3389`**.
  * **Windows Sandbox:** Lightweight, disposable Windows desktop wiped clean upon closing (ideal for testing suspicious files).
  * **User Account Control (`UAC`):** Prompts for elevation before system-wide changes occur.
  * **Windows Hello:** Biometric (fingerprint/face) or hardware-backed Personal Identification Number (`PIN`) authentication.
  * **Snap Layouts (`Win + Z`):** Windows 11 split-screen window organization.
* 🔴 **Classic Exam Traps:**
  * Windows Home can run the Remote Desktop **client**, never the **host**, and cannot join an on-premises Active Directory (`AD`) domain.
  * Copying an `EFS`-encrypted file from `NTFS` to a `FAT32` or `exFAT` drive **strips encryption immediately**!
* 🔵 **BitLocker Recovery Lockout:** Flashing `BIOS`/`UEFI` firmware or changing Secure Boot/`TPM` settings triggers the 48-digit BitLocker Recovery Key prompt. **Fix:** Suspend BitLocker before hardware/firmware maintenance and verify key backup to Active Directory (`AD`) or a Microsoft account.

### 🛠️ Ticket `C2-003` — Lab (Objective 1.3): Domain Status, BitLocker & RDP Verification (`HOST-7440`) *(✅ Completed)*

```powershell
Get-CimInstance Win32_ComputerSystem | Select-Object Name, PartOfDomain, Domain, Workgroup | Format-Table -AutoSize
Get-BitLockerVolume | Select-Object MountPoint, VolumeStatus, ProtectionStatus, EncryptionMethod | Format-Table -AutoSize
Get-NetTCPConnection -LocalPort 3389 -ErrorAction SilentlyContinue | Select-Object LocalAddress, LocalPort, State, OwningProcess | Format-Table -AutoSize
```

---

## Objective 1.4 — Task Manager, MMC & Additional Windows Tools (Videos 7–9)

### Video 7: Task Manager (`4:52`)

* 🟡 **Launch Shortcuts:** `Ctrl + Shift + Esc` (direct), `Ctrl + Alt + Del` → Task Manager, or `taskmgr.exe`.
* 🟡 **Key Tabs:**
  * **Processes:** Grouped Apps / Background / Windows processes (`End task`, or restart `Windows Explorer` (`explorer.exe`) to unfreeze the desktop shell without rebooting!).
  * **Performance:** Live `CPU`/`RAM`/Disk/Network/`GPU` graphs, Hardware Virtualization status, `RAM` slots used, and **`CPU` Up time** (exposes Windows **Fast Startup** when users claim they "shut down").
  * **App history:** Cumulative `CPU` time & network data for **Universal Windows Platform (`UWP`)** Microsoft Store apps only (not Win32 desktop apps!).
  * **Startup apps:** Disable **High-impact** logon programs to fix slow sign-ins.
  * **Users:** Per-session resource usage + Disconnect / Sign out idle users on shared PCs.
  * **Details:** Exact `.exe` names, **Process Identifier (`PID`)**, **Set priority** (CPU weight), **Set affinity** (pin process to specific CPU cores), and **Analyze wait chain** (find blocking processes holding up a frozen app).
  * **Services:** Quick view and link to `services.msc`.
* 🔴 **Realtime Priority Trap:** Never set a standard app to **Realtime** priority—it starves OS kernel and mouse/keyboard threads, locking up the PC.

### Video 8: The Microsoft Management Console (`15:40`)

* 🟡 **Microsoft Management Console (`mmc.exe`):** Modular framework loading snap-ins saved as **Microsoft Saved Console (`.msc`)** files (**File > Add/Remove Snap-in**; supports targeting remote computers).

| Command (`.msc`) | Snap-In Name | Core Administration & Exam Role |
| :--- | :--- | :--- |
| `compmgmt.msc` | **Computer Management** | All-in-one umbrella console (Event Viewer, Shared Folders, Local Users, Device/Disk Mgmt, Services); supports *"Connect to another computer."* |
| `eventvwr.msc` | **Event Viewer** | Inspect **Application, Security, Setup, and System** logs (Critical, Error, Warning, Information, Audit Success/Failure Event IDs). |
| `devmgmt.msc` | **Device Manager** | Update, disable, or **Roll Back Driver** (yellow warning triangle = driver/device error; down arrow = manually disabled). |
| `diskmgmt.msc` | **Disk Management** | Initialize disks (`MBR`/`GPT`), create/shrink/**Extend Volume**, format, assign drive letters. |
| `services.msc` | **Services** | Start/Stop/Restart; Startup Type (**Automatic**, **Automatic (Delayed Start)**, **Manual**, **Disabled**); **Dependencies** & **Recovery** tabs. |
| `taskschd.msc` | **Task Scheduler** | Automate scripts/backups via triggers (time, boot, logon, or **specific Event ID**) even when no user is signed in. |
| `perfmon.msc` | **Performance Monitor** | Real-time/historical performance counters & **Data Collector Sets** for 24-hour baselines. |
| `fsmgmt.msc` | **Shared Folders** | View local **Shares**, remote client **Sessions**, and **Open Files** (close locked files cleanly before reboots). |
| `lusrmgr.msc` | **Local Users and Groups** | Local accounts, password resets, and groups *(🔴 Pro/Enterprise only—missing in Home!)*. |
| `gpedit.msc` | **Local Group Policy Editor** | Local Computer & User policies *(🔴 Pro/Enterprise only—missing in Home!)*. |
| `certlm.msc` / `certmgr.msc` | **Certificates** | `certlm.msc` = **Local Machine** (all users on PC); `certmgr.msc` = **Current User** only. |

### Video 9: Additional Windows Tools (`12:25`)

* 🟡 **Must-Memorize Windows Administrative & Diagnostic Executables:**

| Run Command | Tool Name | High-Yield Exam & Helpdesk Role |
| :--- | :--- | :--- |
| **`msinfo32.exe`** | **System Information** | Deep read-only hardware/OS audit: `BIOS`/`UEFI` version & mode, Secure Boot state, installed/available `RAM`, hardware resources (Interrupt Requests (`IRQs`), Direct Memory Access (`DMA`)), and Problem Devices. Can export `.nfo` / `.txt` reports for tickets! |
| **`msconfig.exe`** | **System Configuration** | Control **General** startup mode (**Normal**, **Diagnostic**, **Selective Startup**), **Boot** options (**Safe Boot**: Minimal, Alternate Shell, Active Directory Repair, Network; Boot log; OS timeout), **Services** (**Hide all Microsoft services** to isolate third-party crashes), and quick links in **Tools**. |
| **`regedit.exe`** | **Registry Editor** | Hierarchical database storing Windows OS, hardware, and software settings across 5 root hives: `HKEY_CLASSES_ROOT` (`HKCR`), `HKEY_CURRENT_USER` (`HKCU`), `HKEY_LOCAL_MACHINE` (`HKLM`), `HKEY_USERS` (`HKU`), and `HKEY_CURRENT_CONFIG` (`HKCC`). |
| **`resmon.exe`** | **Resource Monitor** | Deeper real-time view than Task Manager—shows per-process **Disk Input/Output (`I/O`) queues**, **Associated Handles** (which app locked a file), **Listening Ports** & live `TCP` connections, and CPU **Analyze Wait Chain**. |
| **`dxdiag.exe`** | **DirectX Diagnostic Tool** | Audits Display/`GPU` drivers, Windows Display Driver Model (`WDDM`) version, Sound drivers, Input devices, and DirectX acceleration health. |
| **`dfrgui.exe`** | **Defragment and Optimize Drives** | Consolidates fragmented clusters on spinning **Hard Disk Drives (`HDDs`)** vs. sends **TRIM (`Retrim`)** maintenance commands to **Solid-State Drives (`SSDs`)**. |
| **`cleanmgr.exe`** | **Disk Cleanup** | Frees disk space (Temporary files, Recycle Bin, Windows Update Cleanup, `C:\Windows.old` via *Clean up system files*). |
| **`rstrui.exe`** | **System Restore** | Rolls system files, registry, and installed drivers back to an earlier **Restore Point** without touching personal user documents. |
| **`winver.exe`** | **About Windows** | Instant popup showing exact Windows edition, Feature Update version (e.g., `24H2`), and OS Build number. |

* 🔴 **Three Huge Video 9 Exam Traps:**
  1. **Registry Editor (`regedit.exe`):** There is **NO "Save" or "Undo" button**—changes commit live! Always **File → Export** a `.reg` backup before editing any registry key.
  2. **Defragmenting Solid-State Drives (`SSDs`):** Never run traditional mechanical defragmentation on an `SSD`—it causes unnecessary write wear with zero speed gain (`dfrgui.exe` automatically uses **TRIM / Optimize** on `SSDs`).
  3. **Safe Boot Loop (`msconfig.exe`):** If you check **Boot → Safe boot** in `msconfig.exe`, Windows will boot into Safe Mode *every single reboot* until you uncheck it!
* 🟢 **Pro Tip:** In **`msconfig.exe → Services`**, always check **"Hide all Microsoft services"** before clicking *Disable all*—this cleanly isolates crashing third-party apps without breaking Windows boot services.

### 🛠️ Ticket `C2-004` — Lab (Objective 1.4): Task Manager, MMC & Additional Windows Tools (`HOST-7440`) *(Part 1 ✅ Done; Run Quick Part 2!)*

```powershell
# Part 1 (Completed): Top 10 RAM Processes, Services & System Events
Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 10 Name, Id, @{Name='RAM_MB';Expression={[math]::Round($_.WorkingSet64/1MB,1)}}, CPU | Format-Table -AutoSize
Get-Service | Where-Object {$_.Name -in 'Spooler','TermService','EventLog','wuauserv'} | Select-Object Name, DisplayName, Status, StartType | Format-Table -AutoSize
Get-WinEvent -LogName System -MaxEvents 10 | Select-Object TimeCreated, Id, LevelDisplayName, ProviderName | Format-Table -AutoSize

# Part 2 (Video 9 Addition): Check SSD/HDD media type & launch msinfo32
Get-PhysicalDisk | Select-Object FriendlyName, MediaType, HealthStatus | Format-Table -AutoSize ; msinfo32
```

---

## Objective 1.5 — Windows Command Line & Network Command Line (Videos 10–11)

### Video 10: Windows Command Line Tools (`31:07`) — 🔥 Major Exam & PBQ Goldmine!

* 🟡 **Navigation & Directory Commands:**
  * `cd` / `chdir`: Change directory (`cd ..` = up one level; `cd \` = root of drive; `D:` = switch drive letter).
  * `dir`: List files and folders (`/a` shows hidden/system files, `/s` searches subdirectories, `/p` pauses per page).
  * `md` / `mkdir`: Make (create) a new directory.
  * `rd` / `rmdir`: Remove a directory (`/s` removes directory tree and files; `/q` quiet mode without confirmation).
  * `cls`: Clear the command prompt screen.
  * `help` or `<command> /?`: Display built-in syntax and switches for any command.
* 🟡 **File Management & Enterprise Copy Commands:**
  * `del` / `erase`: Delete files (not folders).
  * `copy`: Basic single-directory file copy (does **not** copy subdirectories).
  * `xcopy`: Extended copy supporting subdirectories (`/s` non-empty, `/e` including empty folders).
  * **`robocopy` (Robust File Copy):** Modern enterprise standard! Copies subdirectories, resumes interrupted network transfers, preserves New Technology File System (`NTFS`) permissions/timestamps, and mirrors folders (`/mir` or `/e`).
* 🟡 **System & Disk Repair Commands (Administrator Prompt Required):**
  * **`sfc /scannow` (System File Checker):** Scans all protected Windows operating system files and replaces corrupted files from a cached copy.
  * **`dism /online /cleanup-image /restorehealth` (Deployment Image Servicing and Management):** Repairs the underlying Windows component store image (run this *before* `sfc /scannow` if `sfc` fails to repair!).
  * **`chkdsk` (Check Disk):** Checks file system integrity and disk sectors (`chkdsk C: /f` fixes file system errors; `/r` locates bad sectors and recovers readable data—schedules at next reboot for locked `C:` volumes).
  * **`diskpart`:** Interactive command-line disk partitioning utility (`list disk`, `select disk X`, `clean`, `convert gpt`, `create partition primary`, `format fs=ntfs quick`, `assign`).
  * `format`: Formats a volume with a specified file system (e.g., `format E: /fs:exfat /q`).
  * `shutdown`: Power control (`/r` restart, `/s` shutdown, `/t 0` zero-second timer, `/a` abort pending shutdown, `/f` force close apps).
* 🟡 **Group Policy, Processes & Account CLI Commands:**
  * **`gpupdate /force`:** Immediately refreshes Computer and User Group Policy Objects (`GPOs`) without waiting for the default ~90-minute background cycle.
  * **`gpresult /r` (or `/h report.html`):** Displays the **Resultant Set of Policy (`RSoP`)** actually applied to the current user and computer (`/v` verbose).
  * **`tasklist` & `taskkill`:** List running processes with Process Identifiers (`PIDs`), and terminate processes (`taskkill /pid 1234 /f` or `taskkill /im notepad.exe /f`).
  * **`net use` & `net user`:** Map/disconnect network drives (`net use Z: \\DC01\Share`) and view/manage local user accounts (`net user jreed /active:yes`).
* 🔴 **Classic Exam Traps:**
  * `robocopy /mir` **deletes extra files** in the destination that do not exist in the source—double-check source and destination order before running!
  * `diskpart` `clean` instantly wipes the partition table of whichever disk is selected—always run `list disk` first!
* 🟢 **Pro Tip:** Memorize the repair combo **`DISM` → `sfc /scannow` → `chkdsk /f /r`**—this exact three-step ladder solves 90% of CompTIA Windows corruption questions.

### Video 11: The Windows Network Command Line (`20:00`) — 🔥 High-Yield PBQ Section!

| Command & Key Switches | What It Does & Exact Troubleshooting Use |
| :--- | :--- |
| **`ipconfig`** (`/all`, `/release`, `/renew`, `/flushdns`, `/displaydns`) | Shows Internet Protocol (`IP`) address, Subnet Mask, Default Gateway. `/all` adds Media Access Control (`MAC`) address, Dynamic Host Configuration Protocol (`DHCP`) server, and Domain Name System (`DNS`) servers. `/release` + `/renew` fixes Automatic Private Internet Protocol Addressing (`APIPA` `169.254.x.x`); `/flushdns` clears stale cached DNS entries. |
| **`ping`** (`-t`, `-n`, `-4`, `-6`) | Sends **Internet Control Message Protocol (`ICMP`)** Echo Requests to verify reachability and Round-Trip Time (`RTT`) latency. Test `127.0.0.1` (loopback Transmission Control Protocol / Internet Protocol (`TCP/IP`) stack) → Default Gateway → `8.8.8.8` → `google.com`. |
| **`tracert`** (`-d` skips DNS) | Traces every Layer 3 router hop between your workstation and a destination using incrementing **Time to Live (`TTL`)** values—pinpoints *where* packets drop. |
| **`pathping`** | Combines `ping` + `tracert` over several minutes to compute **per-hop packet loss percentage and latency** (takes longer, way more detail). |
| **`nslookup`** | Queries Domain Name System (`DNS`) servers directly to resolve hostnames to `IP` addresses (or reverse lookups) and test specific record types (`A`, `AAAA`, `MX`, `TXT`). |
| **`netstat`** (`-a`, `-n`, `-o`, `-b`) | Shows active `TCP`/`UDP` connections and listening ports. 🟡 Memorize **`netstat -ano`** (All sockets, Numeric IPs/ports, Owning Process Identifier (`PID`)) and `-b` (shows exact executable binary name—requires Admin). |
| **`arp -a`** (`arp -d *`) | Displays the local **Address Resolution Protocol (`ARP`)** cache mapping Layer 3 `IPv4` addresses to Layer 2 `MAC` hardware addresses. |
| **`hostname`** | Prints the exact local computer name (fast check before remote support or domain joins). |
| **`route print`** | Displays the workstation's active `IPv4` and `IPv6` routing table (including default gateway `0.0.0.0`). |

* 🔵 **Classic Troubleshooting Split:** Can `ping 8.8.8.8` (IP works) **but cannot `ping google.com`** (name fails) → **Domain Name System (`DNS`) problem**! Run `ipconfig /all` (verify DNS server IP), `ipconfig /flushdns`, and `nslookup google.com`.

### 🛠️ Ticket `C2-005` — Lab (Objective 1.5): Windows CLI, Policy & Network Diagnostics (`HOST-7440`)

```powershell
hostname ; ipconfig /all | Select-String "IPv4|Subnet|Gateway|DNS Servers|Physical Address"
gpresult /r | Select-String "OS Configuration|Domain Name|Applied Group Policy"
netstat -ano | Select-String "LISTENING" | Select-Object -First 15
nslookup homelab.local 192.168.0.233
```

---

## Objective 1.6 — Windows Control Panel & Windows Settings (Videos 12–13)

### Video 12: The Windows Control Panel (`22:09`)

* 🟡 **High-Yield Control Panel Applets (Know Exact Roles & `.cpl` Shortcuts):**
  * **Internet Options (`inetcpl.cpl`):** Configures system-wide **Proxy server** settings (Connections → LAN settings), Security Zones (Internet, Local Intranet, Trusted, Restricted), Privacy/Cookies, Content/Certificates, and Advanced **Transport Layer Security (`TLS`)** versions.
  * **Credential Manager:** Stores saved **Windows Credentials** (network shares, Remote Desktop Protocol (`RDP`) logins) and **Web Credentials**. 🔵 **Classic Fix:** Clear cached credentials here when a user's mapped drive keeps locking their Active Directory (`AD`) account after a password change!
  * **Programs and Features (`appwiz.cpl`):** Uninstall/repair desktop Win32 apps, **View installed updates** (remove a broken Windows patch), and **Turn Windows features on or off** (enable Hyper-V, Windows Sandbox, Telnet Client, Subsystems).
  * **Network and Sharing Center / Network Connections (`ncpa.cpl`):** View active network profile (**Private** vs. **Public** vs. **Domain**), Advanced Sharing Settings (Network Discovery, File & Printer Sharing, Password-Protected Sharing), and configure adapter `TCP/IPv4` settings.
  * **Power Options (`powercfg.cpl`):** Power plans (Balanced, High Performance, Power Saver), Sleep vs. **Hibernate** (saves `RAM` to `hiberfil.sys` and powers off completely), USB selective suspend, lid-close actions, and **Choose what the power buttons do** (disable **Fast Startup** here!).
  * **Indexing Options:** Controls which folders and file contents Windows Search indexes; **Rebuild** the index if search fails to locate existing files or spikes disk usage.
  * **File Explorer Options:** Toggle **Show hidden files, folders, and drives** and uncheck **Hide extensions for known file types** (🔴 **Security Tip:** Always show file extensions to spot double-extension malware like `invoice.pdf.exe`!).
  * **System (`sysdm.cpl`):** Rename PC, join Workgroup/Domain, configure **Virtual Memory (Paging File — `pagefile.sys`)**, **Environment Variables**, **System Protection (Restore Points)**, and Remote Desktop settings.
  * **Devices and Printers / Sound (`mmsys.cpl`) / User Accounts / BitLocker / Sync Center (Offline Files) / Mail (Outlook profiles) / Ease of Access.**

### Video 13: Windows Settings (`6:34`)

* 🟡 **Modern Settings App (`Win + I`) — Primary Categories:**
  * **System:** Display resolution/scaling/multiple monitors, Sound, Notifications & Focus, Power & Battery, Storage (**Storage Sense** auto-cleanup), Multitasking (Snap), **Recovery** (Reset this PC, Go back, Advanced startup), and About.
  * **Bluetooth & devices:** Pair Bluetooth peripherals, Printers & Scanners, Mouse & Touchpad sensitivity.
  * **Network & internet:** Wi-Fi, Ethernet, **Virtual Private Network (`VPN`)**, **Proxy**, **Metered Connection** (limits background Windows Updates/OneDrive sync on cellular hotspots), and Network Reset.
  * **Apps:** Installed apps (both Microsoft Store `UWP` and Win32), Default apps by file type/protocol, Optional features, and Startup apps.
  * **Accounts:** Microsoft Account vs. Local Account, **Access work or school** (join **Microsoft Entra ID** / Mobile Device Management (`MDM`)), Sign-in options (**Windows Hello**).
  * **Time & language:** Time zone, **Network Time Protocol (`NTP`)** clock sync, Region, Language packs.
  * **Gaming:** Xbox Game Bar, Captures, Game Mode (prioritizes foreground rendering).
  * **Accessibility:** Narrator, Magnifier, High Contrast, Closed Captions, Sticky Keys.
  * **Privacy & security:** **Windows Security**, App permissions (Camera, Microphone, Location), Find my device, Device Encryption.
  * **Windows Update:** Check/pause updates, **Active Hours** (blocks mid-shift reboots), Update History, **Delivery Optimization** (peer-to-peer LAN update sharing).

### 🛠️ Ticket `C2-006` — Lab (Objective 1.6): Control Panel, Credentials & Power Audit (`HOST-7440`)

```powershell
powercfg /getactivescheme ; cmdkey /list
Get-WindowsOptionalFeature -Online | Where-Object {$_.FeatureName -match "Hyper-V|Sandbox|Telnet"} | Select-Object FeatureName, State | Format-Table -AutoSize
```

---

## Objective 1.7 — Windows Network Technologies, Firewall, IP & Connections (Videos 14–17)

### Video 14: Windows Network Technologies (`8:27`)

* 🟡 **Workgroup vs. Domain & Home Sharing:**
  * **Network Discovery:** Uses Link-Layer Topology Discovery (`LLTD`) and Web Services Dynamic Discovery (`WS-Discovery`) so devices see each other on a Local Area Network (`LAN`).
  * **File & Printer Sharing (Server Message Block — `SMB` on `TCP 445`):** Share folders via Universal Naming Convention (`UNC`) paths (`\\ServerName\ShareName`) and map them to drive letters (`Z:`).
  * **Hidden Administrative Shares:** Built-in hidden shares ending in `$` (`C$`, `ADMIN$`, `IPC$`) accessible only to local/domain Administrators.
  * **Public Folder (`C:\Users\Public`):** Quick local/network sharing folder accessible to all accounts on a PC.
* 🔴 **Network Location Profiles:** Always assign untrusted coffee shop/hotel Wi-Fi as a **Public** profile (disables Network Discovery & File Sharing and tightens firewall rules). Use **Private** only on trusted home/lab networks, and **Domain** applies automatically when authenticated to Active Directory (`AD`).

### Video 15: Configuring Windows Firewall (`6:22`)

* 🟡 **Windows Defender Firewall (`wf.msc`):** Host-based, **stateful** firewall controlling **Inbound** (default: Block unless allowed) and **Outbound** (default: Allow unless blocked) traffic independently across **Domain**, **Private**, and **Public** profiles.
* 🟡 **Rule Types:** Filter by **Program** (`.exe`), **Port** (`TCP`/`UDP` number such as `3389` for `RDP`), **Predefined** (built-in Windows groups like Remote Desktop or File and Printer Sharing), or **Custom** (`IP` address ranges, protocols, interfaces).
* 🔵 **Troubleshooting:** Never leave the firewall permanently turned **Off**! If an app fails to communicate, temporarily test or inspect blocked rules inside `wf.msc`, then create a least-privilege allow rule strictly for that app/port and profile.

### Video 16: Windows IP Address Configuration (`10:42`)

* 🟡 **Dynamic vs. Static `IPv4` Assignment:**
  * **Dynamic Host Configuration Protocol (`DHCP` — `UDP 67/68`):** Automatically assigns `IP` address, Subnet Mask, Default Gateway, and `DNS` server via the **Discover, Offer, Request, Acknowledge (`DORA`)** lease process.
  * **Static `IP`:** Manually configured on servers (like your `DC01` at `192.168.0.233`), printers, and network gear so their address never changes.
  * **Automatic Private Internet Protocol Addressing (`APIPA` — `169.254.0.0/16`, Mask `255.255.0.0`):** Self-assigned by Windows when `DHCP` is unreachable—communicates on the local subnet only (zero internet / no Default Gateway!).
  * **Alternate Configuration Tab:** Lets a laptop use `DHCP` at the office while automatically falling back to a preconfigured **Static `IP`** (instead of `APIPA`) when plugged into a static-only field network!
* 🟡 **Dual-Stack `IPv4` & `IPv6`:** Modern Windows runs both `32-bit` `IPv4` and `128-bit` `IPv6` (`fe80::/10` = link-local unicast; `2000::/3` = global unicast).

### Video 17: Windows Network Connections (`12:08`)

* 🟡 **Connection Types & Enterprise Controls:**
  * **Virtual Private Network (`VPN`):** Encrypted tunnel across untrusted public networks into corporate resources (protocols: **Internet Key Exchange version 2 (`IKEv2`)**, **Secure Socket Tunneling Protocol (`SSTP`)**, **Layer 2 Tunneling Protocol over Internet Protocol Security (`L2TP/IPsec`)**; 🔴 avoid legacy **Point-to-Point Tunneling Protocol (`PPTP`)**—cryptographically broken!).
  * **Proxy Settings:** Route web traffic through an intermediary server for filtering/caching; configured manually (`IP:Port`) or automatically via **Web Proxy Auto-Discovery (`WPAD`)** and **Proxy Auto-Configuration (`.pac`)** scripts.
  * **Metered Connections:** Flags a Wi-Fi or **Wireless Wide Area Network (`WWAN` / Cellular 4G/5G)** connection to throttle heavy background updates and save data caps.
  * **Wired Ethernet (`NIC`) Properties:** Speed & Duplex (keep on **Auto-Negotiation** unless matching a locked switch port), **Wake-on-LAN (`WoL`)** magic packets, and **Quality of Service (`QoS`)** packet scheduling.

### 🛠️ Ticket `C2-007` — Lab (Objective 1.7): Firewall Profiles, Network Category & Active Shares (`HOST-7440`)

```powershell
Get-NetConnectionProfile | Select-Object InterfaceAlias, Name, NetworkCategory, IPv4Connectivity | Format-Table -AutoSize
Get-NetFirewallProfile | Select-Object Name, Enabled, DefaultInboundAction, DefaultOutboundAction | Format-Table -AutoSize
Get-SmbShare | Select-Object Name, Path, Description | Format-Table -AutoSize
```

---

## Objective 1.8 — macOS Overview, System Settings & Features (Videos 18–20)

### Video 18: macOS Overview (`11:24`)

* 🟡 **Core Interface & Navigation:**
  * **Finder:** macOS equivalent of Windows File Explorer (always running; manages files, drives, AirDrop, and network mounts).
  * **Dock:** Bottom application launcher and running-app switcher (equivalent to Windows Taskbar).
  * **Menu Bar:** Fixed at the very top of the screen—changes dynamically to match the currently active app (Apple Menu on far left; Status/Control Center icons on right).
  * **Spotlight Search (`Command + Space`):** Instant system-wide search for apps, files, calculations, and settings.
  * **Force Quit (`Command + Option + Esc`):** macOS quick-kill menu for frozen applications (or use **Activity Monitor**—the macOS twin of Task Manager!).
* 🟡 **Application Installation & File Types:**
  * **Apple Disk Image (`.dmg`):** Virtual mounted disk—open it and drag the Application bundle (`.app`) into the `/Applications` folder, then eject the `.dmg`.
  * **Installer Package (`.pkg`):** Wizard-driven installer for apps requiring background services or system-wide permissions.
  * **Uninstalling:** Usually just drag the `.app` from `/Applications` to the **Trash** (some `.pkg` apps include dedicated uninstallers).
* 🟡 **macOS Built-In Security & Utilities:**
  * **Time Machine:** Automated incremental system/file backup to an external drive or Network-Attached Storage (`NAS`).
  * **FileVault:** Full-disk encryption for macOS (Apple's equivalent of Windows BitLocker).
  * **Gatekeeper:** Verifies developer code signatures before allowing downloaded apps to execute.
  * **System Integrity Protection (`SIP`):** Protects core macOS system folders even from the `root` account.
  * **Disk Utility:** Format (`APFS`/`exFAT`), partition, and run **First Aid** to repair disk errors (`diskmgmt.msc` + `chkdsk` twin).
  * **Console:** macOS log viewer (`eventvwr.msc` twin) | **Terminal:** Unix shell (`zsh` default, supports `bash`).

### Video 19: macOS System Preferences / System Settings (`6:36`)

* 🟡 **Key Configuration Panes:**
  * **Displays:** Resolution scaling, arrangement for multi-monitor setups, Night Shift, True Tone.
  * **Network:** Wi-Fi, Ethernet, `VPN`, Firewall, Proxy, and Service Order priority.
  * **Printers & Scanners:** AirPrint, Internet Printing Protocol (`IPP`), and Bonjour auto-discovery.
  * **Privacy & Security:** App permissions (Camera, Mic, Full Disk Access), **FileVault**, **Firewall**, and **Gatekeeper** ("Allow applications downloaded from").
  * **Users & Groups:** Administrator vs. Standard accounts, Fast User Switching, Login Items.
  * **Accessibility / Notifications / Software Update / Time Machine / General (AirDrop & Handoff).**

### Video 20: macOS Features (`11:17`)

* 🟡 **Productivity & Continuity Tools:**
  * **Mission Control & Spaces (Multiple Desktops):** Overview of all open windows and virtual desktops (Windows `Win + Tab` Task View twin).
  * **Keychain Access:** Encrypted password, certificate, and Wi-Fi key vault synced via iCloud (Windows Credential Manager twin).
  * **AirDrop:** Fast ad-hoc peer-to-peer file sharing between Apple devices using **Bluetooth** for discovery and direct **Wi-Fi** for high-speed transfer.
  * **Handoff & Continuity:** Start an email, webpage, or Universal Clipboard copy on an iPhone and finish seamlessly on a Mac/iPad signed into the same Apple Account.
  * **Screen Sharing / Remote Management:** Built-in **Virtual Network Computing (`VNC`)** (port `5900`) and Apple Remote Desktop support.
  * **Multi-Touch Trackpad Gestures:** Pinch to zoom, two-finger scroll/right-click, three/four-finger swipe between Spaces.
  * **Boot Recovery Shortcuts:** Hold **Power Button** on Apple Silicon Macs (or **`Command + R`** on Intel Macs) to enter **macOS Recovery** (reinstall OS, run Disk Utility, restore Time Machine).

### 🛠️ Ticket `C2-008` — Lab (Objective 1.8): Cross-Platform Windows ↔ macOS Diagnostic Mapping

```powershell
@(
  [pscustomobject]@{Task="Full-Disk Encryption"; Windows="BitLocker"; macOS="FileVault"}
  [pscustomobject]@{Task="Process & CPU Monitor"; Windows="Task Manager (taskmgr)"; macOS="Activity Monitor"}
  [pscustomobject]@{Task="System Logs"; Windows="Event Viewer (eventvwr.msc)"; macOS="Console"}
  [pscustomobject]@{Task="Disk Partition & Repair"; Windows="Disk Mgmt / chkdsk"; macOS="Disk Utility (First Aid)"}
  [pscustomobject]@{Task="Saved Credentials"; Windows="Credential Manager"; macOS="Keychain Access"}
  [pscustomobject]@{Task="Automated Backup"; Windows="File History / Backup"; macOS="Time Machine"}
) | Format-Table -AutoSize
```

---

## Objective 1.9 — Linux Fundamentals & Commands Parts 1 & 2 (Videos 21–23)

### Video 21: Linux (`11:11`)

* 🟡 **Core Concepts:** Open-source Operating System (`OS`) kernel with modular shells (most commonly **Bourne-Again Shell (`bash`)** or **Z Shell (`zsh`)**).
* 🟡 **Linux File System Hierarchy (Everything Starts at Root `/`):**
  * `/home`: Individual user home directories (`/home/vaughn`) | `/root`: Superuser (`root`) home directory.
  * `/etc`: System-wide configuration files (like `/etc/hosts` and `/etc/passwd`).
  * `/var`: Variable data—most importantly system **log files (`/var/log`)** and spool directories.
  * `/bin` & `/sbin`: Essential user and system administrator binaries.
  * `/dev`: Hardware device files (e.g., `/dev/sda`, `/dev/nvme0n1`).
  * `/tmp`: Temporary files cleared on reboot | `/mnt` & `/media`: Mounted external/network drives.
* 🔴 **Case Sensitivity Trap:** Unlike Windows, **Linux is 100% case-sensitive!** `Report.txt`, `report.txt`, and `REPORT.txt` are three completely separate files in the same directory!

### Video 22: Linux Commands Part 1 (`35:30`) — Files, Navigation & Permissions

* 🟡 **Navigation & File Operations:**
  * `pwd` (Print Working Directory) | `cd` (Change Directory) | `ls` (`-l` long listing with permissions, `-a` hidden dotfiles `.bashrc`, `-la` combined).
  * `mkdir` / `rmdir` | `cp` (copy; `-r` recursive) | `mv` (move OR **rename** files!) | `rm` (remove; 🔴 **`rm -rf`** recursively force-deletes with zero Recycle Bin!).
  * `cat` (print whole file) | `less` / `more` (scroll long files) | `head` / `tail` (`tail -f /var/log/syslog` watches live log updates!).
  * `grep` (Global Regular Expression Print — searches text patterns inside files; `-i` case-insensitive, `-r` recursive).
  * `find` (locates files/folders by name, size, or modified date) | `man <cmd>` (opens full manual pages) | `nano` & `vi`/`vim` (terminal text editors).
* 🟡 **Superuser & Permissions (`rwx` Octal Math — MUST MEMORIZE!):**
  * **`sudo` (Superuser Do):** Runs a single command with elevated `root` privileges (logs the user's audit trail). **`su` (Switch User):** Switches shell session to another user (`root` by default). **`passwd`:** Changes a user's password.
  * **Permission Bits (Read = `4`, Write = `2`, Execute = `1`) across User (`u`), Group (`g`), Other (`o`):**
    * `chmod 755 script.sh` → Owner `rwx` (`4+2+1=7`), Group `r-x` (`4+1=5`), Other `r-x` (`4+1=5`).
    * `chmod 600 private.key` → Owner `rw-` (`6`), Group `---` (`0`), Other `---` (`0`) *(required for Secure Shell (`SSH`) keys!)*.
    * `chown user:group file.txt` → Changes file **owner** and **group** ownership.

### Video 23: Linux Commands Part 2 (`21:38`) — Processes, Disks, Packages & Networking

* 🟡 **Processes, Services & Scheduling:**
  * `ps aux`: Snapshot of all running processes and Process Identifiers (`PIDs`).
  * `top` / `htop`: Live interactive CPU/RAM process monitor (Linux Task Manager twin).
  * `kill <PID>` (graceful `SIGTERM`) vs. **`kill -9 <PID>`** (immediate force kill `SIGKILL`).
  * `systemctl`: Controls `systemd` background services (`sudo systemctl status|start|stop|restart|enable ssh`).
  * `crontab -e`: Schedules recurring automated jobs (Linux Task Scheduler twin).
* 🟡 **Storage, Archives & Packages:**
  * `df -h` (Disk Free — shows mounted disk capacities in human-readable `GB`) vs. `du -sh *` (Disk Usage — shows folder sizes).
  * **`dd` (Data Duplicator):** Low-level bit-for-bit disk cloning/imaging (e.g., `dd if=/dev/sda of=/backup/disk.img` — 🔴 nicknamed *"Disk Destroyer"* if you mix up `if=` input file and `of=` output file!).
  * `tar` (`-czvf` create gzip archive; `-xzvf` extract) | `apt` (`sudo apt update && sudo apt upgrade` on Debian/Ubuntu) | `dnf`/`yum` (Red Hat/Fedora).
* 🟡 **Networking & Remote Management:**
  * **`ip a`** / `ip r` (modern replacement for legacy `ifconfig` & `route`) | `ping` | `dig` / `nslookup` | `ss -tulnp` (modern replacement for `netstat`).
  * **`ssh user@host`** (Secure Shell — encrypted remote terminal on `TCP 22`) & **`scp`** (Secure Copy Protocol over `SSH`).
  * **Samba (`smb`):** Lets Linux share files/printers seamlessly with Windows Server Message Block (`SMB`) clients.

### 🛠️ Ticket `C2-009` — Lab (Objective 1.9): Linux CLI Navigation, Permissions & Network Drill (`Ubuntu 24.04 LTS` or `WSL`)

```bash
mkdir -p ~/aplus-lab && cd ~/aplus-lab && echo "Core 2 Linux Lab Active" > audit.txt && chmod 640 audit.txt && ls -la audit.txt
ip -brief a ; df -h / ; ps aux --sort=-%mem | head -n 6
```

---

## Objective 1.10 — Installing Applications (Video 24)

### Video 24: Installing Applications (`16:27`)

* 🟡 **Pre-Installation Verification:**
  * **System Requirements:** Check `OS` version, `32-bit` vs. `64-bit` vs. `ARM64` architecture, `CPU`/`RAM`/disk space, and runtime prerequisites (e.g., `.NET Framework`, Visual C++ Redistributables, Java).
  * **Licensing & Distribution:** Per-user, per-device, concurrent/floating, Subscription, Open-Source, or Volume Licensing.
  * **Windows Installer Types:** Executable (`.exe`), **Microsoft Installer (`.msi` — enterprise standard supporting Group Policy Object (`GPO`) & silent `/qn` installs)**, **MSIX / AppX** (modern sandboxed Store packages), and **Windows Package Manager (`winget`)**.
* 🟡 **Enterprise & Automated Deployment:**
  * Push software silently across hundreds of endpoints using **Group Policy Objects (`GPOs`)**, **Microsoft Endpoint Configuration Manager (`MECM`/`SCCM`)**, or **Mobile Device Management (`MDM` / Microsoft Intune)**.
  * **Application Storefronts vs. Sideloading:** Official stores (Microsoft Store, Mac App Store, Google Play) automatically verify signatures and patch apps; sideloading bypasses store vetting and increases malware exposure.
* 🔴 **Security & Permission Traps:**
  * **Digital Code Signing & Microsoft Defender SmartScreen:** Warns when an installer has an unknown publisher or invalid signature—never blindly click *Run anyway* on untrusted downloads!
  * **User Account Control (`UAC`):** Standard users cannot write to `C:\Program Files` or `HKEY_LOCAL_MACHINE` (`HKLM`)—requires local Administrator elevation (principle of least privilege).
  * **Bundled Potentially Unwanted Programs (`PUPs`):** Always choose **Custom/Advanced Install** on freeware utilities to uncheck bundled adware/toolbars.
* 🔵 **Legacy Application Compatibility:** Right-click an older `.exe` → **Properties → Compatibility tab** to run in **Compatibility Mode** (e.g., Windows 8/7), reduce color mode, or **Run this program as an administrator**.

### 🛠️ Ticket `C2-010` — Lab (Objective 1.10): Package Manager (`winget`) & Digital Signature Audit (`HOST-7440`)

```powershell
winget list | Select-Object -First 15
Get-AuthenticodeSignature "C:\Windows\System32\notepad.exe" | Select-Object Path, Status, @{Name='Signer';Expression={$_.SignerCertificate.Subject}} | Format-List
```

---

## Objective 1.11 — Cloud Productivity Tools (Video 25)

### Video 25: Cloud Productivity Tools (`9:47`)

* 🟡 **Software as a Service (`SaaS`) Productivity Suites:**
  * **Microsoft 365** (Word, Excel, PowerPoint, Outlook, Teams, SharePoint, OneDrive) and **Google Workspace** (Docs, Sheets, Slides, Gmail, Meet, Google Drive).
  * **Core Advantages:** Browser-based cross-platform access (Windows, macOS, Linux, iOS, Android), automatic vendor patching, real-time co-authoring, and version history (instant rollback from accidental edits or ransomware!).
* 🟡 **Cloud Storage & Synchronization:**
  * **OneDrive / Google Drive / Dropbox / iCloud Drive:** Sync local folders to cloud storage automatically; **Files On-Demand** saves local `SSD` space by downloading files only when opened.
  * **Shared Collaboration & Access Controls:** Configure granular permissions (**Viewer / Read-Only**, **Commenter**, **Editor**) and set link expiration dates or organization-only restrictions.
* 🟡 **Unified Communications & Messaging:**
  * Video conferencing, screen sharing, persistent chat channels, and shared team calendars (Microsoft Teams, Zoom, Slack, Google Meet).
* 🔴 **Cloud Productivity Security Traps:**
  * **"Anyone with the link can edit":** Over-permissive public share links are a #1 cause of accidental corporate data leaks—always apply **Least Privilege** (specific named users or internal organization only).
  * **Syncing ≠ Full Backup:** Cloud sync replicates deletions and ransomware encryption across devices in seconds—rely on **Version History** plus independent offline/immutable backups (`3-2-1` rule)!
  * **Shadow Information Technology (`Shadow IT`):** Employees uploading corporate data to unapproved personal Dropbox/Google Drive accounts bypasses company **Data Loss Prevention (`DLP`)** controls.

### 🛠️ Ticket `C2-011` — Lab (Objective 1.11): Cloud Sync Client & Git Remote Verification (`HOST-7440`)

```powershell
Get-Process | Where-Object {$_.Name -match "OneDrive|GoogleDrive|Dropbox|Teams"} | Select-Object Name, Id, @{Name='RAM_MB';Expression={[math]::Round($_.WorkingSet64/1MB,1)}} | Format-Table -AutoSize
Set-Location "C:\APlus-Portfolio" ; git remote -v ; git status -s
```

---
## Appendix: Linux CLI <-> PowerShell Rosetta Stone
| Task | Linux (Ubuntu CLI) | Windows PowerShell |
| :--- | :--- | :--- |
| List files (hidden) | `ls -la` | `Get-ChildItem -Force` |
| Current folder | `pwd` | `Get-Location` |
| Search text | `grep -i 'err' file` | `Select-String 'err' file` |
| Processes | `ps aux` | `Get-Process` |
| Kill PID | `kill -9 <PID>` | `Stop-Process -Id <PID> -Force` |
| Restart service | `sudo systemctl restart ssh` | `Restart-Service Spooler` |
| IP / interfaces | `ip a` | `Get-NetIPAddress` |
| DNS test | `dig google.com` | `Resolve-DnsName google.com` |
| Ports | `ss -tulnp` | `Test-NetConnection` |
| Permissions | `chmod 755 file` | `icacls` |
| Disk space | `df -h` | `Get-PSDrive` |
| Updates | `sudo apt update && sudo apt upgrade` | `winget upgrade --all` |
| Help | `man <cmd>` | `Get-Help <cmd> -Examples` |
