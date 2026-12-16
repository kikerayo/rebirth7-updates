@echo off
rem R7-0020 - Quick Things: 63 apps, and the app list now updates online without patches.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\QuickThings.new.exe'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/QuickThings-0020.exe' -OutFile $t -UseBasicParsing; if ((Get-FileHash $t -Algorithm SHA256).Hash -ne 'B7C944E9940E0810C56EA6BB7A4516AA673A51ECDC049D3747C4B4260D0258EA') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
rem Quick Things may be open: move it aside instead of overwriting it
del /f /q "%D%\QuickThings.old.exe" >nul 2>&1
move /y "%D%\QuickThings.exe" "%D%\QuickThings.old.exe" >nul
copy /y "%TEMP%\QuickThings.new.exe" "%D%\QuickThings.exe" >nul
if errorlevel 1 (
  move /y "%D%\QuickThings.old.exe" "%D%\QuickThings.exe" >nul
  exit /b 1
)
del /f /q "%TEMP%\QuickThings.new.exe" >nul 2>&1
exit /b 0