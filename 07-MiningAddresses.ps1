. (Join-Path $PSScriptRoot 'Common.ps1')
$report = Join-Path $out '04-MiningCandidates.csv'
if (-not (Test-Path -LiteralPath $report)) { throw 'Run script 04 first.' }
$pattern = '(?<![1-9A-HJ-NP-Za-km-z])[48][1-9A-HJ-NP-Za-km-z]{94}(?:[1-9A-HJ-NP-Za-km-z]{11})?(?![1-9A-HJ-NP-Za-km-z])'
$rows = foreach ($entry in (Import-Csv -LiteralPath $report)) {
    if ([IO.Path]::GetExtension($entry.FullName) -notin '.json','.conf','.cfg','.ini','.bat','.cmd','.log','.txt','.ps1','.sh') { continue }
    if ([long]$entry.Length -gt 10485760) { continue }
    try { $content = [IO.File]::ReadAllText($entry.FullName) } catch { continue }
    foreach ($m in [regex]::Matches($content,$pattern)) {
        $a = $m.Value
        [PSCustomObject]@{Path=$entry.FullName; MaskedAddress=$a.Substring(0,8)+'...'+$a.Substring($a.Length-6); AddressLength=$a.Length}
    }
}
Save-Report @($rows | Sort-Object Path,MaskedAddress -Unique) '07-PotentialAddresses.csv'
