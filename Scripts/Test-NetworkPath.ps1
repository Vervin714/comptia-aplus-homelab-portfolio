<#
.SYNOPSIS
    Tier 1/2 Network Path & TCP Port Diagnostic Script.
.DESCRIPTION
    Tests local Default Gateway reachability, external ICMP connectivity (8.8.8.8),
    DNS resolution, and a configurable list of TCP ports against any target host.
.EXAMPLE
    .\Scripts\Test-NetworkPath.ps1
.EXAMPLE
    .\Scripts\Test-NetworkPath.ps1 -TargetHost 192.168.0.10 -Ports 53, 389, 445, 3389
.NOTES
    Author: Vaughn Ervin
    Tested On: Windows 11 Pro (PowerShell 5.1)
#>

param(
    [string]$TargetHost = "google.com",
    [int[]]$Ports = @(80, 443)
)

# Common CompTIA A+ & Windows Server Port Lookup Table
$portNames = @{
    22   = "SSH"
    53   = "DNS"
    80   = "HTTP"
    389  = "LDAP"
    443  = "HTTPS"
    445  = "SMB"
    636  = "LDAPS"
    3389 = "RDP"
}

Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "   NETWORK PATH DIAGNOSTIC -> $TargetHost" -ForegroundColor Cyan
Write-Host "   Timestamp: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan

# 1. Default Gateway Check (LAN Health)
Write-Host "`n[1/4] Checking Default Gateway..." -ForegroundColor Yellow
$gateway = (Get-NetRoute -DestinationPrefix "0.0.0.0/0" -ErrorAction SilentlyContinue |
    Sort-Object RouteMetric | Select-Object -First 1).NextHop

if ($gateway -and (Test-Connection -ComputerName $gateway -Count 1 -Quiet)) {
    Write-Host "      PASS: Gateway ($gateway) is reachable." -ForegroundColor Green
}
else {
    Write-Host "      FAIL: Gateway ($gateway) is unreachable. Check cabling/Wi-Fi/DHCP." -ForegroundColor Red
}

# 2. External Connectivity Check (WAN Health)
Write-Host "`n[2/4] Checking External Connectivity (8.8.8.8)..." -ForegroundColor Yellow
if (Test-Connection -ComputerName 8.8.8.8 -Count 1 -Quiet) {
    Write-Host "      PASS: External IP (8.8.8.8) responded." -ForegroundColor Green
}
else {
    Write-Host "      FAIL: Cannot reach 8.8.8.8. ISP or router uplink issue." -ForegroundColor Red
}

# 3. DNS Resolution Check
Write-Host "`n[3/4] Checking DNS Name Resolution..." -ForegroundColor Yellow
$dnsTarget = if ($TargetHost -match '^\d+\.\d+\.\d+\.\d+$') { "google.com" } else { $TargetHost }

try {
    $dns = Resolve-DnsName -Name $dnsTarget -Type A -ErrorAction Stop |
        Where-Object { $_.QueryType -eq 'A' } | Select-Object -First 1
    Write-Host "      PASS: $dnsTarget resolved to $($dns.IPAddress)" -ForegroundColor Green
}
catch {
    Write-Host "      FAIL: DNS lookup failed for $dnsTarget." -ForegroundColor Red
}

# 4. TCP Port Loop Check
Write-Host "`n[4/4] Testing TCP Ports on $TargetHost..." -ForegroundColor Yellow
foreach ($port in $Ports) {
    $label = if ($portNames.ContainsKey($port)) { $portNames[$port] } else { "Custom" }
    $check = Test-NetConnection -ComputerName $TargetHost -Port $port -WarningAction SilentlyContinue

    if ($check.TcpTestSucceeded) {
        Write-Host "      [OPEN]   Port $port ($label)" -ForegroundColor Green
    }
    else {
        Write-Host "      [CLOSED] Port $port ($label)" -ForegroundColor Red
    }
}

Write-Host "`nDiagnostic complete." -ForegroundColor Cyan
