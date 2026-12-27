[CmdletBinding(SupportsShouldProcess = $true)]
param([string]$AuditRoot = 'C:\Temp', [string]$PreferredRoot = 'C:\APlus-Portfolio', [switch]$DryRun)
$ErrorActionPreference = 'Stop'
$LatestAudit = Get-ChildItem -Path $AuditRoot -Directory -Filter 'CleanupAudit_*' | Sort-Object Name -Descending | Where-Object { (Test-Path (Join-Path $_.FullName 'duplicates_review.csv')) -and ((Get-Item (Join-Path $_.FullName 'duplicates_review.csv')).Length -gt 0) } | Select-Object -First 1
if (-not $LatestAudit) { throw "No non-empty duplicates_review.csv found under $AuditRoot." }
$Rows = Import-Csv -LiteralPath (Join-Path $LatestAudit.FullName 'duplicates_review.csv')
$Stamp = Get-Date -Format 'yyyyMMdd_HHmmss'
$QuarantineDir = Join-Path $AuditRoot "CleanupQuarantine_$Stamp"
$RollbackCsv = Join-Path $QuarantineDir 'rollback_manifest.csv'
if (-not $DryRun) { New-Item -ItemType Directory -Force -Path $QuarantineDir | Out-Null }
$Rollback = [System.Collections.Generic.List[psobject]]::new()
$Moved = 0; $Missing = 0
foreach ($grp in ($Rows | Group-Object -Property Hash)) {
  $items = foreach ($r in $grp.Group) {
    if (Test-Path -LiteralPath $r.Path) { $it = Get-Item -LiteralPath $r.Path; [pscustomobject]@{ Hash=$r.Hash; FullName=$it.FullName; LastWriteTime=$it.LastWriteTime; Length=$it.Length; IsPref=$it.FullName.StartsWith($PreferredRoot,[System.StringComparison]::OrdinalIgnoreCase) } }
    else { $Missing++ }
  }
  if (@($items).Count -le 1) { continue }
  $ordered = $items | Sort-Object @{E={-not $_.IsPref}}, LastWriteTime, FullName
  $keeper = $ordered[0]; $extras = $ordered | Select-Object -Skip 1
  foreach ($dup in $extras) {
    $drv = ([System.IO.Path]::GetPathRoot($dup.FullName)).TrimEnd('\',':')
    $rel = $dup.FullName.Substring(3) -replace '^[\\/]+',''
    $dest = Join-Path (Join-Path $QuarantineDir $drv) $rel
    $Rollback.Add([pscustomobject]@{ Hash=$dup.Hash; KeeperPath=$keeper.FullName; OriginalPath=$dup.FullName; QuarantineTo=$dest; SizeBytes=$dup.Length; Action=(if($DryRun){'DryRun'}else{'Quarantined'}) })
    if ($DryRun) { Write-Host "[DRY-RUN] Keep: $($keeper.FullName) | Move: $($dup.FullName)" -ForegroundColor Cyan }
    else { New-Item -ItemType Directory -Force -Path (Split-Path $dest -Parent) | Out-Null; Move-Item -LiteralPath $dup.FullName -Destination $dest -Force; $Moved++ }
  }
}
if (-not $DryRun -and $Rollback.Count -gt 0) { $Rollback | Export-Csv -Path $RollbackCsv -NoTypeInformation }
"QuarantineDir: $QuarantineDir | Moved: $Moved | Missing: $Missing | Rollback: $RollbackCsv"
