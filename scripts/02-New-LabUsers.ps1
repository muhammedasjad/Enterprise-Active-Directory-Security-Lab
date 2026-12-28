[CmdletBinding(SupportsShouldProcess)]
param([string]$CsvPath = (Join-Path $PSScriptRoot '..\data\employees.csv'))
$ErrorActionPreference = 'Stop'
Import-Module ActiveDirectory
if ((Get-ADDomain).DNSRoot -ne 'nexus.test') { throw 'Only the nexus.test lab is supported.' }
$rows = @(Import-Csv -LiteralPath $CsvPath)
$valid = 'IT','HR','Finance','Sales','Operations','Management'
if (-not $rows.Count) { throw 'Empty employee CSV.' }
if (@($rows | Group-Object Username | Where-Object Count -gt 1).Count) { throw 'Duplicate usernames.' }
foreach ($r in $rows) {
    if ($r.Department -notin $valid -or $r.Username -notmatch '^[a-z]+\.[a-z]+$' -or $r.Username.Length -gt 20 -or -not $r.FirstName -or -not $r.LastName) { throw "Invalid row: $($r.Username)" }
}
foreach ($r in $rows) {
    $u = $r.Username
    $ou = "OU=$($r.Department),OU=Users,OU=Nexus Technologies,DC=nexus,DC=test"
    $group = "GG_$($r.Department)"
    if (Get-ADUser -Filter {SamAccountName -eq $u}) { Write-Warning "Existing user skipped: $u"; continue }
    if ($PSCmdlet.ShouldProcess($u,"Create employee and add to $group")) {
        Get-ADOrganizationalUnit -Identity $ou | Out-Null
        Get-ADGroup -Identity $group | Out-Null
        $password = Read-Host "Enter unique temporary password for $u" -AsSecureString
        try {
            New-ADUser -Name "$($r.FirstName) $($r.LastName)" -GivenName $r.FirstName -Surname $r.LastName -SamAccountName $u -UserPrincipalName "$u@nexus.test" -Department $r.Department -Path $ou -AccountPassword $password -Enabled $false -ChangePasswordAtLogon $true
            Add-ADGroupMember -Identity $group -Members $u
            Enable-ADAccount -Identity $u
            Write-Host "Created and enabled: $u"
        } finally { $password.Dispose() }
    }
}
