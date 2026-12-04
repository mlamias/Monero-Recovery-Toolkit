$ErrorActionPreference = 'Stop'
Get-ChildItem -LiteralPath $PSScriptRoot -Filter '0[1-7]-*.ps1' | Sort-Object Name | ForEach-Object { Write-Host ('Running '+$_.Name); & $_.FullName }
