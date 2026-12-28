# 01 — Build the domain

## Prerequisites and resource plan

VirtualBox, Windows Server 2025 Standard Evaluation (Desktop Experience), and Windows 11 Enterprise Evaluation. Use official downloads; evaluation activation and expiration terms apply. Verify CPU virtualization is enabled. On an 8 GB host, close unnecessary apps and aim for at least 3 GB available before starting DC01; allocate 2 GB RAM, 2 vCPU and a 60 GB dynamically allocated disk. Install and update with more guest RAM if needed and host capacity permits. This is a constrained configuration. Store files on a drive with adequate free space (around 150 GB for the expanded lab). 16 GB host RAM is recommended for DC01 + PC01; 32 GB is preferable for all systems. Do not change the host's domain membership.

## DC01

1. Create a VM named DC01, select the server ISO, choose manual setup, allocate the resources above. Select Desktop Experience, not Server Core, and install on the virtual disk. Use a unique administrator password.
2. While connected via NAT, install updates and activate the evaluation. Shut down. Disable shared clipboard, drag/drop, shared folders and additional adapters. Switch Adapter 1 to Internal Network named `NEXUS-LAN`; no bridging.
3. Start DC01. In elevated PowerShell, rename and reboot:
   ```powershell
   Rename-Computer -NewName DC01 -Restart
   ```
4. Open `ncpa.cpl`, Ethernet properties, IPv4 properties. Set IP `192.168.50.10`, mask `255.255.255.0`, gateway blank, preferred DNS `192.168.50.10`. Verify `ipconfig /all`. DNS is not ready until promotion.
5. Take a powered-off pre-promotion snapshot. Open Server Manager > Manage > Add Roles and Features > Active Directory Domain Services > Add Features > Install. Select Promote this server to a domain controller > Add a new forest > `nexus.test`. Keep DNS and Global Catalog selected, set a unique DSRM password, confirm NEXUS NetBIOS, run prerequisites, install and reboot. Alternatively use elevated Windows PowerShell:
   ```powershell
   Install-WindowsFeature AD-Domain-Services -IncludeManagementTools
   Install-ADDSForest -DomainName nexus.test -DomainNetbiosName NEXUS -InstallDNS
   ```
6. Log in as `NEXUS\Administrator`. Check `Get-ADDomain`, `Get-ADForest`, `dcdiag /test:DNS`, `net share`, and `nslookup -type=SRV _ldap._tcp.dc._msdcs.nexus.test`. Check SYSVOL and NETLOGON exist. Record actual output and any unresolved issues.
7. Create separate privileged administration identity `adm.lab` manually in the Admin Accounts OU after running the structure script; reserve privileged accounts for admin tasks. Never use Domain Admins for everyday browsing or employee testing.

## PC01 and FS01 (when memory permits)

1. PC01: Windows 11 Enterprise, 4 GB minimum guest RAM, 2 vCPUs, 80 GB dynamic disk, UEFI/TPM 2.0 and Secure Boot as supported. FS01: Server 2025 Desktop Experience, 4 GB RAM, 2 vCPUs and 60 GB disk. Activate/update independently via NAT before disconnecting external access.
2. Rename to PC01 / FS01; set internal network and static IPs `.101` / `.20`, same subnet mask, blank gateway, DNS `.10`.
3. Verify `nslookup nexus.test`, `nltest /dsgetdc:nexus.test`, and synchronized time. Join via `sysdm.cpl` > Computer Name > Change > Domain or elevated `Add-Computer -DomainName nexus.test -Credential (Get-Credential) -Restart` using authorized join credentials. Do not use public DNS.
4. On DC01, move PC01 from Computers container to the Workstations OU and FS01 to Servers OU. Log in to PC01 using a synthetic standard account, verify `whoami /groups`, and check `gpresult /r`.
5. FS01 is a member server, not a DC. If only DC01 is available, model access controls in documentation and optionally test folder ACLs with dummy resources locally; don't grant normal users interactive DC logon or claim workstation/SMB tests were done.

## Recovery and limitations

Power off related VMs for coordinated lab snapshots. Snapshots are not backups; plan system-state backup and recovery before advanced changes. Do not roll back only the DC while other VMs retain later state. Keep the intentionally weak lab isolated. Do not take real corporate data or accounts into this environment. See [references](references.md).
