# File server and shares

`scripts/Setup-FileServer.ps1` builds `D:\Shares\<Dept>` for IT, HR and Sales.

- Access is by AD group, never by user.
- NTFS inheritance is removed. Only Administrators, SYSTEM and the department group (Modify) have access.
- SMB share uses access-based enumeration, so users only see the folders they may open.
- Test from a client as a user from each department: they can open their folder and get "Access denied" on the others.
- Map drives with Group Policy Preferences (User Configuration > Preferences > Drive Maps).
