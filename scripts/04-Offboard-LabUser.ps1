[CmdletBinding(SupportsShouldProcess,ConfirmImpact='High')]
param([Parameter(Mandatory)][ValidatePattern('^[a-z]+\.[a-z]+$')][string]$Username,[switch]$Apply)
$ErrorActionPreference = 'Stop'
Import-Module ActiveDirectory
if ((Get-ADDomain).DNSRoot -ne 'nexus.test') { throw 'Only the nexus.test lab is supported.' }
if (-not $Apply) { $WhatIfPreference = $true }
$u = Get-ADUser -Identity $Username -Properties MemberOf
if ($u.DistinguishedName -notlike '*,OU=Users,OU=Nexus Technologies,DC=nexus,DC=test') { throw 'Only employee OU accounts are supported.' }
$departmentGroups = 'GG_IT','GG_HR','GG_Finance','GG_Sales','GG_Operations','GG_Management','GG_Helpdesk'
if ($Apply -and -not $WhatIfPreference -and -not $PSCmdlet.ShouldProcess($Username,'Disable account, remove department memberships and move to Disabled Accounts')) { return }
if ($WhatIfPreference) { Write-Host "PLAN: disable $Username; remove direct departmental memberships; move to Disabled Accounts"; return }
Disable-ADAccount -Identity $u -Confirm:$false
foreach ($dn in $u.MemberOf) {
    $g = Get-ADGroup -Identity $dn
    if ($g.SamAccountName -in $departmentGroups) { Remove-ADGroupMember -Identity $g -Members $u -Confirm:$false }
}
Move-ADObject -Identity $u.DistinguishedName -TargetPath 'OU=Disabled Accounts,OU=Nexus Technologies,DC=nexus,DC=test' -Confirm:$false
Write-Warning 'Review remaining entitlements, existing sessions and cached tickets manually. Verify fresh authentication fails. Do not delete records.'
