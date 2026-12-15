# Ticket Recovery Runbook (`C:\APlus-Portfolio`)

## 🎯 Found Paths

* **Recovered Earlier Folder:** `C:\Users\Vaughn\Documents\IT_Study\CompTIA_A_Plus_Portfolio\02_Ticketing_SOPs\`
  * `Ticket001_Battery_Diagnostic.md`
  * `Ticket002_USB_PCIe_Hardware_Audit.md`
  * `Ticket003_MDM_Policy_USB_Remediation.md`
  * `Ticket001_BatteryReport.PNG.png` & `Ticket001_battery-report.html`
* **Active Local GitHub Repo:** `C:\APlus-Portfolio`

---

## Step 1: Copy Tickets 001–003 & Assets Into `C:\APlus-Portfolio` ✅ Completed

```powershell
New-Item -ItemType Directory -Path "C:\APlus-Portfolio\assets", "C:\APlus-Portfolio\Scripts" -Force
Copy-Item "$HOME\Documents\IT_Study\CompTIA_A_Plus_Portfolio\02_Ticketing_SOPs\Ticket*.md" -Destination "C:\APlus-Portfolio\Tickets\"
Copy-Item "$HOME\Documents\IT_Study\CompTIA_A_Plus_Portfolio\02_Ticketing_SOPs\Ticket001_BatteryReport.PNG.png" -Destination "C:\APlus-Portfolio\assets\"
Copy-Item "$HOME\Documents\IT_Study\CompTIA_A_Plus_Portfolio\02_Ticketing_SOPs\Ticket001_battery-report.html" -Destination "C:\APlus-Portfolio\assets\"
```

---

## Step 2: Check `C:\APlus-Portfolio` for Remaining Tickets ✅ Completed

Confirmed `Tickets 001, 002, 003, and 006` are live; `Tickets 004, 005, and 008` are marked **Planned** in `Tickets\README.md`.

---

## Step 3: Commit & Push to GitHub ✅ Completed

Pushed via `Sync-Portfolio "Recover Tickets 001-003 and update README"` (`8850c17..a50a031 main -> main`).

---

## Step 4: 15-Second Root-Folder Cleanup (Do This Now)

Your last commit picked up a duplicate `README(1).md` plus three loose network diagnostic `.txt` files (`host-subnet.txt`, `lan-neighbors.txt`, `nic-speed.txt`) in the repo root. Run this block to replace `README.md` with the new version, move those diagnostics neatly into `assets\`, and push:

```powershell
Set-Location C:\APlus-Portfolio

# 1. Replace README.md with the newly downloaded README(1).md (removes the duplicate)
Move-Item -Path ".\README(1).md" -Destination ".\README.md" -Force

# 2. Move loose network diagnostic outputs into assets\
Move-Item -Path ".\host-subnet.txt", ".\lan-neighbors.txt", ".\nic-speed.txt" -Destination ".\assets\"

# 3. Push the cleanup live
Sync-Portfolio "Remove duplicate README(1).md and move network diagnostics to assets"
```