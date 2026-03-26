
$rawRamData = Get-CimInstance -ClassName Win32_PhysicalMemory                               

$ramCapacityTotal= ($rawRamData | Measure-object -Property Capacity -Sum).Sum

$readableRamData=$ramCapacityTotal/1073741824

$ramData="$([Math]::Round($readableRamData)) GB"

$osData = Get-CimInstance -ClassName Win32_OperatingSystem

$diskData= Get-CimInstance -ClassName Win32_LogicalDisk


$storageHealth= Get-PhysicalDisk | Select-Object FriendlyName, HealthStatus, OperationalStatus, MediaType


$pcSpecs=[PSCustomObject]@{
    TotalRam = $ramData
    OsName=$osData.Caption
    DriveName     = $diskData[0].DeviceID
    DriveCapacity   = "$([Math]::Round($diskData[0].Size / 1073741824)) GB"
    DriveName2     = $diskData[1].DeviceID
    Drive2Capacity   = "$([Math]::Round($diskData[1].Size / 1073741824)) GB"
    DiskName   = $storageHealth.FriendlyName
    DiskHealth = $storageHealth.HealthStatus
    DiskType   = $storageHealth.MediaType
}
$pcSpecs

$pcSpecs | Export-Csv -Path "$env:USERPROFILE\Desktop\SystemReport.csv" -NoTypeInformation
Invoke-Item "$env:USERPROFILE\Desktop\SystemReport.csv"

