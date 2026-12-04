. (Join-Path $PSScriptRoot 'Common.ps1')
Save-Report @(Get-CimInstance Win32_LogicalDisk | Select-Object DeviceID,DriveType,FileSystem,Size,FreeSpace) '01-Drives.csv'
Save-Report @([PSCustomObject]@{Computer=$env:COMPUTERNAME; ScanTime=Get-Date; Windows=(Get-CimInstance Win32_OperatingSystem).Caption}) '01-Computer.csv'
