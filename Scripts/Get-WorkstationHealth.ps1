

<#
.SYNOPSIS
    Tier 1 Helpdesk Workstation Health & Network Triage Script.
.DESCRIPTION
    Collects OS uptime, BIOS/serial asset info, local disk space, active IP/DNS config,
    external connectivity latency, critical Windows service states, and recent System errors.
.NOTES
    Author: Vaughn Ervin
    Tested On: Windows 11 Pro (PowerShell 5.1)
#>

Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "   WORKSTATION HEALTH & TRIAGE REPORT: $env:COMPUTERNAME" -ForegroundColor Cyan
Write-Host "   Timestamp: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan

# 1. OS, Uptime & Hardware Asset Info
Write-Host "`n[1] SYSTEM & ASSET INFO" -ForegroundColor Yellow
$os   = Get-CimInstance Win32_OperatingSystem
$bios = Get-CimInstance Win32_BIOS
$uptime = (Get-Date) - $os.LastBootUpTime

[PSCustomObject]@{
    ComputerName = $env:COMPUTERNAME
    OS           = $os.Caption
    Build        = $os.BuildNumber
    SerialNumber = $bios.SerialNumber
    LastBoot     = $os.LastBootUpTime
    UptimeDays   = [math]::Round($uptime.TotalDays, 2)
} | Format-List

# 2. Local Disk Space Health
Write-Host "[2] LOCAL DISK SPACE" -ForegroundColor Yellow
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | Select-Object `
    DeviceID,
    VolumeName,
    @{Name="Size(GB)"; Expression={[math]::Round($_.Size / 1GB, 2)}},
    @{Name="Free(GB)"; Expression={[math]::Round($_.FreeSpace / 1GB, 2)}},
    @{Name="Free(%)";  Expression={[math]::Round(($_.FreeSpace / $_.Size) * 100, 1)}} |
    Format-Table -AutoSize

# 3. Active Network Configuration & Connectivity
Write-Host "[3] NETWORK CONFIGURATION" -ForegroundColor Yellow
Get-NetIPConfiguration | Where-Object { $_.IPv4DefaultGateway -ne $null } | Select-Object `
    InterfaceAlias,
    @{Name="IPv4Address"; Expression={$_.IPv4Address.IPAddress}},
    @{Name="Gateway";     Expression={$_.IPv4DefaultGateway.NextHop}},
    @{Name="DNSServers";  Expression={$_.DNSServer.ServerAddresses -join ", "}} |
    Format-Table -AutoSize

Write-Host "[4] EXTERNAL CONNECTIVITY CHECK (8.8.8.8)" -ForegroundColor Yellow
$netTest = Test-NetConnection -ComputerName 8.8.8.8 -WarningAction SilentlyContinue
[PSCustomObject]@{
    Target        = $netTest.ComputerName
    PingSucceeded = $netTest.PingSucceeded
    LatencyMs     = $netTest.PingReplyDetails.RoundtripTime
} | Format-Table -AutoSize

# 5. Critical Helpdesk Services
Write-Host "[5] CRITICAL WINDOWS SERVICES" -ForegroundColor Yellow
Get-Service -Name Spooler, Dnscache, wuauserv -ErrorAction SilentlyContinue |
    Select-Object Name, DisplayName, Status, StartType |
    Format-Table -AutoSize

# 6. Recent System Log Errors (Critical = 1, Error = 2)
Write-Host "[6] LAST 5 SYSTEM LOG ERRORS" -ForegroundColor Yellow
$errors = Get-WinEvent -FilterHashtable @{LogName='System'; Level=1,2} -MaxEvents 5 -ErrorAction SilentlyContinue
if ($errors) {
    $errors | Select-Object TimeCreated, Id, ProviderName, @{Name="Message"; Expression={($_.Message -split "`n")[0]}} |
        Format-Table -Wrap -AutoSize
} else {
    Write-Host "No Critical or Error events found in the System log." -ForegroundColor Green
}