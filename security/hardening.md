# Hardening and retest

Priority 1: review privileged identities and group nesting; maintain separate administrator accounts, restrict helpdesk delegation, disable departed users and revoke outstanding access.

Priority 2: review domain password and lockout policy, enforce workstation firewall and session locking, correct NTFS/SMB ACLs and remove unnecessary legacy protocols. Validate both business continuity and least privilege. Back up policy before changes.

Priority 3: deploy Windows LAPS when PC01 is available. Follow current Microsoft instructions: verify support and backups, extend the schema as required, grant computer self permissions only for target OU, constrain retrieval rights, configure a dedicated GPO, verify the managed account exists, enable supported encryption and inspect the LAPS operational log. Do not export managed passwords. This is planned, not implemented by the included scripts.

Priority 4: enable targeted advanced auditing and verify events from DC01 and member systems. Establish a local system-state backup procedure and practice restoration in an isolated environment. Treat VM snapshots as temporary lab checkpoints, not backup substitutes.

After remediation, rerun the same read-only reports and test cases with the same scope. Track findings as Open, Resolved (verified), Accepted (documented rationale), or Blocked. Record real before/after counts and tool versions; do not infer that every resolved finding reduces a scanner score. See final report template.
