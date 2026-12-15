# Ticket #003: Orphaned Corporate MDM Policy & Cached Identity Remediation

**Date:** December 1, 2026  
**Asset:** Dell Latitude 7440 (32 GB RAM, Windows 11 Pro)  
**Technician:** Vaughn Ervin  
**Status:** Resolved & Verified  

## 1. Issue / Objective
Removable USB flash drive (`Ventoy D:`) was blocked as read-only with a Windows Security alert (*"Your organization's policy Hillpointe: USB storage is read-only"*), and a stale corporate Microsoft 365 account (`vervin@hillpointe.com`) persisted in Microsoft Teams after disconnecting the work account in Windows Settings.

## 2. Root Cause Analysis
* **Orphaned MDM Registry Tattoo:** Previous BYOD sign-in to corporate Microsoft 365 enrolled the workstation in lightweight Mobile Device Management (Intune), writing removable-storage write-deny policies to `HKLM\SOFTWARE\Microsoft\PolicyManager` that persisted after account unenrollment.
* **Stale WAM / OneAuth Token Cache:** Windows Web Account Manager (`Microsoft.AAD.BrokerPlugin`) and Microsoft Teams `LocalCache` retained cached session tokens despite UI sign-out.

## 3. Remediation Commands Executed (PowerShell Admin)
```powershell
# 1. Verify device ownership and Entra ID / Active Directory join state
dsregcmd /status | findstr /I "AzureAdJoined DomainJoined TenantName"

# 2. Purge orphaned Intune PolicyManager & RemovableStorageDevices registry keys
Remove-Item -Path "HKLM:\SOFTWARE\Microsoft\PolicyManager\current\device\DeviceControl" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "HKLM:\SOFTWARE\Microsoft\PolicyManager\current\device\Storage" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "HKLM:\SOFTWARE\Microsoft\PolicyManager\providers\*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\RemovableStorageDevices" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender\Policy Manager" -Recurse -Force -ErrorAction SilentlyContinue

# 3. Force Group Policy refresh
gpupdate /force

# 4. Terminate Teams and clear local OneAuth & Windows Token Broker caches
Stop-Process -Name "ms-teams" -Force -ErrorAction SilentlyContinue
Remove-Item -Path "\$env:LOCALAPPDATA\Packages\MSTeams_8wekyb3d8bbwe\LocalCache\Microsoft\MSTeams\*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "\$env:LOCALAPPDATA\Packages\Microsoft.AAD.BrokerPlugin_cw5n1h2txyewy\AC\TokenBroker\Accounts\*" -Recurse -Force -ErrorAction SilentlyContinue
```

## 4. Verification & Outcome
* Confirmed personal device ownership (`AzureAdJoined: NO`, `DomainJoined: NO`).
* Rebooted endpoint and verified complete removal of the corporate USB write-block policy and stale Teams login prompt.
* Verified full USB write throughput by transferring Windows 11 Pro and Windows Server 2022 ISOs onto `Ventoy (D:)` with zero errors.
