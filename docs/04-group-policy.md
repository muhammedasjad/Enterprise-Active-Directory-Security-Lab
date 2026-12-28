# 04 — Group Policy catalog

Open `gpmc.msc` on DC01. Keep policies separate by purpose and scope. Create dedicated GPOs with descriptive names and link them to the appropriate OU. Example values below are lab choices, not universal compliance requirements.

| GPO | Link | Configuration / path | Expected result |
| --- | --- | --- | --- |
| Default Domain Policy | Domain root | Computer > Policies > Windows Settings > Security Settings > Account Policies > Password Policy: min 14, history 24, complexity enabled, reversible encryption disabled | Domain policy reflects values |
| Default Domain Policy | Domain root | Account Lockout Policy: threshold 5, duration 15 min, reset 15 min | Disposable account locks after failures |
| GPO-Workstation-Security | Workstations | Computer > Policies > Windows Settings > Security Settings > Local Policies > Security Options > Interactive logon: Machine inactivity limit = 600 seconds | Workstation locks after idle |
| GPO-Workstation-Firewall | Workstations | Computer > Policies > Windows Settings > Security Settings > Windows Defender Firewall with Advanced Security > Properties: enable profiles, block unsolicited inbound except approved rules | Firewall on |
| GPO-Finance-Drive | Finance users | User > Preferences > Windows Settings > Drive Maps > New > Mapped Drive: Update, `\\FS01\Finance`, F: | Drive maps for authorized Finance user |
| GPO-DC-Audit | Domain Controllers | Computer > Policies > Windows Settings > Security Settings > Advanced Audit Policy Configuration > Audit Policies: Logon, Account Management, Credential Validation, Kerberos, Directory Service Changes, Audit Policy Change | Relevant security events appear when prerequisites met |
| GPO-FS-Audit | Servers | Advanced Audit Policy > Object Access > Audit File System; targeted SACL on dummy Finance folder | Audited access generates events |

Use `Get-ADDefaultDomainPasswordPolicy` on DC01 to inspect domain policy. For workstation validation use `gpupdate /force`, sign out/restart as needed, `gpresult /r`, and `gpresult /h C:\Users\Public\GPO-Report.html` (elevated for computer results). Inspect `Microsoft-Windows-GroupPolicy/Operational` logs and scope, security filtering and inheritance when a policy is missing. Directory Service Changes and file auditing require appropriate SACLs for relevant events. Avoid mixing basic and advanced audit policy configurations; use the audit policy setting that forces subcategory settings to override category settings where appropriate.

Back up GPOs locally with `Backup-GPO -All -Path <existing-local-directory>` before substantial changes. Keep raw backups private; publish only reviewed policy summaries. Do not claim client policies are validated until PC01 is available.
