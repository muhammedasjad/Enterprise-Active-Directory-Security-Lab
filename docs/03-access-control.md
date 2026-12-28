# 03 — Access control and AGDLP

AGDLP = Accounts → Global groups → Domain Local groups → Permissions. Example: `daniel.smith → GG_Finance → DL_Finance_Modify → Finance share and NTFS ACL`. Resource permissions belong to domain-local groups, not individual accounts. All departments can read Public; management has no automatic access to other departments. Administrative access is for maintenance, not business entitlement.

## Configure FS01 (member server)

1. Create `C:\CompanyData\Finance`, `HR`, `IT`, `Sales`, `Operations`, `Management`, and `Public`, with dummy files only.
2. For each folder: Properties > Security > Advanced > Disable inheritance > Convert inherited entries. Review explicit entries. Keep SYSTEM and local Administrators full control. Remove broad user permissions, including any unexpected inherited group or Creator Owner entry, after confirming recovery access. Add the relevant `NEXUS\DL_<Department>_Modify` with Modify on this folder, subfolders and files. Public uses `DL_Public_Read` with Read & Execute. Do not use explicit Deny merely to compensate for poor group design.
3. Properties > Sharing > Advanced Sharing > Share this folder. Name it for the department. Remove Everyone from share permissions; add the matching domain-local group with Change/Read (Public: Read). Retain appropriate administrator access. Network access must satisfy both share and NTFS ACLs.
4. Inspect the share with `Get-SmbShareAccess -Name Finance`; inspect NTFS with `Get-Acl C:\CompanyData\Finance | Format-List`. For effective access, open Advanced Security > Effective Access and select a standard test account; separately test SMB from PC01.
5. As Daniel, open `\\FS01\Finance` and create, edit and delete a disposable file. Attempt `\\FS01\HR`; expected denial. Public should allow read but not creation. Repeat with each department, signing out and closing SMB sessions between accounts. Record observed results separately from expected results in the matrix.

The [access matrix](../data/access-matrix.csv) is a design target, not measured access. A positive test alone does not prove least privilege: test both allow and deny, plus inherited child files. Do not use Domain Admin accounts for employee tests. Do not expose these SMB shares outside NEXUS-LAN.
