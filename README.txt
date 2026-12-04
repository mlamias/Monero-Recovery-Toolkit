MONERO RECOVERY INVENTORY - Windows PowerShell 5.1+
Extract all files into one folder. Run scripts individually or Run-All.ps1.
Example from PowerShell: powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\Run-All.ps1"
ExecutionPolicy Bypass applies only to the new process. Review scripts first.
Reports in %USERPROFILE%\Monero_Search_<computername>.
Scans fixed and removable drives, skips reparse points and logs inaccessible directories. Each search traverses drives again. May take hours. No original file modifications intended; reports are overwritten on rerun.
No network calls. Script 07 reads selected mining text files up to 10 MiB and outputs masked address candidates only; regex is not checksum validation. Other scripts inventory filenames/metadata and hash selected wallet files.
Review all reports before sharing; paths may contain sensitive information. Never share wallet files, seeds, private keys, passwords or raw mining configs.
Do not run on a failing disk; image it first. No deleted-file recovery, archive extraction, browser storage analysis or exhaustive content search.
Scripts not runtime-tested on Windows.
