@echo off
rem R7-0048 - Quick Things: album art, album information and free music store in Windows Media Player, and Windows 8.1/10/11 in Windows version per app. Also Games Explorer box art and the Get more themes online link. All optional and off. Changes nothing by itself.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0048'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/QuickThings-0048.exe' 'AD3153A7902EB4FCB2D539D16A4B1BA8387784557BF2C765A4C828F33A301D7A' 'QuickThings.exe'"
if errorlevel 1 exit /b 1
del /f /q "%D%\QuickThings.old.exe" >nul 2>&1
move /y "%D%\QuickThings.exe" "%D%\QuickThings.old.exe" >nul
copy /y "%TEMP%\r7-0048\QuickThings.exe" "%D%\QuickThings.exe" >nul || (move /y "%D%\QuickThings.old.exe" "%D%\QuickThings.exe" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0048" >nul 2>&1
exit /b 0
