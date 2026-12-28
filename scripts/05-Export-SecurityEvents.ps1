[CmdletBinding()]
param([ValidateRange(1,168)][int]$Hours = 24,[string]$OutputDir = 'C:\LabReports')
$ErrorActionPreference = 'Stop'
$system = Get-CimInstance Win32_ComputerSystem
if (-not $system.PartOfDomain -or $system.Domain -ne 'nexus.test') { throw 'Only domain-joined nexus.test lab machines are supported.' }
New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
$ids = 4624,4625,4720,4722,4725,4726,4728,4729,4732,4733,4738,4740,4767,4768,4769,4771,5136,4663
$path = Join-Path $OutputDir ("events-$env:COMPUTERNAME-$(Get-Date -Format yyyyMMdd-HHmmss-fff).csv")
try {
    Get-WinEvent -FilterHashtable @{LogName='Security';Id=$ids;StartTime=(Get-Date).AddHours(-$Hours)} -ErrorAction Stop | Select-Object TimeCreated,Id,RecordId,MachineName,Message | Export-Csv $path -NoTypeInformation
    Write-Host "Private event export: $path"
} catch {
    if ($_.FullyQualifiedErrorId -like 'NoMatchingEventsFound*') { Write-Warning 'No matching events. Check audit settings and whether activities occurred.' } else { throw }
}
