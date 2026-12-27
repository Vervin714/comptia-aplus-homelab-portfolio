# 🛡️ Industry Gold-Standard Pre-Change & Backup Standard Operating Procedure (`SOP`)

> **Golden Rule of IT Operations & CompTIA A+:** **NEVER** apply an OS upgrade, disk operation (`chkdsk /f`, `diskpart`), registry edit, firmware/BIOS flash, or bulk deletion until you have a **verified rollback path** in place first.

## 1. The Industry Gold Standard: The **`3-2-1` Backup Rule**

Every enterprise IT department and CompTIA exam anchors disaster recovery on the **`3-2-1` Backup Strategy**:

* **`3` Total Copies of Your Data:** Your live working copy + **2** backups.
* **`2` Different Storage Media Types:** For example, your internal `NVMe SSD` + an external `USB` drive or `NAS` (never store all 3 copies on the same physical hard drive!).
* **`1` Offsite / Air-Gapped / Immutable Copy:** Physically disconnected from the PC or stored in encrypted cloud storage (`GitHub`, `OneDrive`, `Backblaze`) so a house fire, theft, power surge, or ransomware attack cannot wipe out all copies simultaneously.

> 🔴 **Critical Exam & Real-World Trap:** **`RAID` (`RAID 1`, `5`, `6`, `10`) is NOT a backup!** `RAID` protects against *hardware drive failure*, not accidental deletion, file corruption, or ransomware—if you delete a file on `RAID 1`, it is instantly deleted from both mirrored disks. Similarly, **cloud sync (`OneDrive` / `iCloud`) is NOT a standalone backup** unless paired with Version History and an offline copy.

## 2. Step-by-Step Pre-Change Backup Process (Before Any Update, Deletion, or System Change)

Follow these **5 steps in exact order** whenever you are about to modify a workstation, server, or important folder:

### Step 1: Classify What You Are Changing (Pick the Right Backup Layer)

Not every change needs a 4-hour full-disk clone. Match the backup tool to the risk level:

| Change You Are About to Make | Required Pre-Change Backup | How to Do It (GUI & CLI) |
| :--- | :--- | :--- |
| **Editing a Config File or Script** (`C:\APlus-Portfolio\`) | **Version Control Commit (`Git`)** | Run `git status` and `Sync-Portfolio "Pre-change checkpoint"` before editing. |
| **Editing the Windows Registry** (`regedit.exe`) | **Export the Target Registry Key (`.reg`)** | In `regedit.exe`: Right-click the exact key → **Export** → save `.reg` file to Desktop/Backup folder. |
| **Installing a Driver, App, or Windows Patch** | **Windows System Restore Point** | Press `Win + R` → `sysdm.cpl` → **System Protection** tab → **Create...** *(CLI: `Checkpoint-Computer -Description "Pre-Update"`)*. |
| **Modifying a Virtual Machine (`VM`) or Server (`DC01`)** | **Hypervisor Snapshot / Checkpoint** | In Hyper-V / VirtualBox / Proxmox: Right-click VM → **Checkpoint / Take Snapshot** before touching OS/AD settings. |
| **Major OS Upgrade, `chkdsk /f`, Partitioning, or Wipe** | **User Data Backup + Full System Image + Recovery Keys** | Back up `C:\Users\<Name>` (or enterprise **`USMT`**), save **BitLocker 48-digit Recovery Key**, and capture a full system image. |
| **Bulk File Cleanup / Deletions** | **Quarantine Staging + `SHA-256` Manifest** | Move files to a temporary quarantine folder for **48–72 hours** before permanently emptying Recycle Bin. |

### Step 2: Secure Your "Keys to the Kingdom" First

Before any BIOS/UEFI update, Windows feature upgrade, or disk repair:

1. **Back up your BitLocker 48-digit Recovery Key** (verify it is saved in your Microsoft Account, Active Directory, or printed in a safe—a BIOS/TPM change can trigger a BitLocker lockout screen!).
2. **Verify your password manager / `MFA` recovery codes** are accessible from a second device (like your phone) in case the PC needs a clean reinstall.

### Step 3: Execute the Data Backup (2 Fast Windows Methods)

#### Method A — Enterprise Folder Mirror (`robocopy` — Best for Personal & Portfolio Files)

Plug in an external USB drive (e.g., `E:`) and run `robocopy` (which preserves timestamps, folder trees, and retries dropped reads):

```cmd
robocopy "C:\Users\Vaughn\Documents" "E:\Backups\HOST7440\Documents" /e /r:2 /w:2
robocopy "C:\APlus-Portfolio" "E:\Backups\HOST7440\APlus-Portfolio" /e /r:2 /w:2
```

*(🟢 Notice we use **`/e`** [copy all subdirectories including empty ones] rather than `/mir`, so accidental deletions on `C:` never wipe out your backup folder on `E:`!)*

#### Method B — Full Bare-Metal System Image (Best Before Major OS Upgrades)

* **Windows Built-In GUI:** Open **Control Panel → Backup and Restore (Windows 7) → Create a system image** → save to your external USB drive or network share (captures Windows, drivers, apps, and files in one restorable image).
* **Enterprise / Homelab Favorite:** **Veeam Agent for Microsoft Windows (Free Edition)** or **Macrium Reflect** — creates compressed, scheduled incremental full-disk images with a bootable USB rescue stick.

### Step 4: Verify the Backup (The Step Most Beginners Skip!)

**An untested backup is just a rumor.** Take 30 seconds to verify before making your change:

1. **Browse the destination drive (`E:\Backups\...`)** and actually open 2–3 random files (a PDF, a photo, a `.md` note) to confirm they are readable and not `0 KB`.
2. **Eject external USB drives cleanly** (System Tray → *Safely Remove Hardware*) and unplug them before running destructive disk commands (`diskpart`, `chkdsk /f`, OS installers) so you can **never** accidentally format your backup drive!

### Step 5: Perform the Change → Verify → Clean Up Old Buffers

1. **Execute your planned update, `chkdsk /f` reboot, or deletion.**
2. **Test full system functionality** (apps launch, network/DNS works, files open).
3. **Only after 48–72 hours of normal operation**, empty `Recycle Bin`, delete temporary quarantine folders, and remove old unnecessary VM checkpoints (leaving old VM snapshots running forever consumes massive disk space and slows disk I/O!).

## 3. Your Quick 60-Second Pre-Change Checklist (`HOST-7440` & `DC01`)

* [ ] **Git pushed?** (`Sync-Portfolio` run so `C:\APlus-Portfolio` is safe in GitHub)
* [ ] **Restore Point / Snapshot created?** (`sysdm.cpl` → Create, or Hypervisor Snapshot)
* [ ] **BitLocker key verified?** (Confirmed accessible outside this PC)
* [ ] **Critical user folders copied to external USB (`E:`) and spot-checked?**
* [ ] **External backup USB unplugged** before running disk/OS changes?