# Ticket #002: Pre-Deployment Hardware, USB/Thunderbolt & PCIe Bus Audit

**Date:** December 1, 2026  
**Asset:** Dell Latitude 5420 (Windows 10 Pro -> Staged for Windows 11 Pro & AD Domain Join)  
**Technician:** Vaughn Ervin  
**Status:** Resolved & Verified  

## 1. Issue / Objective
Perform a pre-deployment hardware, firmware security, and peripheral bus baseline audit on a freshly imaged Dell Latitude 5420 prior to Active Directory domain join and workstation issuance.

## 2. Diagnostic Commands Executed (PowerShell Admin)
```powershell
# Verify OS edition, build, architecture, and UEFI Secure Boot status
systeminfo | findstr /B /C:"OS Name" /C:"OS Version" /C:"System Type"
Confirm-SecureBootUEFI

# Audit active USB host controllers, hubs, UVC webcam, and smart card/SD readers
Get-PnpDevice -Class USB, Camera, SmartCardReader -Status OK | Format-Table Class, FriendlyName, InstanceId -AutoSize

# Inspect internal PCIe root ports, Thunderbolt 4 controller, NVMe, and NIC buses
Get-PnpDevice -PresentOnly | Where-Object { \$_.InstanceId -like "PCI\*" } | Format-Table Class, FriendlyName -AutoSize

# Check Windows USB Selective Suspend power-management configuration
powercfg /query SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3
```

## 3. Findings & Verification
* **OS & Firmware:** Confirmed 64-bit OS architecture and UEFI with Secure Boot enabled (`True`), satisfying Windows 11 Pro and enterprise BitLocker/domain-join prerequisites.
* **Bus & Peripheral Enumeration:** Verified healthy xHCI USB 3.x host controllers, Thunderbolt 4 controller, integrated webcam, and PCIe lanes with zero driver errors (`!` or unknown devices) in Device Manager (`devmgmt.msc`).
* **Physical Port Testing:** Tested all physical USB-A and USB-C/Thunderbolt 4 ports with external storage media; confirmed clean device enumeration and stable power delivery.

## 4. Next Steps
* Execute in-place upgrade from Windows 10 Pro to Windows 11 Pro via Ventoy multi-boot media.
* Join workstation to `DC01-WinServer` Active Directory domain once domain controller VM is provisioned.
