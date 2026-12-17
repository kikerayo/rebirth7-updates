@echo off
rem R7-0035 - Rebirth Update: no more crash when you press OK in the update history, and it shows "Checking for updates..." instead of an empty window when opened to install. Windows Firewall: the allow-access alert is turned back on (R7-0034 had turned it off).
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0035'; New-Item -ItemType Directory -Force $t | Out-Null; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/RebirthUpdate-0035.exe' -OutFile ($t+'\RebirthUpdate.exe') -UseBasicParsing; if ((Get-FileHash ($t+'\RebirthUpdate.exe') -Algorithm SHA256).Hash -ne '3CD3F6CED04D71938CBFFA05C75D46CF08B2AC6764A3296BE4217C9269A73CAC') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
del /f /q "%D%\RebirthUpdate.old.exe" >nul 2>&1
move /y "%D%\RebirthUpdate.exe" "%D%\RebirthUpdate.old.exe" >nul
copy /y "%TEMP%\r7-0035\RebirthUpdate.exe" "%D%\RebirthUpdate.exe" >nul || (move /y "%D%\RebirthUpdate.old.exe" "%D%\RebirthUpdate.exe" >nul & exit /b 1)
netsh advfirewall set allprofiles settings inboundusernotification enable >nul
rd /s /q "%TEMP%\r7-0035" >nul 2>&1
exit /b 0