# DHCP on DC01

1. Run `scripts/Setup-Dhcp.ps1` (try `-WhatIf` first). It installs the role, authorizes the server in AD, creates the scope and sets router/DNS/domain options.
2. Reservations: `scripts/Add-DhcpReservation.ps1`.
3. Turn off ICS / VirtualBox DHCP on the lab network so two DHCP servers do not answer.
4. Check on the client: `ipconfig /release`, `ipconfig /renew`, `ipconfig /all` (look for the lease and the DHCP server address).
5. Check on the server: `Get-DhcpServerv4Lease -ScopeId 192.168.10.0`.

Troubleshooting: client gets 169.254.x.x = no DHCP reply (scope inactive, server not authorized, wrong VirtualBox network mode). Client gets a wrong range = a second DHCP server is on the network.

The addresses in the script are examples. Use the ones from your lab (see the adapter screenshots).
