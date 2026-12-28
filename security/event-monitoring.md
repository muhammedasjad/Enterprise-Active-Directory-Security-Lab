# Windows security event monitoring

Open `eventvwr.msc` > Windows Logs > Security > Filter Current Log. Inspect the affected host; DC authentication events and endpoint logon events may differ. Enable the appropriate advanced audit subcategories first. Event 5136 needs an appropriate directory-object SACL; 4663 needs File System auditing and a matching object SACL.

| Event | Meaning | Investigation |
| --- | --- | --- |
| 4624 / 4625 | Success / failed logon | Account, source where available, logon type, status |
| 4720 / 4725 | Account created / disabled | Actor, affected account, change ticket |
| 4728 / 4729 | Member added / removed from global security group | Actor, group, member, authorization |
| 4732 / 4733 | Member added / removed from local security group | Group scope, affected host or domain |
| 4740 / 4767 | Lockout / unlock | Affected user, caller, support ticket |
| 4768 / 4769 / 4771 | Kerberos ticket requests / pre-auth failure | Account, service, failure context |
| 5136 | Directory object modification | Actor, object, attribute, operation |
| 4663 | Audited object access | Object name, access mask, actor |

## Five incident exercises (simulated, not observed)

1. Repeated failed authentication: create a few manual incorrect logins with a disposable standard user. Correlate available events, determine whether user error or another cause explains the failures, unlock only if approved.
2. Unexpected group membership: add and remove a disposable user from a nonprivileged global group, inspect 4728/4729, correlate with authorization ticket.
3. Unauthorized access: use dummy file ACL exercise; review actual access evidence and targeted SACL event if generated; verify remediation.
4. Unexpected user creation: provision an approved test account; review 4720 and change record; distinguish suspicious activity from authorized provisioning.
5. Former employee: reconcile account inventory against fictional HR ticket; review disable event and session state; confirm fresh authentication is denied.

Use `scripts/05-Export-SecurityEvents.ps1` from authorized lab machines. Keep raw CSV private. Write timelines in one consistent timezone, cite event record IDs and distinguish observations from hypotheses. Missing events may reflect audit configuration, retention or activity on another host; not proof of absence. Optional future extension: Windows Event Forwarding or Wazuh on additional hardware.
