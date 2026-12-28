# Technical interview preparation

Use these questions to explain the design and practice; answer from your own implementation experience when asked about completed work.

| Question | Key answer points |
| --- | --- |
| What is Active Directory? | Central directory for identities, devices, authentication and administration. |
| Domain versus forest? | Domain is a directory partition and administration scope; forest is the top-level AD structure and security boundary. |
| Why DNS matters? | Clients discover domain controllers and services using DNS SRV records; public DNS generally cannot resolve internal records. |
| Kerberos versus LDAP? | Kerberos handles ticket-based authentication; LDAP accesses directory information. |
| What is an OU? | Organizes objects, supports GPO links and delegation; not itself a security boundary. |
| What is SYSVOL? | Shared domain policy and script content replicated between DCs. |
| Why separate privileged accounts? | Reduce credential exposure and routine high-privilege use. |
| Global versus domain-local group? | Global groups collect role identities; domain-local groups represent resource access in a domain. |
| Explain AGDLP. | Accounts → global groups → domain-local groups → permissions; reduces direct ACL edits. |
| Share vs NTFS permissions? | Both apply to SMB access; effective network access is limited by both. NTFS also applies locally. |
| How investigate Access Denied? | Identify identity/token, group nesting, share ACL, NTFS ACL, inheritance and actual access test. |
| Why can stale permissions persist? | Existing security tokens, Kerberos tickets and SMB sessions may retain earlier authorization until refreshed. |
| How troubleshoot missing GPO? | OU, link, scope/filter, precedence, gpresult, DNS and operational logs. |
| How delegate helpdesk rights? | Grant only specific task rights on specific OUs and validate both allowed and denied operations. |
| What is Windows LAPS? | Managed rotation and controlled recovery of unique local administrator passwords. |
| What is a service account? | Identity for service execution; restrict rights, consider gMSA and avoid interactive logon when inappropriate. |
| How audit privileged membership? | Compare recursive membership with approved role inventory; avoid assuming every member is unauthorized. |
| What is event 4625? | Failed logon; review logon type, account, source and status on relevant host. |
| What is event 4728? | Addition to a security-enabled global group; correlate actor, group and change authorization. |
| What is event 5136? | Directory object modified; applicable audit policy and SACL needed. |
| How offboard an employee? | Disable account, revoke entitlements, address sessions, retain records and verify new authentication fails. |
| What is a security baseline? | Documented reference configuration; compare actual settings and retest after changes. |
| Why an isolated network? | Contains deliberately vulnerable scenarios and avoids affecting production or home devices. |
| Why not share files on DC in production? | Separate duties and reduce DC attack surface; small-lab compromises should be explicit. |
| What did your project achieve? | Describe only verified results; explain planned features separately, plus design constraints and lessons. |

## Mock practical challenges

Draw the architecture without notes. Explain the identity path from login to SMB authorization. Explain how to diagnose a wrong DNS server, stale group token and incorrect GPO scope. Walk through a risk finding from observation to verified fix. Review each PowerShell script line by line; explain validation, error handling and what happens after a partial failure. Use your own actual evidence during interview preparation.
