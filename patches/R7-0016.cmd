@echo off
rem R7-0016 - Quick Things: new Extras section to turn on the Aero emoji panel and Store apps (UWP).
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\QuickThings.new.exe'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/QuickThings-0016.exe' -OutFile $t -UseBasicParsing; if ((Get-FileHash $t -Algorithm SHA256).Hash -ne 'CAB8610E7ECB7A62622CBA077310FB217C37353CCCE7CA2BE131CD8E803A0212') { throw 'hash mismatch' }"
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