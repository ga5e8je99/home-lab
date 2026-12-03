# Windows Server Home Lab

## Overview

This project demonstrates a complete Windows Server Home Lab built using Oracle VirtualBox to simulate a real enterprise environment.

The lab focuses on Windows Server administration, Active Directory, networking, Group Policy, DNS configuration, file sharing, and troubleshooting.

---

## Technologies

- Windows Server 2019
- Windows 10 Pro
- Oracle VirtualBox
- Active Directory Domain Services (AD DS)
- DNS
- Group Policy
- File Sharing
- Windows Networking

---

## Lab Environment

| Machine | Role |
|---------|------|
| DC01 | Domain Controller |
| PC01 | Windows Client |
| Domain | lab.local |

---

## Features

- Active Directory Installation
- Domain Controller Configuration
- Domain Creation (lab.local)
- Organizational Units (IT, HR, Sales, Users)
- User and Group Management
- Windows Client Domain Join
- DNS Configuration
- Shared Folder Configuration
- Group Policy Management
- Desktop Wallpaper Deployment
- Active Directory Health Verification
- Enterprise Troubleshooting

---

## Project Structure

```
home-lab/
├── README.md
├── scripts/   (DHCP, file server, backup PowerShell)
├── docs/      (DHCP, file server, backup notes)
├── Windows_Server_Home_Lab_Documentation .pdf
└── home-lab-screenshot/
    ├── 01 Environment.png
    ├── 02 DC01 Adapter1.png
    ├── ...
    └── 18 gpresult.png
```

The full write-up is in `Windows_Server_Home_Lab_Documentation .pdf`. The `home-lab-screenshot` folder holds 18 numbered screenshots that follow the build from VM setup to Group Policy verification.

---

## Commands Used

```powershell
ipconfig /all

ping lab.local

nslookup lab.local

gpupdate /force

gpresult /r

dcdiag
```

---

## Troubleshooting

The project includes detailed documentation covering:

- Windows Client Domain Join Issues
- DNS Configuration Problems
- IPv4 Configuration
- Internet Connection Sharing (ICS)
- Shared Folder Access
- Group Policy Wallpaper Issues
- Active Directory Diagnostics
- Enterprise Troubleshooting Process

---

## Skills Demonstrated

- Windows Server Administration
- Active Directory
- DNS
- Networking
- Group Policy
- File Sharing
- Windows Client Management
- Troubleshooting
- Virtualization
- Enterprise IT Support

---

## Part 2: DHCP, File Server and Backup (scripts and docs)

| Topic | Script | Doc |
|-------|--------|-----|
| DHCP role, scope, options, reservations | `scripts/Setup-Dhcp.ps1`, `scripts/Add-DhcpReservation.ps1` | `docs/DHCP.md` |
| Department shares with NTFS + SMB permissions by AD group | `scripts/Setup-FileServer.ps1` | `docs/FILE-SERVER.md` |
| Share backup (robocopy), Windows Server Backup, scheduling | `scripts/Backup-Shares.ps1` | `docs/BACKUP.md` |

**What was checked:** all four scripts parse without errors and pass PSScriptAnalyzer (PowerShell 7 on Linux). All support `-WhatIf`.

**What was NOT checked:** the scripts have not been run on a Windows Server in this lab yet. The DHCP, SMB and ACL cmdlets only exist on Windows, so they could not be executed in the environment used to write them. IP addresses are examples, adjust them to your lab. There are no screenshots for this part yet.

---

## Future Improvements

- Advanced DNS
- Advanced Group Policy
- WSUS
- WDS
- Monitoring
- Security Hardening
- Second Domain Controller
- Linux Integration
- pfSense Firewall
- Microsoft Entra ID (Azure AD)

---

## Author

**Gamal Ahmed**

IT Support | System Administrator | Windows Server
