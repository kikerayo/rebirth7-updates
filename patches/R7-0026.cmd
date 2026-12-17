@echo off
rem R7-0026 - Quick Things: 68 more apps (KatGPT included). Internet ReExplorer 0.2: IE8-style dashboard with weather, dark InPrivate, favorites, history, ad blocker, erase elements, search engines, floating window, resource limits, dark mode, reading view and an optional AI assistant (off by default).
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0026'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/QuickThings-0026.exe' '92FDE3B31AFF4EA97CB12ACFC107F60852AEDBDE4F2B3C53B4C184E4A7EBDC56' 'QuickThings-0026.exe'; Get 'files/ReExplorer-0026.dll' 'A4C69A2E0972A8DC8B3500A5BF72317C2D52F2C459ADF295B67F36BABE69B754' 'ReExplorer-0026.dll'"
if errorlevel 1 exit /b 1
rem the programs may be open: move them aside instead of overwriting them
del /f /q "%D%\QuickThings.old.exe" >nul 2>&1
move /y "%D%\QuickThings.exe" "%D%\QuickThings.old.exe" >nul
copy /y "%TEMP%\r7-0026\QuickThings-0026.exe" "%D%\QuickThings.exe" >nul || (move /y "%D%\QuickThings.old.exe" "%D%\QuickThings.exe" >nul & exit /b 1)
del /f /q "%D%\ReExplorer\ReExplorer.old.dll" >nul 2>&1
move /y "%D%\ReExplorer\ReExplorer.dll" "%D%\ReExplorer\ReExplorer.old.dll" >nul
copy /y "%TEMP%\r7-0026\ReExplorer-0026.dll" "%D%\ReExplorer\ReExplorer.dll" >nul || (move /y "%D%\ReExplorer\ReExplorer.old.dll" "%D%\ReExplorer\ReExplorer.dll" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0026" >nul 2>&1
exit /b 0
