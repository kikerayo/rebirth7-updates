@echo off
rem R7-0034 - Internet ReExplorer: real pop-up windows for sign-ins (Google, Microsoft, payments), pop-ups without your click stay blocked. Windows Firewall: the "Windows Security Alert" pop-up that freezes on Rebirth 7 is turned off; new programs stay blocked for incoming connections and you allow them in Control Panel > Windows Firewall > Allow a program. To bring the alert back: netsh advfirewall set allprofiles settings inboundusernotification enable
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0034'; New-Item -ItemType Directory -Force $t | Out-Null; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/ReExplorer-0034.dll' -OutFile ($t+'\ReExplorer.dll') -UseBasicParsing; if ((Get-FileHash ($t+'\ReExplorer.dll') -Algorithm SHA256).Hash -ne '267534A2B8CE34B4F67CB462BDE283C05619CC9CA6D2D7C2F111254ADB2D0DEB') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
del /f /q "%D%\ReExplorer\ReExplorer.old.dll" >nul 2>&1
move /y "%D%\ReExplorer\ReExplorer.dll" "%D%\ReExplorer\ReExplorer.old.dll" >nul
copy /y "%TEMP%\r7-0034\ReExplorer.dll" "%D%\ReExplorer\ReExplorer.dll" >nul || (move /y "%D%\ReExplorer\ReExplorer.old.dll" "%D%\ReExplorer\ReExplorer.dll" >nul & exit /b 1)
netsh advfirewall set allprofiles settings inboundusernotification disable >nul
rd /s /q "%TEMP%\r7-0034" >nul 2>&1
exit /b 0