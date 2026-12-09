@echo off
set OUT=C:\laragon\www\mch\public\images\passengers\_uac
C:\Windows\System32\whoami.exe /groups > "%OUT%\groups_elev.txt" 2>&1
C:\Windows\System32\whoami.exe /priv > "%OUT%\priv_elev.txt" 2>&1
C:\Windows\System32\whoami.exe /user > "%OUT%\user_elev.txt" 2>&1
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v EnableLUA > "%OUT%\reg_elev.txt" 2>&1
echo ELEV_DONE > "%OUT%\done.txt"
