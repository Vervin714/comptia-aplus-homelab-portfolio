# 🎯 Real-World Examples: When to Use Each Pre-Change Backup Layer

Here is how each of the **6 backup scenarios** from your SOP applies to **real things you have already done on `HOST-7440` and `DC01`**—plus the exact real-world IT ticket you will see on the job.

---

### 1. Editing a Config File or Script → **Version Control Commit (`Git`)**
* **Your Real Homelab Example (Already Happened!):**
  * Remember earlier when you reorganized `C:\APlus-Portfolio\`, updated `README.md`, and edited your PowerShell scripts (`Test-NetworkPath.ps1`, `Get-WorkstationHealth.ps1`)? Running `Sync-Portfolio` before a major edit saved an exact timestamped snapshot on GitHub. If a script edit ever broke syntax, `git checkout` or `git revert` puts the working script back in 2 seconds.
* **Real-World SysAdmin / Help Desk Example:**
  * You are updating a shared PowerShell onboarding script or a Linux `/etc/nginx/nginx.conf` web config. You commit the working version to Git *before* editing—so if the new config throws an error, you roll back to the last known-good commit immediately.

---

### 2. Editing the Windows Registry (`regedit.exe`) → **Export the Target Registry Key (`.reg`)**
* **Your Real Homelab Example (Already Happened!):**
  * In your **`Ticket003_MDM_Policy_USB_Remediation.md`**, you had to clean up stuck Mobile Device Management (`MDM`) policy keys inside `HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\PolicyManager` to restore USB access—and when you enabled Remote Desktop on `DC01`, you modified `HKLM:\System\CurrentControlSet\Control\Terminal Server\fDenyTSConnections`. Exporting that exact registry folder to a `.reg` file first means double-clicking that `.reg` file restores the exact original values if Windows complains.
* **Real-World Help Desk Example:**
  * A user's Outlook or File Explorer context menu is broken and a vendor KB tells you to delete a `CLSID` key in `regedit.exe`. Because `regedit.exe` has **no "Undo" button**, you right-click that key → **Export** first so you can re-import it if an app stops launching.

---

### 3. Installing a Driver, App, or Windows Patch → **Windows System Restore Point (`sysdm.cpl`)**
* **Your Real Homelab Example (Already Happened!):**
  * In your **`Ticket-006-Multi-Device-Latency-OS-updates.md`**, OS and driver updates caused latency/instability across devices. Creating a **System Restore Point** (`Checkpoint-Computer`) right before installing a new Dell Thunderbolt/Wi-Fi driver or cumulative Windows Update lets you roll Windows system files and drivers back in 5 minutes without touching a single personal document in `C:\Users\Vaughn`.
* **Real-World Help Desk Example:**
  * A Graphic Designer needs an updated NVIDIA/Intel GPU driver for Adobe Premiere. You create a Restore Point first; when the brand-new driver causes flickering on her external monitor, you run `rstrui.exe` and roll back to yesterday's working driver state.

---

### 4. Modifying a Virtual Machine (`VM`) or Server (`DC01`) → **Hypervisor Snapshot / Checkpoint**
* **Your Real Homelab Example (Already Happened & Coming Next!):**
  * Remember when you promoted **`DC01`** to **`homelab.local`** and ran Active Directory tickets `AD-01` through `AD-05`—and soon when we run a bulk PowerShell script to generate 50+ corporate users, OUs, and Group Policies (`GPOs`) on `DC01` (or test Kali Linux attacks against a lab VM on your second OptiPlex 3080 Micro)? When `DC01` is virtualized in Hyper-V or Proxmox, taking a **Checkpoint / Snapshot** before applying a brand-new `GPO` lets you revert the entire server back to 60 seconds earlier with one click if a Group Policy accidentally locks everyone out!
* **Real-World SysAdmin Example:**
  * Before upgrading an accounting server's SQL database or pushing a risky firewall/GPO change at 11:00 PM, a SysAdmin takes a VM snapshot. If the upgrade fails, they click **Revert Snapshot** and are back online in 30 seconds instead of rebuilding all night.

---

### 5. Major OS Upgrade, `chkdsk /f`, Partitioning, or Wipe → **User Data Backup + Full System Image + BitLocker Key**
* **Your Real Homelab Example (Happening Right Now!):**
  * Look at the **`chkdsk`** screenshot you just ran on `HOST-7440` (`NTFS (BitLocker Encrypted)` with an `$I30` index mismatch on `C:`), **plus** your plan to upgrade **`CLIENT-5420`** from Windows 10 Pro to Windows 11 Pro! Before running `chkdsk C: /f` on a reboot or upgrading `CLIENT-5420`'s OS, you verify your **48-digit BitLocker Recovery Key** is saved outside the laptop, back up `Documents` & `APlus-Portfolio` (`robocopy`), and capture a full system image—so even a sudden power outage mid-repair can never strand your data.
* **Real-World Help Desk Example:**
  * Replacing an employee's failing laptop or doing an in-place Windows 10 → 11 upgrade: you run **`USMT` (User State Migration Tool)** / backup to an external drive or network share, verify the BitLocker key in Active Directory, and only *then* run the OS upgrade or disk repair.

---

### 6. Bulk File Cleanup / Deletions → **Quarantine Staging + `SHA-256` Manifest**
* **Your Real Homelab Example (You Literally Just Did This Yesterday!):**
  * Yesterday on `HOST-7440`, instead of blindly deleting duplicate files, old downloads, `Linux-Lab`, and `Claude-Data`, you ran **`Audit-PortfolioDuplicates.ps1`** (`SHA-256` hashes) and moved everything into **`C:\Temp\CleanupQuarantine_*`**, **`IsoQuarantine_*`**, and **`FullRemainingQuarantine_*`** with a **`rollback_manifest.csv`** receipt—giving yourself a 48–72 hour safety buffer to verify nothing was missing before emptying the Recycle Bin!
* **Real-World SysAdmin Example:**
  * HR tells IT to clean up 500 GB of duplicate shared-drive folders on a company file server. Instead of permanently deleting them on Friday afternoon, you move them to a hidden `_Quarantine_Archive` folder for 7 days—so when Finance calls Monday morning saying *"Wait, we still needed Q3_Final_v2.xlsx!"*, you restore it in 10 seconds from your rollback manifest.