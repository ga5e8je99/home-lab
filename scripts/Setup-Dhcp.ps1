<#
.SYNOPSIS
  Installs the DHCP Server role on DC01 and creates the lab scope.
.NOTES
  Run in an elevated PowerShell on the domain controller. Addresses are EXAMPLES:
  change the parameters to match your own VirtualBox network. Supports -WhatIf.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
  [string]$ScopeName    = 'LabLAN',
  [string]$ScopeId      = '192.168.10.0',
  [string]$StartRange   = '192.168.10.100',
  [string]$EndRange     = '192.168.10.200',
  [string]$SubnetMask   = '255.255.255.0',
  [string]$Router       = '192.168.10.1',
  [string]$DnsServer    = '192.168.10.10',
  [string]$DnsDomain    = 'lab.local',
  [string]$ServerName   = $env:COMPUTERNAME
)
$ErrorActionPreference = 'Stop'

if ($PSCmdlet.ShouldProcess($ServerName, 'Install DHCP role')) {
  Install-WindowsFeature -Name DHCP -IncludeManagementTools | Out-Null
}
if ($PSCmdlet.ShouldProcess($ServerName, 'Authorize DHCP server in Active Directory')) {
  $ip = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -eq $DnsServer } | Select-Object -First 1).IPAddress
  if (-not $ip) { $ip = $DnsServer }
  Add-DhcpServerInDC -DnsName "$ServerName.$DnsDomain" -IPAddress $ip
}
if ($PSCmdlet.ShouldProcess($ScopeId, 'Create scope and options')) {
  if (-not (Get-DhcpServerv4Scope -ScopeId $ScopeId -ErrorAction SilentlyContinue)) {
    Add-DhcpServerv4Scope -Name $ScopeName -StartRange $StartRange -EndRange $EndRange `
      -SubnetMask $SubnetMask -State Active -LeaseDuration (New-TimeSpan -Days 1)
  }
  Set-DhcpServerv4OptionValue -ScopeId $ScopeId -Router $Router -DnsServer $DnsServer -DnsDomain $DnsDomain
}
# Stop the post-install "configuration required" flag in Server Manager.
if ($PSCmdlet.ShouldProcess($ServerName, 'Mark DHCP post-install configuration complete')) {
  Set-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\ServerManager\Roles\12' -Name ConfigurationState -Value 2 -ErrorAction SilentlyContinue
}
Get-DhcpServerv4Scope -ScopeId $ScopeId -ErrorAction SilentlyContinue
