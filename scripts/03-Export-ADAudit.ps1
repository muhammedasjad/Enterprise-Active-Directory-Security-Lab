[CmdletBinding()]
param([string]$OutputDir = 'C:\LabReports', [ValidateRange(1,365)][int]$InactiveDays = 30)
$ErrorActionPreference = 'Stop'
Import-Module ActiveDirectory
if ((Get-ADDomain).DNSRoot -ne 'nexus.test') { throw 'Only the nexus.test lab is supported.' }
$dest = Join-Path $OutputDir (Get-Date -Format 'yyyyMMdd-HHmmss-fff')
New-Item -ItemType Directory -Path $dest -Force | Out-Null
$users = Get-ADUser -Filter * -Properties Department,PasswordNeverExpires,PasswordNotRequired,PasswordLastSet,LastLogonDate
$users | Select-Object Name,SamAccountName,Department,Enabled,PasswordNeverExpires,PasswordNotRequired,PasswordLastSet,LastLogonDate | Export-Csv (Join-Path $dest 'users.csv') -NoTypeInformation
$domainSid = (Get-ADDomain).DomainSID.Value
foreach ($rid in 512,518,519) {
    $sid = "$domainSid-$rid"
    $group = Get-ADGroup -Identity $sid -ErrorAction Stop
    if ($group) {
        Get-ADGroupMember $group -Recursive | Select-Object Name,SamAccountName,ObjectClass | Export-Csv (Join-Path $dest "privileged-$rid.csv") -NoTypeInformation
    }
}
Search-ADAccount -AccountInactive -TimeSpan (New-TimeSpan -Days $InactiveDays) -UsersOnly | Select-Object Name,SamAccountName,Enabled,LastLogonDate | Export-Csv (Join-Path $dest 'inactive-candidates.csv') -NoTypeInformation
Get-ADDefaultDomainPasswordPolicy | Format-List | Out-File (Join-Path $dest 'password-policy.txt')
Get-ADComputer -Filter * -Properties OperatingSystem | Select-Object Name,Enabled,OperatingSystem,DistinguishedName | Export-Csv (Join-Path $dest 'computers.csv') -NoTypeInformation
Write-Host "Private report directory: $dest. Review manually; inactivity is not proof an account should be disabled."
