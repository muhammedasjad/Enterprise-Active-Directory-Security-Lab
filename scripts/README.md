# PowerShell scripts

Run with Windows PowerShell 5.1, Active Directory RSAT/AD DS module and appropriate authorized permissions on nexus.test. Scripts contain no secrets. Review before execution. Scripts are not yet runtime-tested against Windows; the repository validation checks only static data and references.

1. `01-New-LabStructure.ps1` — creates missing OUs and groups; `-WhatIf` previews intended operations (parent paths won't exist until actual creation). Run after domain promotion.
2. `02-New-LabUsers.ps1` — imports the 40 synthetic employees; `-WhatIf` previews without asking for passwords. Supply unique temporary passwords interactively when executing. Existing users are skipped and not reconciled automatically.
3. `03-Export-ADAudit.ps1` — reads identity state and exports reports locally to `C:\LabReports`. Includes privileged group membership, password flags, inactivity candidates and default password policy. Raw output is private.
4. `04-Offboard-LabUser.ps1 -Username liam.scott` — previews by default; add `-Apply` and confirm the offboarding operation to disable, remove direct departmental memberships and move the user. Review any other entitlements and terminate sessions manually. Only targets a synthetic employee in the Users subtree.
5. `05-Export-SecurityEvents.ps1` — reads selected local events; run on the DC or affected member computer with Security-log access. Output is private; do not upload raw data.

Example from the repository root:

```powershell
.\scripts\01-New-LabStructure.ps1 -WhatIf
.\scripts\01-New-LabStructure.ps1
.\scripts\02-New-LabUsers.ps1 -WhatIf
.\scripts\02-New-LabUsers.ps1
.\scripts\03-Export-ADAudit.ps1
```

Do not bypass execution policy globally; use a reviewed script and the approved local execution procedure. Never run in production.
