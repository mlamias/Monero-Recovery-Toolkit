$ErrorActionPreference = 'Stop'
$out = Join-Path $env:USERPROFILE ('Monero_Search_' + $env:COMPUTERNAME)
New-Item -ItemType Directory -Path $out -Force | Out-Null
$roots = @(Get-CimInstance Win32_LogicalDisk | Where-Object { $_.DriveType -in 2,3 } | ForEach-Object { $_.DeviceID + '\' })
function Get-Inventory {
    param([string[]]$Roots, [switch]$Directories)
    foreach ($root in $Roots) {
        $stack = New-Object 'System.Collections.Generic.Stack[string]'
        $stack.Push($root)
        while ($stack.Count -gt 0) {
            $dir = $stack.Pop()
            try { $items = Get-ChildItem -LiteralPath $dir -Force -ErrorAction Stop }
            catch { Add-Content -LiteralPath (Join-Path $out 'SkippedDirectories.txt') -Value $dir; continue }
            foreach ($item in $items) {
                if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
                if ($item.PSIsContainer) {
                    if ($item.FullName -eq $out) { continue }
                    $stack.Push($item.FullName)
                    if ($Directories) { $item }
                } elseif (-not $Directories) { $item }
            }
        }
    }
}
function Save-Report {
    param($Rows, [string]$Name)
    $rowsArray = @($Rows | Where-Object { $null -ne $_ })
    $file = Join-Path $out $Name
    if ($rowsArray.Count) { $rowsArray | Export-Csv -LiteralPath $file -NoTypeInformation -Encoding UTF8 }
    else { Set-Content -LiteralPath $file -Value '' -Encoding UTF8 }
    Write-Host "$Name : $($rowsArray.Count) results"
}
