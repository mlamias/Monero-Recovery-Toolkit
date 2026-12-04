. (Join-Path $PSScriptRoot 'Common.ps1')
$rows = Get-Inventory -Roots $roots | Where-Object { $_.Name -match '(?i)\.keys($|\.)|\.mmdbdoc($|\.)|\.address\.txt$|^wallet\.dat$|\.wallet($|\.)|monero|mymonero|bitmonero|simplewallet|^xmr([_.-]|$)' } | ForEach-Object {
    $hash = $null; $cache = $null; $status = 'Not hashed (name match only)'
    if ($_.Name -match '(?i)\.keys$|\.mmdbdoc$|\.wallet$|^wallet\.dat$') {
        try { $hash = (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash; $status = 'Hashed' } catch { $status = 'Hash failed' }
    }
    if ($_.Extension -eq '.keys') { $candidate = $_.FullName.Substring(0,$_.FullName.Length-5); if (Test-Path -LiteralPath $candidate -PathType Leaf) { $cache = $candidate } }
    [PSCustomObject]@{Path=$_.FullName; Bytes=$_.Length; Created=$_.CreationTime; Modified=$_.LastWriteTime; SHA256=$hash; HashStatus=$status; CompanionCache=$cache}
}
Save-Report $rows '02-WalletCandidates.csv'
