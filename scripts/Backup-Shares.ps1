<#
.SYNOPSIS
  Mirrors the shares to a backup location with robocopy and keeps a dated log.
  Deletes log files older than -KeepDays.
.NOTES
  Schedule it with Register-ScheduledTask (see docs/BACKUP.md). Supports -WhatIf.
  Note: /MIR deletes files in the destination that no longer exist in the source.
  That makes it a sync, not a version history. Use Windows Server Backup for restore points.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
  [string]$Source = 'D:\Shares',
  [Parameter(Mandatory)][string]$Destination,   # e.g. E:\Backup\Shares or \\nas\backup\Shares
  [string]$LogDir = 'C:\BackupLogs',
  [int]$KeepDays = 30
)
$ErrorActionPreference = 'Stop'
if (-not (Test-Path $Source)) { throw "Source not found: $Source" }
if ($PSCmdlet.ShouldProcess("$Source -> $Destination", 'robocopy /MIR')) {
  New-Item -ItemType Directory -Path $LogDir -Force | Out-Null
  $log = Join-Path $LogDir ("shares-{0:yyyyMMdd-HHmmss}.log" -f (Get-Date))
  robocopy $Source $Destination /MIR /COPYALL /R:2 /W:5 /NP /LOG:$log
  $code = $LASTEXITCODE
  # robocopy exit codes 0-7 are success variants, 8 and above are failures.
  if ($code -ge 8) { throw "robocopy failed with exit code $code. See $log" }
  Get-ChildItem $LogDir -Filter 'shares-*.log' | Where-Object LastWriteTime -lt (Get-Date).AddDays(-$KeepDays) | Remove-Item
  Write-Output "Backup finished (robocopy code $code). Log: $log"
}
