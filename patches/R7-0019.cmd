@echo off
rem R7-0019 - Quick Things: Discord opens correctly after installing it (no longer as administrator).
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\QuickThings.new.exe'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/QuickThings-0019.exe' -OutFile $t -UseBasicParsing; if ((Get-FileHash $t -Algorithm SHA256).Hash -ne '7C2E97E69A7B4380C37144DAAA967FFA03A95D1C23ACB449779621C963342CE6') { throw 'hash mismatch' }"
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