@echo off
rem R7-0005 - Protect the Control Panel: stop Windows from installing cumulative updates by itself
rem (they break Classic 7's Control Panel), and update Rebirth Update so it only offers safe ones.
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoUpdate /t REG_DWORD /d 1 /f /reg:64 >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v ExcludeWUDriversInQualityUpdate /t REG_DWORD /d 1 /f /reg:64 >nul
set RU=%ProgramFiles%\Rebirth 7\RebirthUpdate.exe
set NEW=%TEMP%\RebirthUpdate.new.exe
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/RebirthUpdate-0005.exe' -OutFile $env:NEW -UseBasicParsing; if ((Get-FileHash $env:NEW -Algorithm SHA256).Hash -ne '9D4E0CAC7F70674760043BDD9CC4F0FD7CE5847A15D2002E66EBE731CC216FC1') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
del /f /q "%RU%.old" >nul 2>&1
move /y "%RU%" "%RU%.old" >nul
copy /y "%NEW%" "%RU%" >nul || (move /y "%RU%.old" "%RU%" >nul & exit /b 1)
del /f /q "%NEW%" >nul 2>&1
exit /b 0
