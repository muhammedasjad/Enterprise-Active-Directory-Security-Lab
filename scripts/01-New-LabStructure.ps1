[CmdletBinding(SupportsShouldProcess)]
param()
$ErrorActionPreference = 'Stop'
Import-Module ActiveDirectory
if ((Get-ADDomain).DNSRoot -ne 'nexus.test') { throw 'Only the nexus.test lab is supported.' }
$base = 'DC=nexus,DC=test'
$org = "OU=Nexus Technologies,$base"
$departments = 'IT','HR','Finance','Sales','Operations','Management'
function Ensure-OU([string]$Name,[string]$Parent) {
    $dn = "OU=$Name,$Parent"
    if (-not (Get-ADOrganizationalUnit -Filter * | Where-Object DistinguishedName -eq $dn)) {
        if ($PSCmdlet.ShouldProcess($dn,'Create organizational unit')) {
            New-ADOrganizationalUnit -Name $Name -Path $Parent -ProtectedFromAccidentalDeletion $true
        }
    }
}
function Ensure-Group([string]$Name,[string]$Scope) {
    $existing = Get-ADGroup -Filter {SamAccountName -eq $Name}
    if ($existing) {
        if ($existing.GroupScope.ToString() -ne $Scope -or $existing.GroupCategory.ToString() -ne 'Security') { throw "Unexpected group properties: $Name" }
    } elseif ($PSCmdlet.ShouldProcess($Name,'Create security group')) {
        New-ADGroup -Name $Name -SamAccountName $Name -GroupScope $Scope -GroupCategory Security -Path "OU=Security Groups,$org"
    }
}
function Ensure-Nesting([string]$Parent,[string]$Child) {
    if ($WhatIfPreference) { Write-Host "PLAN: $Child -> $Parent"; return }
    $childDN = (Get-ADGroup $Child).DistinguishedName
    if (-not (Get-ADGroupMember $Parent | Where-Object DistinguishedName -eq $childDN)) {
        if ($PSCmdlet.ShouldProcess($Parent,"Add $Child")) { Add-ADGroupMember $Parent -Members $Child }
    }
}
Ensure-OU 'Nexus Technologies' $base
foreach ($name in 'Users','Computers','Security Groups','Admin Accounts','Service Accounts','Disabled Accounts','Test') { Ensure-OU $name $org }
foreach ($d in $departments) { Ensure-OU $d "OU=Users,$org" }
foreach ($name in 'Workstations','Servers') { Ensure-OU $name "OU=Computers,$org" }
Ensure-Group 'GG_Helpdesk' 'Global'
Ensure-Group 'DL_Public_Read' 'DomainLocal'
foreach ($d in $departments) {
    Ensure-Group "GG_$d" 'Global'
    Ensure-Group "DL_${d}_Modify" 'DomainLocal'
    Ensure-Nesting "DL_${d}_Modify" "GG_$d"
    Ensure-Nesting 'DL_Public_Read' "GG_$d"
}
