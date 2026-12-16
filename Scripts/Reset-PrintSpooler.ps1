<#
.SYNOPSIS
    Tier 1 Helpdesk Print Spooler Reset & Queue Cleanup Script.
.DESCRIPTION
    Safely stops the Windows Print Spooler service, clears any stuck spool files
    from C:\Windows\System32\spool\PRINTERS, restarts the service, and verifies status.
.NOTES
    Author: Vaughn Ervin
    Requires: Administrator Privileges
    Tested On: Windows 11 Pro (PowerShell 5.1)
#>

#Requires -RunAsAdministrator

$spoolPath = "$env:SystemRoot\System32\spool\PRINTERS"

Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "   PRINT SPOOLER RECOVERY: $env:COMPUTERNAME" -ForegroundColor Cyan
Write-Host "   Timestamp: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan

try {
    # 1. Stop the Print Spooler service
    Write-Host "`n[1/4] Stopping Print Spooler service..." -ForegroundColor Yellow
    Stop-Service -Name Spooler -Force -ErrorAction Stop
    Write-Host "      Spooler stopped successfully." -ForegroundColor Green

    # 2. Check for and remove stuck print jobs
    Write-Host "`n[2/4] Checking print queue folder ($spoolPath)..." -ForegroundColor Yellow
    $stuckJobs = Get-ChildItem -Path $spoolPath -File -ErrorAction Stop

    if ($stuckJobs.Count -gt 0) {
        Write-Host "      Found $($stuckJobs.Count) stuck job file(s). Clearing queue..." -ForegroundColor Yellow
        $stuckJobs | Remove-Item -Force -ErrorAction Stop
        Write-Host "      Queue cleared." -ForegroundColor Green
    }
    else {
        Write-Host "      Queue is already clean (0 stuck files)." -ForegroundColor Green
    }

    # 3. Restart the Print Spooler service
    Write-Host "`n[3/4] Starting Print Spooler service..." -ForegroundColor Yellow
    Start-Service -Name Spooler -ErrorAction Stop

    # 4. Verify final service state
    Write-Host "`n[4/4] Verifying service health..." -ForegroundColor Yellow
    $service = Get-Service -Name Spooler -ErrorAction Stop
    $service | Select-Object Name, DisplayName, Status, StartType | Format-Table -AutoSize

    if ($service.Status -eq 'Running') {
        Write-Host "SUCCESS: Print Spooler reset complete and running normally." -ForegroundColor Green
    }
    else {
        Write-Host "WARNING: Print Spooler is currently $($service.Status)." -ForegroundColor Red
    }
}
catch {
    Write-Host "`nERROR: Print Spooler recovery failed." -ForegroundColor Red
    Write-Host "Details: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Escalation Note: Check Event Viewer (PrintService log) or verify admin rights." -ForegroundColor Yellow
}