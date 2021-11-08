param(
  [string]$drive_label
)
for($i = 1; $i -lt 5; $i++)
{ 
  Get-Disk | where PartitionStyle -EQ 'RAW' | where Number -EQ $i |`
  Initialize-Disk -PartitionStyle GPT -PassThru -Confirm:$false |`
  New-Partition -AssignDriveLetter -UseMaximumSize |`
  Format-Volume -FileSystem NTFS -NewFileSystemLabel $drive_label -Confirm:$false -AllocationUnitSize 65536 |`
  Set-Disk -IsOffline $false
}
