<#
.SYNOPSIS
  Creates department shares (IT, HR, Sales) with NTFS + SMB permissions based on AD groups.
.NOTES
  Run on the file server. Assumes AD security groups GG_IT, GG_HR, GG_Sales exist
  (create them or change -Departments). Pattern: AGDLP-style, groups get access, never users.
  Supports -WhatIf.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
  [string]$Root = 'D:\Shares',
  [string]$Domain = 'LAB',
  [hashtable]$Departments = @{ IT = 'GG_IT'; HR = 'GG_HR'; Sales = 'GG_Sales' }
)
$ErrorActionPreference = 'Stop'
foreach ($dept in $Departments.Keys) {
  $path  = Join-Path $Root $dept
  $group = "$Domain\$($Departments[$dept])"
  if ($PSCmdlet.ShouldProcess($path, "Create share '$dept' for $group")) {
    New-Item -ItemType Directory -Path $path -Force | Out-Null

    # NTFS: remove inherited access, then grant only the department group and admins.
    $acl = Get-Acl $path
    $acl.SetAccessRuleProtection($true, $false)
    foreach ($id in @('BUILTIN\Administrators', 'NT AUTHORITY\SYSTEM')) {
      $acl.AddAccessRule((New-Object Security.AccessControl.FileSystemAccessRule($id, 'FullControl', 'ContainerInherit,ObjectInherit', 'None', 'Allow')))
    }
    $acl.AddAccessRule((New-Object Security.AccessControl.FileSystemAccessRule($group, 'Modify', 'ContainerInherit,ObjectInherit', 'None', 'Allow')))
    Set-Acl -Path $path -AclObject $acl

    # SMB: share-level access is open to authenticated users, NTFS does the real restriction.
    if (-not (Get-SmbShare -Name $dept -ErrorAction SilentlyContinue)) {
      New-SmbShare -Name $dept -Path $path -FullAccess 'BUILTIN\Administrators' -ChangeAccess $group -FolderEnumerationMode AccessBased | Out-Null
    }
  }
}
