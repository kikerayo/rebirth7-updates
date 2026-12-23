@echo off
rem R7-0050 - Automatic updates in Rebirth Update (off until the person turns them on). Themes of PC makers: Quick Things gets them from the Internet Archive and adds the ones of this PC's brand to Personalization. Not a failure if there is no internet or the brand has no themes: Rebirth Update offers them later, and also every new or changed theme.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0050'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/QuickThings-0050.exe' 'F073945E9BD3F0FBDB125FDB33A4B3AB059A0BA49F127A5BDD6D6FC0E5901D40' 'QuickThings.exe'; Get 'files/RebirthUpdate-0050.exe' '989194E089195C2B8DD3541469071F6000DC5D27FF958FF5F40EAAB40C4B2CF4' 'RebirthUpdate.exe'"
if errorlevel 1 exit /b 1
del /f /q "%D%\QuickThings.old.exe" >nul 2>&1
move /y "%D%\QuickThings.exe" "%D%\QuickThings.old.exe" >nul
copy /y "%TEMP%\r7-0050\QuickThings.exe" "%D%\QuickThings.exe" >nul || (move /y "%D%\QuickThings.old.exe" "%D%\QuickThings.exe" >nul & exit /b 1)
del /f /q "%D%\RebirthUpdate.old.exe" >nul 2>&1
move /y "%D%\RebirthUpdate.exe" "%D%\RebirthUpdate.old.exe" >nul
copy /y "%TEMP%\r7-0050\RebirthUpdate.exe" "%D%\RebirthUpdate.exe" >nul || (move /y "%D%\RebirthUpdate.old.exe" "%D%\RebirthUpdate.exe" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0050" >nul 2>&1
start "" /wait "%D%\QuickThings.exe" --brand-themes
exit /b 0
