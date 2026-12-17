@echo off
rem R7-0031 - Quick Things: an installed app is no longer mistaken for another one whose name is inside it (KatLauncher was seen as ATLauncher).
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0031'; New-Item -ItemType Directory -Force $t | Out-Null; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/QuickThings-0031.exe' -OutFile ($t+'\QuickThings.exe') -UseBasicParsing; if ((Get-FileHash ($t+'\QuickThings.exe') -Algorithm SHA256).Hash -ne '4A8FE7F9F1D709F80EE1392E973D65BF7CC7D525221533348F031231A866E16F') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
del /f /q "%D%\QuickThings.old.exe" >nul 2>&1
move /y "%D%\QuickThings.exe" "%D%\QuickThings.old.exe" >nul
copy /y "%TEMP%\r7-0031\QuickThings.exe" "%D%\QuickThings.exe" >nul || (move /y "%D%\QuickThings.old.exe" "%D%\QuickThings.exe" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0031" >nul 2>&1
exit /b 0