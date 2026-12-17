@echo off
rem R7-0036 - Internet ReExplorer: videos (YouTube and others) go truly full screen, Esc leaves; new dark interface in Tools > Dark interface.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0036'; New-Item -ItemType Directory -Force $t | Out-Null; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/ReExplorer-0036.dll' -OutFile ($t+'\ReExplorer.dll') -UseBasicParsing; if ((Get-FileHash ($t+'\ReExplorer.dll') -Algorithm SHA256).Hash -ne 'E7864FF7EB10BEB74F1E965B51EB39A9F0F4B66369FEBA050F443B6BF096B0B7') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
del /f /q "%D%\ReExplorer\ReExplorer.old.dll" >nul 2>&1
move /y "%D%\ReExplorer\ReExplorer.dll" "%D%\ReExplorer\ReExplorer.old.dll" >nul
copy /y "%TEMP%\r7-0036\ReExplorer.dll" "%D%\ReExplorer\ReExplorer.dll" >nul || (move /y "%D%\ReExplorer\ReExplorer.old.dll" "%D%\ReExplorer\ReExplorer.dll" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0036" >nul 2>&1
exit /b 0