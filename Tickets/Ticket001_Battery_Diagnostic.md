# Ticket #001: Hardware Diagnostic & OS Remediation — Dell Latitude 5420

## 1. Issue Reported
* **Device:** Dell Latitude 5420 (BIOS 1.47.1)
* **Symptoms:** Rapid battery drain during normal operation; legacy corporate domain policies blocking administrative command-line diagnostic tools.

## 2. Troubleshooting & Root Cause Analysis (CompTIA Methodology)
1. **OS Remediation (Bare-Metal Clean Install):** Booted via UEFI USB installation media (`F12` One-Time Boot Menu), wiped legacy corporate partitions to unallocated space (GPT), and deployed a clean local administrator environment.
2. **Power Diagnostic Execution:** Ran `powercfg /batteryreport` via elevated Command Prompt to inspect battery firmware telemetry.
3. **Findings:**
   * **Battery Model:** DELL 1K2CF14 (LiP)
   * **Original Design Capacity:** 63,004 mWh
   * **Current Full Charge Capacity:** 24,852 mWh
   * **Remaining Health:** **39.4%** (60.6% capacity degradation)

## 3. Resolution & Preventive Action
* **Recommendation:** Replace degraded battery pack (`DELL 1K2CF14` / 63Wh 4-cell) after performing a physical internal inspection for cell swelling.
* **Interim Workaround:** Device cleared for stationary lab/docked AC operation while awaiting replacement battery.
