@echo off
rem R7-0021 - Quick Things: keyboard languages, wallpapers and themes.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\QuickThings.new.exe'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/QuickThings-0021.exe' -OutFile $t -UseBasicParsing; if ((Get-FileHash $t -Algorithm SHA256).Hash -ne '57BAAD63A985CF1D9F871796CC68B05B99056DED39FD13691A1FE8A7209AB61E') { throw 'hash mismatch' }"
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