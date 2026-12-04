. (Join-Path $PSScriptRoot 'Common.ps1')
$rows = Get-Inventory -Roots $roots -Directories | Where-Object { $_.Name -match '(?i)monero|bitmonero|mymonero|feather.wallet|^xmr$|^wallets?$' } | Select-Object FullName,CreationTime,LastWriteTime
Save-Report $rows '03-AppDirectories.csv'
