# Enterprise Active Directory Security Lab
### Nexus Technologies | Identity, infrastructure and defensive security

![Scope](https://img.shields.io/badge/scope-40%20fictional%20employees-2563eb) ![Platform](https://img.shields.io/badge/platform-Windows%20Server%202025-334155) ![Status](https://img.shields.io/badge/status-design%20%26%20code%20ready%20%7C%20lab%20validation%20pending-d97706)

A reproducible enterprise lab design for a fictional 40-person business. The project models centralized identity, least-privilege access, Group Policy, account lifecycle automation and defensive security assessment. It is intended for an isolated virtual network, not production deployment.

**Project status:** Repository design, scripts, sample data and testing procedures are available. Windows VMs have not been deployed or tested as part of generating this repository. Findings and tickets are exercises, not observed incidents. See [validation status](evidence/README.md) for actual evidence as it becomes available.

## Architecture

![Nexus target architecture](architecture/network.svg)

| Asset | Role | Address | Scope |
| --- | --- | --- | --- |
| DC01 | AD DS / DNS | 192.168.50.10 | Initial build |
| PC01 | Windows 11 Enterprise | 192.168.50.101 | Target workstation |
| FS01 | Windows Server member / SMB | 192.168.50.20 | Expansion |

Domain: `nexus.test` · Network: `NEXUS-LAN` · Subnet: `192.168.50.0/24`. No gateway on the isolated network. All member systems use DC01 for DNS.

## Project deliverables

| Area | Repository content | Runtime validation |
| --- | --- | --- |
| Infrastructure | [Deployment guide](docs/01-deployment.md), diagram | Pending |
| IAM | [Identity design](docs/02-identity.md), [40 synthetic employees](data/employees.csv), provisioning scripts | Pending |
| Access control | [AGDLP and share configuration](docs/03-access-control.md), [access matrix](data/access-matrix.csv) | Pending |
| Group Policy | [Policy catalog and validation](docs/04-group-policy.md) | Pending |
| Administration | [10 helpdesk exercises](docs/05-operations.md), offboarding script | Pending |
| Security | [15 misconfiguration exercises](security/assessment-plan.md), audit script, [risk register](security/risk-register.csv) | Pending |
| Monitoring | [Event analysis](security/event-monitoring.md), event export script | Pending |
| Hardening | [Remediation and retest](security/hardening.md) | Pending |
| Interview preparation | [Technical interview guide](docs/07-interview-guide.md) | Study resource |

## Start here

1. Read [deployment](docs/01-deployment.md). Use a disposable lab only.
2. On DC01, run `scripts/01-New-LabStructure.ps1` in elevated Windows PowerShell 5.1 after promotion.
3. Run `scripts/02-New-LabUsers.ps1` to provision the synthetic users. Supply unique temporary passwords interactively.
4. Configure shares and policy using the guides. Join PC01 when hardware permits.
5. Run `scripts/03-Export-ADAudit.ps1` to capture a baseline. Conduct individual exercises, remediate and retest.
6. Add sanitized evidence and update the [validation checklist](evidence/validation.csv). Never publish passwords, raw event logs, machine images, or keys.

The low-memory starting configuration uses a single 2 GB Server Desktop Experience VM on an 8 GB host; it is constrained and not a production design. Do not run a Windows 11 VM concurrently unless sufficient memory is available. See the deployment guide for the expansion plan.

## Security approach

- **Least privilege:** separate administrative identities and group-based authorization (AGDLP).
- **Lifecycle:** controlled onboarding, transfer and offboarding.
- **Defense:** audit configuration, validate expected access, remediate, and verify with real observations.
- **Evidence:** distinguish design targets from measured results; no fabricated screenshots, scores or incidents.

## References

[Official documentation and research links](docs/references.md) · [Evidence and reporting templates](evidence/README.md) · [Script instructions](scripts/README.md)

This is an educational, AI-assisted portfolio project. Scripts are provided for review and lab testing; they have not been executed against Windows Active Directory in the authoring environment.
