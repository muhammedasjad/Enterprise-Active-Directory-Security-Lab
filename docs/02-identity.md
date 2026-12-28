# 02 — Identity design and provisioning

The fictional company includes IT (5), HR (5), Finance (5), Sales (10), Operations (10), Management (5). The 40 identities are synthetic; none represents an actual employee. Administrative and service identities are separate from employee accounts.

```text
nexus.test
├── Domain Controllers (built-in; DC01 remains here)
└── Nexus Technologies
    ├── Users (IT, HR, Finance, Sales, Operations, Management)
    ├── Computers (Workstations, Servers)
    ├── Security Groups
    ├── Admin Accounts
    ├── Service Accounts
    ├── Disabled Accounts
    └── Test
```

Run the structure script, then the user script from elevated Windows PowerShell 5.1 on DC01. The scripts check the domain name, create missing OUs and groups, use unique temporary passwords supplied interactively, and avoid changing existing user accounts. Review partial failures before retrying. A user whose creation succeeded but group assignment failed must be manually reconciled.

Manual equivalent: `dsa.msc` > OU > New > User. Use `first.last` and UPN `first.last@nexus.test`; require change at next logon; assign department and correct global security group. Create groups with Global/Security scope, then nest into Domain Local resource groups. Leave standard employees outside privileged groups.

Verify `Get-ADUser -SearchBase 'OU=Users,OU=Nexus Technologies,DC=nexus,DC=test' -Filter *` and `Get-ADGroupMember GG_Finance`. Expect 40 employee accounts and the documented departmental counts before lifecycle exercises; record actual results.

Administrative identity `adm.lab` is created manually only if needed; grant documented domain administration role and use only for domain administration. Service accounts should be minimally privileged; consider gMSAs for compatible services in an expanded lab. No service account is created with a password in this repository.
