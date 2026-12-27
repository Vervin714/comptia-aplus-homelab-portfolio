# 🔐 BitLocker 48-Digit Recovery Key SOP (Helpdesk & Homelab Gold Standard)

> **Why This Matters (CompTIA A+ Core 2 & Helpdesk Reality):** A BIOS/UEFI update, TPM reset, motherboard replacement, `chkdsk /f` boot repair, or Windows feature upgrade can trigger the blue **BitLocker Recovery** screen. If you do not have the **48-digit numerical recovery password** stored *outside* that locked PC, the drive is cryptographically unrecoverable—even for Microsoft or Dell support.

---

## 1. How to Find Your 48-Digit Recovery Key Right Now (`HOST-7440` & `CLIENT-5420`)

### Method A — PowerShell (Fastest, Works in 3 Seconds)
Open **PowerShell as Administrator** and run:
```powershell
Get-BitLockerVolume -MountPoint "C:" | Select-Object -ExpandProperty KeyProtector
```
Look for the entry where `KeyProtectorType` is **`RecoveryPassword`**:
* **`KeyProtectorId`:** The 8-character/GUID identifier shown on the blue BitLocker lockout screen so you know *which* key matches the drive.
* **`RecoveryPassword`:** Your **48-digit recovery key** (8 groups of 6 digits).

### Method B — Classic Command Prompt (`manage-bde`)
Open **CMD as Administrator** and run:
```cmd
manage-bde -protectors -get C:
```
*(Great to know for CompTIA A+ Core 2—`manage-bde` is the exact CLI tool tested on the exam!)*

### Method C — Check Your Microsoft Account Online (Personal / Consumer Devices)
1. On your iPhone, iPad, or another PC, sign in to **`https://account.microsoft.com/devices/recoverykey`**.
2. Match the **Key ID** shown on the blue recovery screen to the **48-digit Recovery Key** listed under `HOST-7440` or `CLIENT-5420`.

---

## 2. Where to Back Up Your Key (Personal / Homelab Gold Standard)

Follow the **Rule of 2 Outside the Locked Machine** (never store your only copy on the `C:` drive it protects!):

1. **Primary Cloud Escrow:** Verify it is saved in your **Microsoft Account** (`account.microsoft.com/devices/recoverykey`) **AND** inside a dedicated secure note in your **Password Manager** (labeled with `Device Name`, `Volume C:`, `Key ID`, and `48-Digit Key`).
2. **Offline / Air-Gapped Backup:** Print a single physical copy (or save a `.txt` copy onto your encrypted offline recovery USB) and keep it in a **locked drawer / home safe** alongside your MFA recovery codes.
   * *CLI one-liner to export directly to a USB drive (`E:`):*
     ```cmd
     manage-bde -protectors -get C: > E:\HOST7440-BitLocker-RecoveryKey.txt
     ```
   * *(Remember to eject `E:` and never commit that `.txt` file into `C:\APlus-Portfolio\`!)*

---

## 3. Enterprise Helpdesk Gold Standard (How Corporate IT Manages BitLocker)

At a corporate Tier 1 / Tier 2 Helpdesk, technicians **never** leave recovery keys on local desktops or personal accounts. Industry standard enforces **Automated Central Escrow** via Group Policy (`GPO`) or `MDM`:

| Environment | Where the Helpdesk Looks Up Keys | How It Gets There (Gold Standard) |
| :--- | :--- | :--- |
| **On-Premises Active Directory (`AD DS`)** *(Like your `DC01` `homelab.local`!)* | **Active Directory Users and Computers (`ADUC`)** → Right-click Computer Object → **Properties** → **BitLocker Recovery** tab *(or `MBAM` / `MDOP` portal)* | Configured via **GPO** (`Computer Configuration → Administrative Templates → Windows Components → BitLocker Drive Encryption`):<br>• *Store BitLocker recovery information in Active Directory Domain Services* = **Enabled**<br>• *Require BitLocker backup to AD DS* = **Checked** (blocks encryption until AD confirms key receipt!) |
| **Microsoft Entra ID (`Azure AD`) & Intune** | **Microsoft Intune Admin Center** → **Devices** → **All devices** → select PC → **Recovery keys** *(or Entra ID → Devices)* | Enforced via **Intune Endpoint Security → Disk Encryption Policy** (automatically escrows the key to Entra ID silently during Autopilot enrollment). |
| **Hybrid / Enterprise Ticketing Workflow** | **Ticket Verification Protocol (Security Gate)** | Before reading a 48-digit key to a caller, Helpdesk verifies:<br>1. **Caller Identity** (MFA push / manager verification)<br>2. **Asset Tag / Hostname**<br>3. **First 8 characters of the `Recovery Key ID`** on their blue screen (ensures you give the right key when a PC has multiple historical keys). |

---

## 4. Quick Pre-`chkdsk /f` Verification Checklist for `HOST-7440`

Before running `chkdsk C: /f` and rebooting:
- [ ] Run `Get-BitLockerVolume -MountPoint "C:" | Select-Object -ExpandProperty KeyProtector` and confirm you have the **Key ID + 48-digit RecoveryPassword** saved on your phone/paper.
- [ ] Confirm `C:\APlus-Portfolio` is pushed (`Sync-Portfolio`).
- [ ] Run `chkdsk C: /f` → type `Y` → reboot cleanly.