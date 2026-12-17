@echo off
rem R7-0032 - Internet ReExplorer 0.3: import favorites, history and passwords from any Chromium browser, a password manager, strong ad blocking (EasyList + EasyPrivacy) and experimental extensions.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0032'; New-Item -ItemType Directory -Force $t | Out-Null; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/ReExplorer-0032.dll' -OutFile ($t+'\ReExplorer.dll') -UseBasicParsing; if ((Get-FileHash ($t+'\ReExplorer.dll') -Algorithm SHA256).Hash -ne '2324B787406C2574FB8B486311A33A15D229E7C85C25887E64015EF11BEA9B71') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
del /f /q "%D%\ReExplorer\ReExplorer.old.dll" >nul 2>&1
move /y "%D%\ReExplorer\ReExplorer.dll" "%D%\ReExplorer\ReExplorer.old.dll" >nul
copy /y "%TEMP%\r7-0032\ReExplorer.dll" "%D%\ReExplorer\ReExplorer.dll" >nul || (move /y "%D%\ReExplorer\ReExplorer.old.dll" "%D%\ReExplorer\ReExplorer.dll" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0032" >nul 2>&1
exit /b 0