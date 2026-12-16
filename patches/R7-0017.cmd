@echo off
rem R7-0017 - Quick Things 2.0: an app store with 36 free apps and icons, 18 tweaks with undo, search and music.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\QuickThings.new.exe'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/QuickThings-0017.exe' -OutFile $t -UseBasicParsing; if ((Get-FileHash $t -Algorithm SHA256).Hash -ne '58A9CAF325A91EAF1454DC15FBBD66D051CBD6E78C5EB256860599C742E4CE53') { throw 'hash mismatch' }"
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