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
Home-Lab/
│
├── README.md
├── Documentation/
│   └── Home-Lab-Documentation.pdf
│
├── Screenshots/
│   ├── 01-Home-Lab-Virtual-Machines.png
│   ├── 02-DC01-Network-Adapter-Settings.png
│   ├── 03-PC01-Network-Adapter-Settings.png
│   ├── 04-Active-Directory-Installation.png
│   ├── 05-Domain-Configuration.png
│   ├── 06-Domain-Join.png
│   ├── 07-Group-Policy.png
│   ├── 08-DCDIAG-Health-Check.png
│   ├── 09-Client-Desktop-Wallpaper.png
│   └── 10-Shared-Folder-Access.png
│
└── Future-Roadmap.pdf
```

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

## Future Improvements

- DHCP Server
- Advanced DNS
- Organizational Units (OUs)
- Advanced Group Policy
- NTFS Permissions
- PowerShell Automation
- Windows Server Backup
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
