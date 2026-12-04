. (Join-Path $PSScriptRoot 'Common.ps1')
$rows = Get-Inventory -Roots $roots | Where-Object { $_.Extension -in '.zip','.7z','.rar','.tar','.gz','.tgz','.bak','.vhd','.vhdx','.vmdk','.img','.iso','.tib','.tibx','.mrimg','.adi','.wim','.vdi','.bkf' } | Select-Object FullName,Length,CreationTime,LastWriteTime
Save-Report $rows '06-Archives.csv'
