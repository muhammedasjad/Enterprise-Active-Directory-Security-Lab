# Security assessment plan

## Method

Scope: the isolated `nexus.test` lab, synthetic accounts and dummy files only. All scenarios below are planned exercises, not real findings. First record a known-good baseline and coordinated recovery checkpoint. Introduce only one approved, reversible test condition at a time; avoid disabling host security controls, weakening real accounts, exposing the lab to other networks or testing third-party systems. Use read-only review before making changes. If a scenario requires an unavailable machine, mark it blocked rather than claiming success.

For each case: record baseline, condition, detection, business impact, corrective action, positive and negative retest, and sanitized evidence. Use the risk register and finding template. Severity examples are preliminary and should be revised using actual business impact and likelihood.

## Exercise catalog
### AD-001 — Excessive privileged membership

**Indicative severity:** High.

- Discover: Review privileged group membership recursively; compare with approved roles.
- Remediate: Remove unjustified membership with recovery access retained.
- Validate: Repeat recursive review; standard employee has no administrative role.

### AD-002 — Weak password policy

**Indicative severity:** High.

- Discover: Inspect Get-ADDefaultDomainPasswordPolicy against lab policy.
- Remediate: Restore documented length, history, complexity and lockout controls.
- Validate: Re-export policy; test disposable account against expected rules.

### AD-003 — Former employee enabled

**Indicative severity:** High.

- Discover: Compare enabled account inventory with fictional HR termination ticket.
- Remediate: Disable account, remove entitlements, terminate sessions.
- Validate: Fresh domain authentication denied; record retained.

### AD-004 — Non-expiring ordinary password

**Indicative severity:** Medium.

- Discover: Review PasswordNeverExpires for standard employees.
- Remediate: Remove unjustified exception; apply appropriate lifecycle policy.
- Validate: Account flags match approved policy.

### AD-005 — Excessive folder access

**Indicative severity:** High.

- Discover: Inspect SMB ACL, NTFS ACL and group membership; test Sales access to dummy Finance files.
- Remediate: Remove excess access path without breaking Finance access.
- Validate: Sales denied; Finance modify works.

### AD-006 — Incorrect permission inheritance

**Indicative severity:** High.

- Discover: Inspect Advanced Security inherited ACEs and child file permissions.
- Remediate: Correct inheritance and resource ACLs.
- Validate: Parent and child files match intended access matrix.

### AD-007 — Overprivileged service identity

**Indicative severity:** High.

- Discover: Compare service identity group membership against its documented service needs.
- Remediate: Reduce rights; use a managed service identity where supported.
- Validate: Service functions and unrelated privileges are absent.

### AD-008 — Excessive helpdesk delegation

**Indicative severity:** High.

- Discover: Review OU security permissions and delegated task scope.
- Remediate: Restrict delegation to approved reset rights in HR OU.
- Validate: Test authorized HR operation and denied out-of-scope operation.

### AD-009 — Incorrect GPO scope

**Indicative severity:** Medium.

- Discover: Review links, OU placement, filtering and gpresult on PC01.
- Remediate: Correct link or scope; retain authorized exclusions.
- Validate: Expected policy appears in resultant policy and behaves correctly.

### AD-010 — Missing security audit policy

**Indicative severity:** High.

- Discover: Inspect auditpol /get /category:* and relevant GPO.
- Remediate: Enable relevant advanced audit subcategories and SACLs where required.
- Validate: Generate benign test event and observe correct host log.

### AD-011 — Unnecessary remote desktop entitlement

**Indicative severity:** Medium.

- Discover: Review Remote Desktop Users membership and logon-right policy on member machines.
- Remediate: Remove unnecessary entitlement; retain approved recovery access.
- Validate: Approved users only; verify policy and access.

### AD-012 — Unmanaged local admin passwords

**Indicative severity:** High.

- Discover: Review documented local admin policy and LAPS operational log without revealing passwords.
- Remediate: Deploy Windows LAPS using supported official procedure.
- Validate: Confirm successful rotation and authorized retrieval; no passwords in evidence.

### AD-013 — Unexpected nested groups

**Indicative severity:** High.

- Discover: Review direct and recursive group membership; compare with role matrix.
- Remediate: Remove incorrect nesting.
- Validate: Fresh standard user session receives expected entitlement only.

### AD-014 — Firewall not enforced

**Indicative severity:** High.

- Discover: Inspect Get-NetFirewallProfile and resultant GPO on test member.
- Remediate: Enforce profiles and approved rules.
- Validate: Firewall profiles enabled and required services still operate.

### AD-015 — Legacy SMB protocol enabled

**Indicative severity:** Medium.

- Discover: Review Get-SmbServerConfiguration and optional SMB1 feature state.
- Remediate: Disable unneeded SMB1 following Microsoft guidance.
- Validate: SMB1 disabled; modern SMB share still functions.

## Tool-assisted assessment

Download PingCastle from its official release source. Read applicable licensing and documentation. On an authorized domain-connected machine, run the documented health check against nexus.test (commonly `PingCastle.exe --healthcheck --server nexus.test`; verify against the installed release). Save baseline, changed-state and remediated reports locally. Inspect individual findings rather than relying on a score alone. Purple Knight is an optional second assessment tool. Neither tool is included in this repository. Not every exercise will generate a scanner finding; manually validate permissions, GPO scope and operational controls.

Use actual measurements only; no sample numerical scores are represented as findings.
