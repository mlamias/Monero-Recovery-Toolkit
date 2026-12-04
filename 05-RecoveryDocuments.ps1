. (Join-Path $PSScriptRoot 'Common.ps1')
$rows = Get-Inventory -Roots $roots | Where-Object { $_.Name -match '(?i)seed|mnemonic|recovery|passphrase|password|passwd|pwd|private.?key|wallet|crypto|monero|ledger|lastpass|keepass' -and $_.Extension -in '.txt','.csv','.json','.pdf','.doc','.docx','.xls','.xlsx','.rtf','.kdbx','.html','.htm','.png','.jpg','.jpeg','.md','.bak','.key','.keys','.dat' } | Select-Object FullName,Length,CreationTime,LastWriteTime
Save-Report $rows '05-RecoveryDocuments.csv'
