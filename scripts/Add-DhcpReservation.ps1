<#
.SYNOPSIS
  Adds a DHCP reservation (fixed address for a known MAC), e.g. for a printer.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
  [Parameter(Mandatory)][string]$ScopeId,
  [Parameter(Mandatory)][string]$IPAddress,
  [Parameter(Mandatory)][string]$ClientId,   # MAC, e.g. 08-00-27-AA-BB-CC
  [string]$Name = 'reserved-device'
)
$ErrorActionPreference = 'Stop'
if ($PSCmdlet.ShouldProcess("$IPAddress ($ClientId)", 'Add DHCP reservation')) {
  Add-DhcpServerv4Reservation -ScopeId $ScopeId -IPAddress $IPAddress -ClientId $ClientId -Name $Name
}
