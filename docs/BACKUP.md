# Backup

Two layers:
1. **File copy** with `scripts/Backup-Shares.ps1` (robocopy mirror + logs). Fast, but a mirror: a deleted file is deleted in the backup on the next run.
2. **Restore points** with Windows Server Backup (needs a separate disk or share):
   ```powershell
   Install-WindowsFeature Windows-Server-Backup
   wbadmin start backup -backupTarget:E: -include:D: -allCritical -quiet
   ```
   `-allCritical` includes what is needed for a bare-metal restore of the DC. Also take a System State backup of the domain controller: `wbadmin start systemstatebackup -backupTarget:E:`.

Schedule the copy daily at 02:00:
```powershell
$a = New-ScheduledTaskAction -Execute 'pwsh.exe' -Argument '-NoProfile -File C:\Scripts\Backup-Shares.ps1 -Destination E:\Backup\Shares'
$t = New-ScheduledTaskTrigger -Daily -At 2am
Register-ScheduledTask -TaskName 'Backup-Shares' -Action $a -Trigger $t -User 'SYSTEM' -RunLevel Highest
```
Restore test: a backup is not proven until you restore a file from it. Do that monthly and write down the date.
