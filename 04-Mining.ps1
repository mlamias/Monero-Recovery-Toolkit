. (Join-Path $PSScriptRoot 'Common.ps1')
$rows = Get-Inventory -Roots $roots | Where-Object { $_.Name -match '(?i)xmrig|xmr.stak|cpuminer|minergate|claymore|cryptonight|cryptonote|nanopool|supportxmr|moneroocean|p2pool|nicehash|monerohash|dwarfpool|mine[xr]|miner' -or ($_.Extension -in '.json','.conf','.cfg','.ini','.bat','.cmd','.log','.txt','.ps1','.sh' -and $_.DirectoryName -match '(?i)xmrig|xmr.stak|miner|monero|cryptonight|p2pool|nanopool') } | Select-Object FullName,Length,CreationTime,LastWriteTime
Save-Report $rows '04-MiningCandidates.csv'
