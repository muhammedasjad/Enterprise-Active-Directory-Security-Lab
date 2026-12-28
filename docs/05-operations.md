# 05 — IT operations exercises

These are fictional tickets. Each needs its own actual evidence and resolution. Do not mark complete until retested.

| Ticket | Request | Expected investigation and validation |
| --- | --- | --- |
| IT-001 | Onboard Oliver Davis to Finance | Create account, group, unique temporary password; verify Finance allowed and HR denied |
| IT-002 | HR employee forgot password | Verify fictional identity, reset with ADUC, require change on next logon |
| IT-003 | Employee account locked | Search-ADAccount -LockedOut; inspect 4740; unlock authorized test account; verify login |
| IT-004 | Noah transfers Sales to Finance | Move OU; update department; remove old group; add new group; refresh sessions; verify old access revoked |
| IT-005 | Liam resigns | Disable, remove business entitlements, move to Disabled Accounts, terminate sessions and test fresh authentication |
| IT-006 | Finance share gives Access Denied | Check DNS/SMB connectivity, token/group nesting, share ACL, NTFS ACL |
| IT-007 | Drive mapping absent | Check OU, GPO link/filter, gpresult, GroupPolicy Operational log, share availability |
| IT-008 | HR helpdesk password reset | Delegate reset only on HR OU to GG_Helpdesk; validate allowed HR reset and denied outside scope from RSAT workstation |
| IT-009 | PC01 cannot join domain | Validate DNS SRV, time, network, credentials and existing machine object |
| IT-010 | Former employee still has a session | Disable account; review existing SMB sessions and cached tickets; terminate affected test sessions; validate new login fails |

Use [ticket template](../templates/ticket.md). Offboarding script previews changes by default, does not remove privileged memberships or terminate sessions automatically, and must only be used on a synthetic employee.
