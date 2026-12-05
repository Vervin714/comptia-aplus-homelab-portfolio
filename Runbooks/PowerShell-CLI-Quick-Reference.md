# ⚡ PowerShell & Git CLI Quick-Reference Runbook

## 1. File & Directory Management
* **List files recursively with sizes:**
  `Get-ChildItem -Path C:\APlus-Portfolio -Recurse -File | Select-Object FullName, Length, LastWriteTime`
* **Create directory safely:**
  `New-Item -ItemType Directory -Path C:\APlus-Portfolio\NewFolder -Force`
* **Write UTF-8 Markdown cleanly (prevents emoji/bullet corruption):**
  `Set-Content -Path .\file.md -Value $content -Encoding UTF8`

## 2. System & Hardware Diagnostics
* **Generate Windows Battery Health Report:**
  `powercfg /batteryreport /output C:\APlus-Portfolio\assets\battery-report.html`
* **Inspect OS Version & Build Number:**
  `Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, OsBuildNumber`
* **Query Active GPU, Resolution & Refresh Rate:**
  `Get-CimInstance -ClassName Win32_VideoController | Select-Object Name, CurrentHorizontalResolution, CurrentVerticalResolution, CurrentRefreshRate, DriverVersion`

## 3. Network & DNS Triage
* **View IPv4 Address, Subnet Mask & Default Gateway:**
  `ipconfig /all`
* **Flush Local DNS Resolver Cache:**
  `ipconfig /flushdns`
* **Test Latency & Packet Loss:**
  `ping -n 10 8.8.8.8`

## 4. Git Portfolio Sync Workflow
* **Stage, commit, and push updates to GitHub:**
  `git -C C:\APlus-Portfolio add -A; git -C C:\APlus-Portfolio commit -m "Update portfolio documentation"; git -C C:\APlus-Portfolio push`
